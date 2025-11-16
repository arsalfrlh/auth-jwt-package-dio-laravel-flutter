<?php

namespace App\Http\Controllers;

use App\Models\User;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\Hash;
use Illuminate\Support\Facades\Validator;
use Tymon\JWTAuth\Exceptions\JWTException;
use Tymon\JWTAuth\Exceptions\TokenInvalidException;

// install jwt "composer require tymon/jwt-auth"
// install provider "php artisan vendor:publish --provider="Tymon\JWTAuth\Providers\LaravelServiceProvider"" setelah menginstall maka akan ada file "config\jwt.php"
// buka file "config\jwt.php" dan ubah config waktu token sesuai di inginkan
// buat secret key jwt "php artisan jwt:secret" setelah di install maka di .env akan otomatis ada JWT_SECRET
// buat function di model User
// configurasi di file "config/auth.php"
// buat middleware "php artisan make:middleware JwtMiddleware"

class AuthApiController extends Controller
{
    public function login(Request $request){
        $validator = Validator::make($request->all(),[
            'email' => 'required|email',
            'password' => 'required'
        ]);

        if($validator->fails()){
            return response()->json(['message' => $validator->errors()->all(), 'success' => false]);
        }

        if(!User::where('email', $request->email)->exists()){
            return response()->json(['message' => "Email anda tidak terdaftar di sistem", 'success' => false]);
        }

        $login = [
            'email' => $request->email,
            'password' => $request->password,
        ];
        

        // Auth::attempt Guard default dari config/auth.php → defaults.guard (biasanya web) | dan :: karena class dan memanggil function
        // auth('api')->attempt Secara eksplisit memakai guard api | dan -> karena function memanggil function
        if($token = auth('api')->attempt($login)){
            $data = [
                'name' => auth('api')->user()->name,
                'token' => $token,
                'expire_in' => auth('api')->factory()->getTTL() * 1,
            ];

            return response()->json(['message' => "Login berhasil", 'success' => true, 'data' => $data]);
        }else{
            return response()->json(['message' => "Password anda salah", 'success' => false]);
        }
    }

    public function register(Request $request){
        $validator = Validator::make($request->all(),[
            'name' => 'required',
            'email' => 'required|email|unique:users',
            'password' => 'required'
        ]);

        if($validator->fails()){
            return response()->json(['message' => $validator->errors()->all(), 'success' => false]);
        }

        $user = User::create([
            'name' => $request->name,
            'email' => $request->email,
            'password' => Hash::make($request->password)
        ]);

        $token = auth('api')->attempt([
            'email' => $request->email,
            'password' => $request->password
        ]);

        $data = [
            'name' => $user->name,
            'token' => $token,
            'expire_in' => auth('api')->factory()->getTTL() * 1, //ini hanya untuk tampilan front end
        ];

        return response()->json(['message' => "Register berhasil", 'success' => true, 'data' => $data]);
    }

    public function refresh(){
        try{
            $newToken = auth('api')->refresh();
            // ini utk sanctum atau dan bisa jika kamu gunakan sanctum dan jwt
            // $user = auth('api')->setToken($newToken)->toUser();
            // ini hanya bisa di jwt
            $user = auth('api')->setToken($newToken)->authenticate();
            $data = [
                'name' => $user->name,
                'token' => $newToken,
                'expire_in' => auth('api')->factory()->getTTL() * 1,
            ];
            return response()->json(['message' => "token berhasil di refresh", 'success' => true, 'data' => $data]);
        }catch(TokenInvalidException $e){
            return response()->json(['message' => $e->getMessage(), 'success' => false]);
        }catch(JWTException $e){
            return response()->json(['message' => $e->getMessage(), 'success' => false]);
        }
    }

    public function me(){
        return response()->json(Auth::user()); // atau bisa auth()->user()
    }

    public function logout(){
        auth('api')->logout();
        return response()->json(['message' => "Anda telah logout", 'success' => true]);
    }
}