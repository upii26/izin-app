<?php

use Illuminate\Support\Facades\Route;
use App\Http\Controllers\{AuthController, IzinController, AdminController, VerifikatorController, UserController};
use App\Models\user;
use Illuminate\Http\Request;



Route::middleware('api')->group(function () {
// Auth
Route::post('/register/process', [AuthController::class, 'register']);
Route::post('/login/process', [AuthController::class, 'login']);

    Route::middleware('auth:sanctum')->group(function () {
        Route::post('/logout', [AuthController::class, 'logout']);
        
    Route::get('/dashboard', function (Request $request) {
        $user = User::find($request->user()->id);

        if (!$user) {
            return response()->json(['message' => 'Unauthenticated'], 401);
        }

        return match ($user->role) {
            'admin' => response()->json(['redirect' => '/admin/dashboard']),
            'verifikator' => response()->json(['redirect' => '/verifikator/dashboard']),
            default => response()->json(['redirect' => '/user/dashboard']),
        };
    });



    // User
    Route::middleware('role:user')->group(function () {
        Route::post('/izin/ajukan', [IzinController::class, 'store']);
        Route::get('/izin/show', [IzinController::class, 'show']);
        Route::get('/izin/detail/{id}', [IzinController::class, 'detail']);
        Route::put('/izin/update/{id}', [IzinController::class, 'update']);
        Route::patch('/user/update-password', [UserController::class, 'updatePassword']);
    });

    // Verifikator
    Route::middleware('role:verifikator')->group(function () {
        Route::get('/izin/all', [VerifikatorController::class, 'showIzin']);
        Route::get('/verifikator/izin', [VerifikatorController::class, 'processIzin']);
        Route::get('/verifikator/users', [VerifikatorController::class, 'showUser']);
        Route::patch('/verifikator/aktifasi/{id}', [VerifikatorController::class, 'aktifasiUser']);

    });

    // Admin
    Route::middleware('role:admin')->group(function () {

        Route::get('/admin/users', [AdminController::class, 'allUsers']);
        Route::put('/admin/{id}/role', [AdminController::class, 'updateRole']);
        Route::post('/admin/add/verifikator', [AdminController::class, 'addverifikator']);
        Route::get('/admin/izin', [AdminController::class, 'showIzin']);
        Route::post('/admin/reset-password', [AdminController::class, 'resetPassword']);
     
    });
});

});