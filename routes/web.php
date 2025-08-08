<?php

use Illuminate\Support\Facades\Route;

Route::get('/', fn() => view('auth.login'));
Route::get('/register', fn() => view('auth.regis'));
Route::get('/user/dashboard', fn() => view('user.dashboard'));
Route::get('/verifikator/dashboard', fn() => view('verifikator.dashboard'));
Route::get('/admin/dashboard', fn() => view('admin.dashboard'));