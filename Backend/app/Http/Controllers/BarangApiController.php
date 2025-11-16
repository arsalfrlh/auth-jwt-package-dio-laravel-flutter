<?php

namespace App\Http\Controllers;

use App\Models\Barang;
use App\Models\Gambar;
use Exception;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Validator;

class BarangApiController extends Controller
{
    public function index(){
        $data = Barang::with('gambar')->get();
        return response()->json(['message' => "Menampilkan semua data barang", 'success' => true, 'data' => $data]);
    }

    public function create(Request $request){
        $validator = Validator::make($request->all(),[
            'gambar' => 'required',
            'gambar.*' => 'required|image|mimes:jpeg,jpg,png',
            'nama_barang' => 'required',
            'merk' => 'required',
            'harga' => 'required|numeric'
        ]);

        if($validator->fails()){
            return response()->json(['message' => $validator->errors()->all(), 'success' => false]);
        }

        $barang = Barang::create([
            'nama_barang' => $request->nama_barang,
            'merk' => $request->merk,
            'harga' => $request->harga
        ]);
        
        if($request->hasFile('gambar')){
            foreach($request->file('gambar') as $gambar){
                $nmgambar = time() . '_' . $gambar->getClientOriginalName();
                $gambar->move(public_path('images'), $nmgambar);

                Gambar::create([
                    'id_barang' => $barang->id,
                    'nama_gambar' => $nmgambar
                ]);
            }
        }

        return response()->json(['message' => "Berhasil menambahkan data barang", 'success' => true]);
    }

    public function update(Request $request){
        $validator = Validator::make($request->all(),[
            'id_barang' => 'required|numeric',
            'nama_barang' => 'required',
            'merk' => 'required',
            'harga' => 'required|numeric',
            'gambar_old' => 'nullable',
            'gambar_old.*' => 'nullable',
            'gambar' => 'nullable',
            'gambar.*' => 'nullable|image|mimes:jpg,jpeg,png',
        ]);
        
        if($validator->fails()){
            return response()->json(['message' => $validator->errors()->all(), 'success' => false]);
        }

        try{
            Barang::where('id', $request->id_barang)->update([
                'nama_barang' => $request->nama_barang,
                'merk' => $request->merk,
                'harga' => $request->harga
            ]);

            if($request->hasFile('gambar')){
                $gambarOld = $request->input('gambar_old');
                foreach($request->file('gambar') as $index => $gambar){
                    if(file_exists(public_path('images/'.$gambarOld[$index]['nama_gambar']))){
                        unlink(public_path('images/'.$gambarOld[$index]['nama_gambar']));
                    }

                    $nmgambar = time() . '_' . $gambar->getClientOriginalName();
                    $gambar->move(public_path('images'), $nmgambar);

                    Gambar::where('id_barang', $request->id_barang)->where('id', $gambarOld[$index]['id'])->update([
                        'nama_gambar' => $nmgambar,
                    ]);
                }
            }

            return response()->json(['message' => "Barang berhasil di update", 'success' => true]);
        }catch(Exception $e){
            return response()->json(['message' => $e->getMessage(), 'success' => false]);
        }
    }

    public function destroy($id){
        $barang = Barang::with('gambar')->find($id);
        foreach($barang->gambar as $gambar){
            if(file_exists(public_path('images/'.$gambar->nama_gambar))){
                unlink(public_path('images/'.$gambar->nama_gambar));
            }
        }

        Gambar::where('id_barang', $id)->delete();
        $barang->delete();
        return response()->json(['message' => "Barang telah dihapus", 'success' => true]);
    }
}
