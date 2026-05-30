<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.*, com.food.model.Restaurant" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Discover Restaurants</title>

<style>

body{
    margin:0;
    font-family:Arial, sans-serif;
    background:#121212;
    color:white;
}

/* HEADER */
.header{
    background:linear-gradient(to right,#ff7e5f,#feb47b);
    padding:20px;
}

/* HEADER TOP */
.header-top{
    display:flex;
    justify-content:space-between;
    align-items:center;
}

/* TITLE */
.title{
    font-size:26px;
    font-weight:bold;
    color:white;
}

/* SUBTITLE */
.subtitle{
    font-size:14px;
    color:white;
    margin-top:5px;
}

/* TOP BUTTONS */
.top-buttons{
    display:flex;
    align-items:center;
    gap:15px;
}

/* LOGIN BUTTON */
.login-btn{
    background:white;
    color:#ff7e5f;
    border:none;
    padding:10px 18px;
    border-radius:8px;
    cursor:pointer;
    font-weight:bold;
    font-size:15px;
    transition:0.3s;
}

.login-btn:hover{
    background:#f2f2f2;
    transform:scale(1.05);
}

/* CART BUTTON */
.cart-btn{
    background:#16a34a;
    color:white;
    text-decoration:none;
    padding:10px 18px;
    border-radius:8px;
    font-weight:bold;
    font-size:15px;
    transition:0.3s;
}

.cart-btn:hover{
    background:#15803d;
    transform:scale(1.05);
}

/* CONTAINER */
.container{
    display:grid;
    grid-template-columns:repeat(auto-fill,minmax(260px,1fr));
    gap:25px;
    padding:20px;
}

/* REMOVE LINK STYLE */
a{
    text-decoration:none;
    color:inherit;
    display:block;
}

/* CARD */
.card{
    background:#1e1e1e;
    border-radius:15px;
    overflow:hidden;
    transition:0.3s;
    border:2px solid transparent;
    cursor:pointer;
}

.card:hover{
    transform:scale(1.03);
    box-shadow:0 0 15px rgba(255,126,95,0.5);
}

/* SELECTED CARD */
.card.selected{
    border:2px solid #ff7e5f;
    box-shadow:0 0 10px #ff7e5f;
}

/* IMAGE */
.card img{
    width:100%;
    height:170px;
    object-fit:cover;
}

/* CARD CONTENT */
.card-content{
    padding:12px;
}

/* RESTAURANT NAME */
.name{
    font-size:18px;
    font-weight:bold;
    color:#f5f5f5;
    margin-bottom:5px;
}

/* INFO */
.info{
    font-size:14px;
    color:#ccc;
    margin:4px 0;
}

/* LOCATION */
.location{
    color:#aaa;
    font-size:13px;
}

</style>

</head>

<body>

<!-- HEADER -->
<div class="header">

    <div class="header-top">

        <!-- LEFT SIDE -->
        <div>

            <div class="title">
                Discover Restaurants
            </div>

            <div class="subtitle">
                near you
            </div>

        </div>

        <!-- RIGHT SIDE -->
        <div class="top-buttons">

            <!-- LOGIN BUTTON -->
            <button class="login-btn"
        onclick="window.location.href='login'">

    Login

</button>

            <!-- VIEW CART BUTTON -->
            <a href="cart"
               class="cart-btn">

                View Cart

            </a>

        </div>

    </div>

</div>

<!-- RESTAURANTS -->
<div class="container">

<%
List<Restaurant> allRestaurants =
(List<Restaurant>)request.getAttribute("allRestaurants");

if(allRestaurants != null){

    for(Restaurant restaurant : allRestaurants){
%>

<a href="menu?restaurantId=<%=restaurant.getRestaurantId()%>">

    <div class="card" onclick="selectCard(this)">

        <img src="<%=restaurant.getImagePath()%>"
             onerror="this.src='https://via.placeholder.com/260x170'">

        <div class="card-content">

            <div class="name">
                <%=restaurant.getName()%>
            </div>

            <div class="info">
                ⭐ <%=restaurant.getRating()%>
                |
                ⏱ <%=restaurant.getDeliveryTime()%>
            </div>

            <div class="location">
                📍 <%=restaurant.getAddress()%>
            </div>

        </div>

    </div>

</a>

<%
    }

}else{
%>

<h3 style="padding:20px;">
    No restaurants found
</h3>

<%
}
%>

</div>

<!-- JAVASCRIPT -->
<script>

function selectCard(element){

    document.querySelectorAll('.card').forEach(card => {
        card.classList.remove('selected');
    });

    element.classList.add('selected');
}

</script>

</body>
</html>