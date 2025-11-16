<?php

use App\Http\Controllers\AuthApiController;
use App\Http\Controllers\BarangApiController;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Route;

Route::post('/login',[AuthApiController::class,'login']);
Route::post('/register',[AuthApiController::class,'register']);

// auth:api itu middleware dari config:auth.php
Route::middleware('jwt')->group(function(){
    Route::get('/me',[AuthApiController::class,'me']);
    Route::post('/logout',[AuthApiController::class,'logout']);
    Route::get('/barang',[BarangApiController::class,'index']);
    Route::post('/barang/tambah',[BarangApiController::class,'create']);
    Route::post('/barang/update',[BarangApiController::class,'update']);
    Route::delete('/barang/hapus/{id}',[BarangApiController::class,'destroy']);
});
Route::post('/refresh',[AuthApiController::class,'refresh']);