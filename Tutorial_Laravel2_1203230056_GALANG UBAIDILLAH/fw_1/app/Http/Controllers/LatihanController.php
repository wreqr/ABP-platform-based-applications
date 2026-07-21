<?php

namespace App\Http\Controllers;

class LatihanController extends Controller
{
    public function index()
    {
        $nama = "Ballqish Shoes";
        $produk = "Sepatu Sneakers";
        $harga = 150000;

        return view('latihan', compact('nama', 'produk', 'harga'));
    }
}