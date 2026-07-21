<!DOCTYPE html>
<html>
<head>
    <title>Register</title>
</head>
<body style="font-family: Arial; background-color:#f2f2f2;">

<div style="width:400px; margin:100px auto; background:white; padding:30px; border-radius:10px; box-shadow:0 0 10px rgba(0,0,0,0.1);">

    <h2 style="text-align:center;">Register</h2>

    @if(session('success'))
        <p style="color:green; text-align:center;">{{ session('success') }}</p>
    @endif

    <form method="POST" action="/register">
        @csrf

        <label>Nama</label><br>
        <input type="text" name="name" style="width:100%; padding:8px;"><br><br>

        <label>Email</label><br>
        <input type="email" name="email" style="width:100%; padding:8px;"><br><br>

        <label>Password</label><br>
        <input type="password" name="password" style="width:100%; padding:8px;"><br><br>

        <button type="submit" style="background:green; color:white; padding:8px 15px; border:none; border-radius:5px;">
            Register
        </button>

        <br><br>

        <a href="/login">Sudah punya akun? Login</a>
    </form>

</div>

</body>
</html>