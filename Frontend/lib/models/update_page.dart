import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:toko/models/barang.dart';
import 'package:toko/services/api_service.dart';

class UpdatePage extends StatefulWidget {
  const UpdatePage({required this.barang});
  final Barang barang;

  @override
  State<UpdatePage> createState() => _UpdatePageState();
}

class _UpdatePageState extends State<UpdatePage> {
  final ApiService apiService = ApiService();
  late TextEditingController nmBarangController;
  late TextEditingController merkController;
  late TextEditingController hargaController;
  List<MultipartFile> gambar = [];
  List<Map<String, dynamic>> gambarOld = [];

  @override
  void initState() {
    super.initState();
    nmBarangController = TextEditingController(text: widget.barang.namaBarang);
    merkController = TextEditingController(text: widget.barang.merk);
    hargaController = TextEditingController(text: widget.barang.harga.toString());
  }

  _pilih(int index, Map<String, dynamic> oldPath)async{
    XFile? pilih = await ImagePicker().pickImage(source: ImageSource.gallery);
    if(pilih != null){
      if(gambar.length == widget.barang.gambar.length){
        gambar[index] = await MultipartFile.fromFile(pilih.path, filename: pilih.name);
        gambarOld[index] = {
          "id": oldPath['id'],
          "nama_gambar": oldPath['nama_gambar']
        };
        print("Gambar: ${gambar.toString()}");
        print("Old; ${gambarOld.toString()}");
        setState(() {});
        //atau bisa seperti ini karena saat di pilih akan mengambil index pilihan jadi kita bisa tau di model class gambar mana yg di pilih di ListView.builder
        // gambarOld[index] = {
        //   "id": widget.barang.gambar[index].id,
        //   "nama_gambar": widget.barang.gambar[index].namaGambar
        // };
      }else{
        gambar.add(await MultipartFile.fromFile(pilih.path, filename: pilih.name));
        gambarOld.add({
          "id": oldPath['id'],
          "nama_gambar": oldPath['nama_gambar']
        });
        print("Gambar: ${gambar.toString()}");
        print("Old; ${gambarOld.toString()}");
        setState(() {});
      }
    }
  }

  void _update(BuildContext context)async{
    if(nmBarangController.text.isNotEmpty && merkController.text.isNotEmpty && hargaController.text.isNotEmpty && gambar.length == gambarOld.length){
      showDialog(
        context: context, 
        barrierDismissible: false,
        builder: (context) => const Center(child: CircularProgressIndicator(),));

      final updateBarang = Barang(
        id: widget.barang.id,
        namaBarang: nmBarangController.text,
        merk: merkController.text,
        harga: int.parse(hargaController.text),
        gambar: []
      );
      final response = await apiService.updateBarang(updateBarang, gambar, gambarOld);
      Navigator.of(context, rootNavigator: true).pop();

      if(response['success'] == true){
        AwesomeDialog(
          context: context,
          dialogType: DialogType.success,
          animType: AnimType.bottomSlide,
          dismissOnTouchOutside: false,
          title: "Sukses",
          desc: response['message'],
          btnOkOnPress: (){
            Navigator.pop(context);
          }
        ).show();
      }else{
        AwesomeDialog(
          context: context,
          dialogType: DialogType.error,
          animType: AnimType.bottomSlide,
          dismissOnTouchOutside: false,
          title: "Error",
          desc: response['message'].toString(),
          btnOkOnPress: (){},
          btnOkColor: Colors.red
        ).show();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        centerTitle: false,
        elevation: 0,
        backgroundColor: const Color(0xFF00BF6D),
        foregroundColor: Colors.white,
        title: const Text("Edit Profile"),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Column(
          children: [
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: widget.barang.gambar.length,
              itemBuilder: (context, index) {
                return ProfilePic(
                  image: widget.barang.gambar[index].namaGambar,
                  imageUploadBtnPress: () => _pilih(index, {
                    "id": widget.barang.gambar[index].id,
                    "nama_gambar": widget.barang.gambar[index].namaGambar
                  }),
                );
              },
            ),
            const Divider(),
            Form(
              child: Column(
                children: [
                  UserInfoEditField(
                    text: "Nama Barang",
                    child: TextFormField(
                      controller: nmBarangController,
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: const Color(0xFF00BF6D).withOpacity(0.05),
                        contentPadding: const EdgeInsets.symmetric(
                            horizontal: 16.0 * 1.5, vertical: 16.0),
                        border: const OutlineInputBorder(
                          borderSide: BorderSide.none,
                          borderRadius: BorderRadius.all(Radius.circular(50)),
                        ),
                      ),
                    ),
                  ),
                  UserInfoEditField(
                    text: "Merk",
                    child: TextFormField(
                      controller: merkController,
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: const Color(0xFF00BF6D).withOpacity(0.05),
                        contentPadding: const EdgeInsets.symmetric(
                            horizontal: 16.0 * 1.5, vertical: 16.0),
                        border: const OutlineInputBorder(
                          borderSide: BorderSide.none,
                          borderRadius: BorderRadius.all(Radius.circular(50)),
                        ),
                      ),
                    ),
                  ),
                  UserInfoEditField(
                    text: "Harga",
                    child: TextFormField(
                      controller: hargaController,
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: const Color(0xFF00BF6D).withOpacity(0.05),
                        contentPadding: const EdgeInsets.symmetric(
                            horizontal: 16.0 * 1.5, vertical: 16.0),
                        border: const OutlineInputBorder(
                          borderSide: BorderSide.none,
                          borderRadius: BorderRadius.all(Radius.circular(50)),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16.0),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                SizedBox(
                  width: 120,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Theme.of(context)
                          .textTheme
                          .bodyLarge!
                          .color!
                          .withOpacity(0.08),
                      foregroundColor: Colors.white,
                      minimumSize: const Size(double.infinity, 48),
                      shape: const StadiumBorder(),
                    ),
                    child: const Text("Cancel"),
                  ),
                ),
                const SizedBox(width: 16.0),
                SizedBox(
                  width: 160,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF00BF6D),
                      foregroundColor: Colors.white,
                      minimumSize: const Size(double.infinity, 48),
                      shape: const StadiumBorder(),
                    ),
                    onPressed: () => _update(context),
                    child: const Text("Update"),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class ProfilePic extends StatelessWidget {
  const ProfilePic({
    required this.image,
    required this.imageUploadBtnPress,
  });

  final String image;
  final VoidCallback imageUploadBtnPress;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16.0),
      margin: const EdgeInsets.symmetric(vertical: 16.0),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(
          color:
              Theme.of(context).textTheme.bodyLarge!.color!.withOpacity(0.08),
        ),
      ),
      child: Stack(
        alignment: Alignment.bottomRight,
        children: [
          CachedNetworkImage(imageUrl: "http://10.0.2.2:8000/images/${image}", width: 80, height: 80, fit: BoxFit.cover, errorWidget: (context, url, error) => Icon(Icons.broken_image, size: 80,),),
          InkWell(
            onTap: imageUploadBtnPress,
            child: CircleAvatar(
              radius: 13,
              backgroundColor: Theme.of(context).primaryColor,
              child: const Icon(
                Icons.add,
                color: Colors.white,
                size: 20,
              ),
            ),
          )
        ],
      ),
    );
  }
}

class UserInfoEditField extends StatelessWidget {
  const UserInfoEditField({
    super.key,
    required this.text,
    required this.child,
  });

  final String text;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16.0 / 2),
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: Text(text),
          ),
          Expanded(
            flex: 3,
            child: child,
          ),
        ],
      ),
    );
  }
}
