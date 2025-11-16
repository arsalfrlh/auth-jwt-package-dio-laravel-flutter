import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:synchronized/synchronized.dart';
import 'package:toko/models/barang.dart';
import 'package:toko/models/user.dart';
// import 'package:http/http.dart' as http;
import 'dart:convert';

class ApiService {
  // final String baseUrl = "http://10.0.2.2:8000/api";
  final Dio dio = Dio(BaseOptions( //menyimpan class package dio di variabel
    baseUrl: "http://10.0.2.2:8000/api", //pacakage dio baseurl
    connectTimeout: const Duration(seconds: 10), //batas waktu koneksi dan penerimaan respons.
    receiveTimeout: const Duration(seconds: 10)
  ));
  final lock = Lock(); //lock ini agar mencegah refresh 2 kali, dan di simpan di variabel

  ApiService(){
    dio.interceptors.add(InterceptorsWrapper( //interceptor, yaitu semacam "penyaring" untuk semua request dan response| Artinya: setiap kali kamu melakukan request (login, get user, CRUD, dll), interceptor ini otomatis dijalankan.
      onRequest: (options, handler) async{ //kondisi saat ingin mengirim request| function login, getUser
        final key = await SharedPreferences.getInstance();
        String? token = key.getString("token");
        if(token != null){ //Sebelum mengirim request ke server, kode ini mengecek apakah token sudah tersimpan.
          options.headers['Authorization'] = 'Bearer $token'; //jika iya maka menambahkan header Authorization
        }
        // cek jika requestnya itu bukan method GET karna tidak punya body
        // if(options.method != "GET"){
        //   options.data ?? = {}; // cek jika requestnya jika support body tapi function kirim requestnya tidak ada body (logout)| maka datanya itu ada data map kosong
        //   (options.data as Map<String, dynamic>)['nama'] = "Arsal"; //tambahkan di setiap semua request ada arraykey nama
        // }
        // contoh body di post login jadi seperti ini
        // {
        //   "email": "arsal@gmail.com",
        //   "password": "123",
        //   "nama": "Arsal"
        // }
        handler.next(options); //dan melanjutkan exekusi requestnya
      },
      onError: (DioException e, handler)async{ //kondisi saat error
        if(e.response?.statusCode == 401){ //jika errornya 401
          final refreshed = await lock.synchronized(()async{ //mencegah agar kirim requestnya 1 kali jika error| variabel bool
            return await refreshToken();
          });
          
          if(refreshed){
            print("Refresh Token Berhasil");
            try{
              final retryOptions = Options( //buat option baru
                method: e.requestOptions.method, //e itu DioException| menggunakan method request yg error sebelumnya
                headers: e.requestOptions.headers, //menggunakan header request yg baru| di refreshToken
              );
              final retryRequest = await dio.request( //kirim ulang request yg error tadi
                e.requestOptions.path, //e itu hasil error request sebelumnya karena token expire| DioException
                options: retryOptions, //panggil option yg tadi (retryOptions)
                data: e.requestOptions.data, //e itu hasil error request sebelumnya karena token expire| isi body yg dikirim
                queryParameters: e.requestOptions.queryParameters
              );
              return handler.resolve(retryRequest); //kembalikan hasil yg sudah dikirim ulang requestnya dengan token baru
            }catch(retryError){
              return handler.reject(retryError as DioException);
            }
          }else{
            print("Token Expire");
            final key = await SharedPreferences.getInstance();
            await key.remove("token");
            await key.remove("statusLogin");
            return handler.next(e);
          }
        }
        return handler.next(e);
      }
    ));
  }

  Future<bool> refreshToken()async{
    final key = await SharedPreferences.getInstance();
    String? token = key.getString("token");
    if(token == null){
      return false;
    }

    try{
      final response = await dio.post("/refresh",
      options: Options(headers: {"Authorization": "Bearer $token"}));
      await key.setString("token", response.data['data']['token']); //jika request berhasil maka perbayharui token baru ke preferences

      return true;
    }catch(e){
      print(e);
    }
    return false;
  }

  Future<Map<String, dynamic>> login(String email, String password)async{
    try{
      // kirim request dgn package dio dan di dio exekusi dulu dgn interceptors| onRequest
      final response = await dio.post("/login", data: { // /login url lanjutan dari baseUrl package dio |tdk perlu json.encode, karena parameter data di package dio itu otomatis json.encode
        "email": email,
        "password": password
      });

      if(response.statusCode == 200){
        return (response.data as Map<String, dynamic>); //response itu tipe data class Response| response.data jadi data dynamic| response.data as Map karena emg hasil request adalah Map<Str,dymc>
      }else{
        return{
          "success": false,
          "message": response.data
        };
      }
    }catch(e){
      return {
        "success": false,
        "message": e
      };
    }
  }
  
  Future<Map<String, dynamic>> register(String name, String email, String password)async{
    try{
      final response = await dio.post("/register", data: {
        "name": name,
        "email": email,
        "password": password
      });

      if(response.statusCode == 200){
        return (response.data as Map<String, dynamic>);
      }else{
        return{
          "success": false,
          "message": response.data
        };
      }
    }catch(e){
      return{
        "success": false,
        "message": e
      };
    }
  }

  Future<User?> getUser()async{
    try{
      // kirim request dgn package dio dan di dio exekusi dulu dgn interceptors| onRequest dan onError
      final response = await dio.get("/me");
      if(response.statusCode == 200){
        // sama seperti return User.fromJson(json.decode(response.body));
        return User.fromJson(response.data);
      }
    }catch(e){
      print(e);
      return null;
    }
  }

  Future<Map<String, dynamic>> logout()async{
    try{
      final response = await dio.post("/logout");
      if(response.statusCode == 200){
        final key = await SharedPreferences.getInstance();
        await key.remove("token");
        await key.remove("statusLogin");
        return (response.data as Map<String, dynamic>);
      }else{
        return {
          "success": false,
          "message": response.data
        };
      }
    }catch(e){
      return{
        "success": false,
        "message": e
      };
    }
  }

  Future<List<Barang>> getAllBarang()async{
    try{
      final response = await dio.get("/barang");
      if(response.statusCode == 200){
        final List<dynamic> data = response.data['data'];
        return data.map((item) => Barang.fromJson(item)).toList();
      }else{
        throw Exception(response.data);
      }
    }catch(e){
      throw Exception(e);
    }
  }

  Future<Map<String, dynamic>> addBarang(Barang barang, List<MultipartFile> gambar)async{
    try{
      final request = FormData.fromMap({ //buat requst formData| seperti request = await http.MultipartRequest("POST", Uri.parse("$baseUrl/barang/tambah"));
        "nama_barang": barang.namaBarang, //seperti request.field['nama_barang'] = barang.namaBarang
        "merk": barang.merk,
        "harga": barang.harga,
        "gambar[]": gambar
        // "hotel": hotelList //di package dio bisa langsung tanpa perlu json encode| dan di backend laravel tidak perlu di decode karena data dikirimnya itu langsung list(hotelList)
      });

      final response = await dio.post("/barang/tambah", data: request);
      if(response.statusCode == 200){
        return (response.data as Map<String, dynamic>);
      }else{
        return{
          "success": false,
          "message": response.data
        };
      }
    }catch(e){
      return{
        "success": false,
        "message": e
      };
    }
  }

  Future<Map<String, dynamic>> updateBarang(Barang barang, List<MultipartFile> gambar, List<Map<String, dynamic>> gambarOld)async{
    try{
      final request = FormData.fromMap({
        "id_barang": barang.id,
        "nama_barang": barang.namaBarang,
        "merk": barang.merk,
        "harga": barang.harga,
        if(gambar.length > 1)
        "gambar[]": gambar, //isi variabel gambarnya itu sudah list| tapi wajib menggunakan [] karena file
        if(gambarOld.length > 1)
        "gambar_old": gambarOld //array key gambar_old tidak perlu [] karena isi variabelnya itu sudah list
      });

      final response = await dio.post("/barang/update", data: request);
      if(response.statusCode == 200){
        return(response.data as Map<String, dynamic>);
      }else{
        return{
          "success": false,
          "message": response.data
        };
      }
    }on DioException catch(e){ //gunakan DioException untuk menampilkan error request
      print(e.response?.data);
      return{
        "success": false,
        "message": e
      };
    }catch(e){
      return{
        "success": false,
        "message": e
      };
    }
  }

  Future<void> deleteBarang(int id)async{
    try{
      await dio.delete("/barang/hapus/$id");
    }catch(e){
      print(e);
    }
  }

  // refersh token buatan saya sendiri di package http
  // Future<List<Barang>> getBarang()async{
  //   final key = await SharedPreferences.getInstance();
  //   final token = key.getString("token");

  //   try{
  //     final response = await http.get(Uri.parse("$baseUrl/barang"),
  //     headers: {"Authorization": "Bearer $token"});

  //     if(response.statusCode == 200){
  //       final List<dynamic> data = json.decode(response.body)['data'];
  //       return data.map((item) => Barang.fromJson(item)).toList();
  //     }else if(response.statusCode == 401){
  //       final refreshed = await refreshTokens();
  //       if(refreshed){
  //         final newToken = await key.getString("token");
  //         final retyResponse = await http.get(Uri.parse("$baseUrl/barang"),
  //         headers: {"Authorization": "Bearer $newToken"});
  //         return (json.decode(retyResponse.body)['data'] as List).map((item) => Barang.fromJson(item)).toList();
  //       }
  //       throw Exception(json.decode(response.body));
  //     }
  //     throw Exception(json.decode(response.body));
  //   }catch(e){
  //     throw Exception(e);
  //   }
  // }

  // Future<bool> refreshTokens()async{
  //   final key = await SharedPreferences.getInstance();
  //   String? token = key.getString("token");

  //   if(token == null){
  //     return false;
  //   }
    
  //   try{
  //     final response = await http.post(Uri.parse("$baseUrl/refresh"),
  //     headers: {"Authorization": "Bearer $token"});

  //     if(response.statusCode == 200){
  //       await key.setString("token", json.decode(response.body)['data']['token']);
  //       return true;
  //     }
  //     return false;
  //   }catch(e){
  //     print(e);
  //     return false;
  //   }
  // }
}


// karena package http tidak 
// class HttpService {
//   final String baseUrl = "http://10.0.2.2:8000/api";

//   // Fungsi global GET
//   Future<http.Response> get(String endpoint) async {
//     return _sendRequest(() async => http.get(Uri.parse("$baseUrl$endpoint"), headers: await _headers()));
//   }

//   // Fungsi global POST
//   Future<http.Response> post(String endpoint, Map<String, dynamic> data) async {
//     return _sendRequest(() async => http.post(
//           Uri.parse("$baseUrl$endpoint"),
//           headers: await _headers(),
//           body: json.encode(data),
//         ));
//   }

//   // Fungsi inti untuk handle refresh token
//   Future<http.Response> _sendRequest(Future<http.Response> Function() request) async {
//     var response = await request();

//     if (response.statusCode == 401) {
//       bool refreshed = await _refreshToken();
//       if (refreshed) {
//         response = await request(); // retry dengan token baru
//       }
//     }

//     return response;
//   }

//   Future<Map<String, String>> _headers() async {
//     final key = await SharedPreferences.getInstance();
//     String? token = key.getString("token");
//     return {
//       "Content-Type": "application/json",
//       if (token != null) "Authorization": "Bearer $token"
//     };
//   }

//   Future<bool> _refreshToken() async {
//     final key = await SharedPreferences.getInstance();
//     String? token = key.getString("token");
//     if (token == null) return false;

//     final response = await http.post(
//       Uri.parse("$baseUrl/refresh"),
//       headers: {"Authorization": "Bearer $token"},
//     );

//     if (response.statusCode == 200) {
//       await key.setString("token", json.decode(response.body)['data']['token']);
//       return true;
//     }
//     return false;
//   }

//   //contoh peggunaanya
//   Future<void> getAllBarang() async {
//     final response = await get("/barang");

//     if (response.statusCode == 200) {
//       final data = json.decode(response.body)['data'];
//       print("Data barang: $data");
//     } else {
//       print("Gagal get barang: ${response.body}");
//     }
//   }

//   Future<void> loginUser(String email, String password) async {
//     final response = await post("/login", {
//       "email": email,
//       "password": password
//     });

//     if (response.statusCode == 200) {
//       final result = json.decode(response.body);
//       print("Login berhasil: ${result['data']}");
//     } else {
//       print("Login gagal: ${response.body}");
//     }
//   }

// Future<void> tambahBarang(String nama, int harga) async {
//   final response = await api.post("/barang", {
//     "nama": nama,
//     "harga": harga,
//   });

//   if (response.statusCode == 200) {
//     print("Barang berhasil ditambahkan");
//   } else {
//     print("Gagal tambah barang: ${response.body}");
//   }
// }
// }
