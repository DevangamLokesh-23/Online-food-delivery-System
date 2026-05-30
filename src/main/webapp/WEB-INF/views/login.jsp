<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">

<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Login Page</title>

<style>
.error-msg{
    background:#ff4d4d;
    color:white;
    padding:12px;
    border-radius:10px;
    text-align:center;
    margin-bottom:20px;
    font-size:14px;
}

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
    width:380px;
    background:#1c1c1c;
    padding:40px;
    border-radius:20px;
    box-shadow:0 0 25px rgba(255,87,34,0.25);
    border:1px solid rgba(255,255,255,0.08);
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
    font-size:15px;
}

.input-group input{
    width:100%;
    padding:14px;
    border:none;
    outline:none;
    border-radius:10px;
    background:#2a2a2a;
    color:white;
    font-size:15px;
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

.register-link{
    text-align:center;
    margin-top:20px;
    color:#bdbdbd;
}

.register-link a{
    color:#ff6b35;
    text-decoration:none;
}

</style>

</head>

<body>

<div class="container">

    <h1>Login</h1>
    <%
String error =
(String)request.getAttribute("error");

if(error != null){
%>

<div class="error-msg">

    <%=error%>

</div>

<%
}
%>

   <form action="login" method="post" autocomplete="off">

    <div class="input-group">

        <label>Username</label>

        <input type="text"
               name="username"
               placeholder="Enter Username"
               autocomplete="off"
               required>

    </div>

    <div class="input-group">

        <label>Password</label>

        <input type="password"
               name="password"
               placeholder="Enter Password"
               autocomplete="new-password"
               required>

    </div>

    <button type="submit">
        Login
    </button>

</form>
    <div class="register-link">

        Don't have an account?

        <a href="register">
            Register
        </a>

    </div>

</div>

</body>
</html>