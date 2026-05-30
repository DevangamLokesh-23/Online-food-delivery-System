<%@ page language="java"
         contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8"%>

<%@ page import="java.util.List" %>
<%@ page import="com.food.model.Menu" %>
<%@ page import="com.food.model.Restaurant" %>

<%
String contextPath = request.getContextPath();

List<Menu> allMenusByRestaurant =
(List<Menu>) request.getAttribute("allMenusByRestaurant");
Restaurant restaurant =
(Restaurant) request.getAttribute("restaurant");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Restaurant Menu</title>

<link rel="preconnect"
      href="https://fonts.googleapis.com">

<link rel="preconnect"
      href="https://fonts.gstatic.com"
      crossorigin>

<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap"
      rel="stylesheet">

<style>

.popup-overlay{

    position:fixed;

    top:0;
    left:0;

    width:100%;
    height:100%;

    background:rgba(0,0,0,0.7);

    display:flex;

    justify-content:center;
    align-items:center;

    z-index:9999;
}

.popup-box{

    width:420px;

    background:#1f1f1f;

    padding:30px;

    border-radius:18px;

    text-align:center;

    border:1px solid #333;
}

.popup-box h2{

    color:#ff7a00;

    margin-bottom:15px;
}

.popup-box p{

    color:#ddd;

    margin-bottom:12px;
}

.popup-buttons{

    margin-top:20px;

    display:flex;

    gap:15px;

    justify-content:center;
}

.yes-btn{

    background:#00c853;

    color:white;

    border:none;

    padding:12px 18px;

    border-radius:10px;

    cursor:pointer;
}

.cancel-btn{

    background:#ff3b30;

    color:white;

    padding:12px 18px;

    border-radius:10px;

    text-decoration:none;
}
.menu-title{

    position:fixed;

    top:85px;
    left:0;

    width:220px;

    height:100vh;

    background:#181818 !important;

    color:#ff7a00 !important;

    font-size:34px;

    font-weight:700;

    display:flex;

    justify-content:center;

    align-items:flex-start;

    padding-top:40px;

    border-right:
    1px solid #2c2c2c;

    letter-spacing:2px;
}

*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:'Poppins',sans-serif;
}

/* BODY */

body{
    background:#121212;
    color:white;
}

/* HEADER */

.header{
    background:#1e1e1e;

    color:#ff7a00;

    text-align:center;

    padding:22px;

    font-size:34px;
    font-weight:700;

    letter-spacing:1px;

    box-shadow:
    0 2px 10px rgba(0,0,0,0.5);

    position:sticky;
    top:0;
    z-index:100;
}

/* CONTAINER */
.container{

    margin-left:20px;

    padding:20px;

    display:flex;

    flex-wrap:wrap;

    gap:20px;

    align-items:flex-start;
}
/* CARD */

.card{

    width:340px;

    background:#1f1f1f;

    border-radius:18px;

    overflow:hidden;

    border:1px solid #2c2c2c;

    box-shadow:
    0 4px 14px rgba(0,0,0,0.4);

    transition:0.3s;

    display:flex;

    flex-direction:column;
}
.card:hover{
    transform:translateY(-6px);

    box-shadow:
    0 8px 24px rgba(0,0,0,0.7);
}

/* IMAGE */

.card img{

   width:360px !important;
    height:170px;

    object-fit:cover;

    display:block;
}

/* CONTENT */

.content{
    padding:16px;

    display:flex;
    flex-direction:column;

    flex-grow:1;
}

/* NAME */

.name{
    font-size:24px;
    font-weight:700;

    color:white;

    margin-bottom:6px;
}

/* DESCRIPTION */

.desc{

    font-size:13px;

    margin-bottom:8px;

    height:28px;

    overflow:hidden;
}
/* DETAILS */

.details{
    display:flex;

    justify-content:space-between;

    align-items:center;

    margin-bottom:18px;
}

/* PRICE */

.price{
    color:#ff7a00;

    font-size:30px;
    font-weight:700;
}

/* RATING */

.rating{
    background:#1faa59;

    color:white;

    padding:6px 14px;

    border-radius:25px;

    font-size:14px;
    font-weight:600;
}

/* FORM */

form{
    display:flex;

    align-items:center;

    gap:12px;

    margin-top:auto;
}

/* QUANTITY */

.qty-box{
    display:flex;

    align-items:center;

    gap:6px;

    color:white;
}

.qty-box label{
    font-size:15px;
    font-weight:500;
}

input[type='number']{
    width:65px;

    height:42px;

    background:#2a2a2a;

    color:white;

    border:1px solid #444;

    border-radius:10px;

    text-align:center;

    font-size:15px;

    outline:none;
}

/* BUTTON */

button{
    flex:1;

    background:#ff7a00;

    color:white;

    border:none;

    height:42px;

    border-radius:10px;

    font-size:16px;
    font-weight:600;

    cursor:pointer;

    transition:0.3s;
}

button:hover{
    background:#ff9200;
}

/* EMPTY */

.empty{
    text-align:center;

    font-size:32px;

    color:#aaa;

    margin-top:100px;
}

/* SCROLLBAR */

::-webkit-scrollbar{
    width:10px;
}

::-webkit-scrollbar-track{
    background:#1a1a1a;
}

::-webkit-scrollbar-thumb{
    background:#ff7a00;
    border-radius:10px;
}

/* MOBILE */

@media(max-width:768px){

    .header{
        font-size:26px;
    }

    .container{
        width:92%;
        gap:20px;
    }

    .card img{
        height:170px;
    }

    .price{
        font-size:26px;
    }
}
</style>

</head>
<body>

<div class="header">
    🍴 Delicious Food Menu
</div>
<div class="sidebar">


    <h2>Menu</h2>

   
</div>
<h1 style="text-align:center;color:#ff7a00;">
    <%= restaurant.getName() %>
</h1>	

<div class="container">

<%
if(allMenusByRestaurant != null &&
   !allMenusByRestaurant.isEmpty()){

    for(Menu menu : allMenusByRestaurant){
%>

<div class="card">

    <div class="image-box">

    <img src="<%=contextPath%>/<%=menu.getImagePath()%>">

</div>

    <div class="content">

        <div class="name">
            <%=menu.getItemName()%>
        </div>

        <div class="desc">
            <%=menu.getDescription()%>
        </div>

        <div class="details">

            <div class="price">
                ₹ <%=menu.getPrice()%>
            </div>

           <div class="rating">
   ⭐ <%= String.format("%.1f", menu.getRating()) %>
</div>

        </div>

    <form action="addToCart" method="post">

    <input type="hidden"
           name="menuId"
           value="<%= menu.getMenuId() %>">

    <input type="hidden"
           name="itemName"
           value="<%= menu.getItemName() %>">

    <input type="hidden"
           name="price"
           value="<%= menu.getPrice() %>">

    <input type="hidden"
           name="quantity"
           value="1">

    <input type="hidden"
           name="restaurantId"
           value="<%= menu.getRestaurantId() %>">

    <input type="hidden"
           name="imagePath"
           value="<%= menu.getImagePath() %>">

    <input type="hidden"
           name="replaceCart"
           value="false"
           class="replaceCartInput">

    <button type="submit"
            class="add-btn">
        Add to Cart
    </button>

</form>
    </div>

</div>

<%
    }
}
else{
%>

<div class="empty">
    No Menu Items Available
</div>

<%
}
%>

</div>
<%
String showPopup = request.getParameter("showPopup");

if("true".equals(showPopup)){
%>

<div class="popup-overlay">

    <div class="popup-box">

        <h2>Different Restaurant</h2>

        <p>
            Your cart contains items from another restaurant.
        </p>

        <p>
            Do you want to clear the cart and add this item?
        </p>

        <div class="popup-buttons">

            <form action="addToCart" method="post">

                <input type="hidden"
                       name="menuId"
                       value="<%= request.getParameter("menuId") %>">

                <input type="hidden"
                       name="itemName"
                       value="<%= request.getParameter("itemName") %>">

                <input type="hidden"
                       name="price"
                       value="<%= request.getParameter("price") %>">

                <input type="hidden"
                       name="quantity"
                       value="<%= request.getParameter("quantity") %>">

                <input type="hidden"
                       name="restaurantId"
                       value="<%= request.getParameter("restaurantId") %>">

                <input type="hidden"
                       name="imagePath"
                       value="<%= request.getParameter("imagePath") %>">

                <input type="hidden"
                       name="replaceCart"
                       value="true">

                <button class="yes-btn">
                    Yes Replace
                </button>

            </form>

          <a href="cart"
   class="cancel-btn">
   No

</a>

        </div>

    </div>

</div>

<%
}
%>

</body>
</html>