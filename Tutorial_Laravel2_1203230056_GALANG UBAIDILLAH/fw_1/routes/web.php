<?php

use Illuminate\Support\Facades\Route;
use App\Http\Controllers\AuthController;

// LOGIN
Route::get('/login', [AuthController::class, 'login']);
Route::post('/auth', [AuthController::class, 'auth']);

// REGISTER
Route::get('/registration', [AuthController::class, 'registration']);
Route::post('/register', [AuthController::class, 'register']);

// HOME (INI YANG PENTING)
Route::get('/home', [AuthController::class, 'home']);

// LOGOUT
Route::get('/logout', [AuthController::class, 'logout']);