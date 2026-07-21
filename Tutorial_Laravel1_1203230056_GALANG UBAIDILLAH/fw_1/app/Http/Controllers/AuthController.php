<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use App\Models\User;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\Hash;

class AuthController extends Controller
{
    // LOGIN PAGE
    public function login()
    {
        return view('auth.login');
    }

    // PROSES LOGIN
    public function auth(Request $request)
    {
        if (Auth::attempt($request->only('email', 'password'))) {
            return redirect('/home');
        }

        return back()->with('error', 'Email atau password salah');
    }

    // REGISTER PAGE
    public function registration()
    {
        return view('auth.registration');
    }

    // PROSES REGISTER
    public function register(Request $request)
    {
        User::create([
            'name' => $request->name,
            'email' => $request->email,
            'password' => Hash::make($request->password)
        ]);

        return back()->with('success', 'Registrasi berhasil');
    }

    // HOME
    public function home()
    {
        if (!Auth::check()) {
            return redirect('/login');
        }

        return view('auth.home');
    }

    // LOGOUT
    public function logout()
    {
        Auth::logout();
        return redirect('/login');
    }
}