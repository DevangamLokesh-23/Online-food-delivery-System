<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">

<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Register Page</title>

<style>

*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:Arial, Helvetica, sans-serif;
}

body{
    height:100vh;
    display:flex;
    justify-content:center;
    align-items:center;
    background:linear-gradient(135deg,#0f0f0f,#1b1b1b,#111);
}

.container{
    width:400px;
    background:#1c1c1c;
    padding:40px;
    border-radius:20px;
    box-shadow:0 0 25px rgba(255, 87, 34, 0.25);
}

.container h1{
    text-align:center;
    color:#ff6b35;
    margin-bottom:30px;
    font-size:32px;
}

.input-group{
    margin-bottom:20px;
}

.input-group label{
    display:block;
    color:#dcdcdc;
    margin-bottom:8px;
}

.input-group input,
.input-group select,
.input-group textarea{
    width:100%;
    padding:14px;
    border:none;
    outline:none;
    border-radius:10px;
    background:#2a2a2a;
    color:white;
}

.input-group textarea{
    resize:none;
    height:90px;
}

button{
    width:100%;
    padding:15px;
    border:none;
    border-radius:12px;
    background:#ff6b35;
    color:white;
    font-size:17px;
    font-weight:bold;
    cursor:pointer;
}

.login-link{
    text-align:center;
    margin-top:20px;
    color:#bdbdbd;
}

.login-link a{
    color:#ff6b35;
    text-decoration:none;
}

</style>

</head>

<body>

<div class="container">

    <h1>Register</h1>

    <form action="register" method="post">

        <div class="input-group">
            <label>Username</label>
            <input type="text" name="username" required>
        </div>

        <div class="input-group">
            <label>Email</label>
            <input type="email" name="email" required>
        </div>

        <div class="input-group">
            <label>Password</label>
            <input type="password" name="password" required>
        </div>

        <div class="input-group">
            <label>Role</label>

            <select required name="role">

                <option value="">Select Role</option>

                <option value="admin">Admin</option>

                <option value="restaurant">Restaurant</option>

                <option value="customer">Customer</option>

            </select>
        </div>

        <div class="input-group">
            <label>Address</label>
            <textarea name="address"></textarea>
        </div>

        <button type="submit">Create Account</button>

    </form>

    <div class="login-link">
        Already have an account?

        <a href="login">
            Login
        </a>
    </div>

</div>

</body>
</html>