<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Order Success</title>

<style>

*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:Arial,sans-serif;
}

body{
    height:100vh;
    display:flex;
    justify-content:center;
    align-items:center;
    background:#121212;
    color:white;
}

.success-box{
    text-align:center;
    background:#1e1e1e;
    padding:45px 35px;
    border-radius:20px;
    width:380px;
    box-shadow:0 25px 70px rgba(0,0,0,0.7);
    border:1px solid rgba(255,255,255,0.08);
}

.icon{
    font-size:55px;
    margin-bottom:15px;
    animation:pop 0.5s ease;
}

@keyframes pop{
    0%{ transform:scale(0); }
    100%{ transform:scale(1); }
}

h2{
    color:#00e676;
    margin-bottom:10px;
}

p{
    color:#bdbdbd;
    margin-bottom:20px;
    line-height:1.5;
}

.btn{
    display:inline-block;
    background:linear-gradient(135deg,#ff7a00,#ff9800);
    color:white;
    padding:12px 20px;
    border-radius:10px;
    text-decoration:none;
    font-weight:bold;
    transition:0.3s;
}

.btn:hover{
    transform:translateY(-3px);
}

</style>

</head>

<body>

<div class="success-box">

    <div class="icon">✅</div>

    <h2>Order Placed Successfully</h2>

    <p>
        Thank you! Your food is being prepared 🍽️
    </p>

    <a href="<%=request.getContextPath()%>/restaurants" class="btn">
        Order More Food
    </a>

</div>

</body>
</html>