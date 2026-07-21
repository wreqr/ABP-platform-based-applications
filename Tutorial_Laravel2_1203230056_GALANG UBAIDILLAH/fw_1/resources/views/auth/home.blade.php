<!DOCTYPE html>
<html>
<head>
    <title>Home</title>
</head>
<body style="font-family: Arial; text-align:center; margin-top:100px;">

<h2>Halaman Home</h2>

<p>Selamat datang, {{ Auth::user()->name }}</p>

<br>

<a href="/logout">Logout</a>

</body>
</html>