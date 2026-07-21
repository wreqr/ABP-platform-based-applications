<!DOCTYPE html>
<html>
<head>
    <title>Login</title>
</head>
<body style="font-family: Arial; background-color:#f2f2f2;">

<div style="width:400px; margin:100px auto; background:white; padding:30px; border-radius:10px; box-shadow:0 0 10px rgba(0,0,0,0.1);">

    <h2 style="text-align:center;">Login</h2>

    @if(session('success'))
        <p style="color:green; text-align:center;">{{ session('success') }}</p>
    @endif

    @if(session('error'))
        <p style="color:red; text-align:center;">{{ session('error') }}</p>
    @endif

    <form method="POST" action="/auth">
        @csrf

        <label>Email</label><br>
        <input type="email" name="email" style="width:100%; padding:8px;"><br><br>

        <label>Password</label><br>
        <input type="password" name="password" style="width:100%; padding:8px;"><br><br>

        <div style="display:flex; justify-content:space-between; align-items:center;">
            <button type="submit" style="background:green; color:white; padding:8px 15px; border:none; border-radius:5px;">
                Login
            </button>

            <a href="/registration">Belum punya akun? Register</a>
        </div>
    </form>

</div>

</body>
</html>