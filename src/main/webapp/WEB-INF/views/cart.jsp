<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.*" %>
<%@ page import="com.food.model.Cart" %>
<%@ page import="com.food.model.CartItem" %>

<%
Cart cart = (Cart) session.getAttribute("cart");

if(cart == null){

    cart = new Cart();
    session.setAttribute("cart", cart);
}
     
Collection<CartItem> items = cart.getItems().values();

double subTotal = 0;

int totalItems = 0;

for(CartItem item : items){

    totalItems += item.getQuantity();
}
%>
<!DOCTYPE html>
<html>     
<head>
<meta charset="UTF-8">
<title>Cart</title>

<style>
body{
    margin:0;
    min-height:100vh;
    font-family:Arial,sans-serif;
    color:white;

    background:url("https://images.unsplash.com/photo-1504674900247-0877df9cc836")
    center/cover no-repeat;
}
.icon{
    font-size:60px;
    margin-bottom:15px;
    display:inline-block;
    animation:bounce 1.5s infinite;
}

@keyframes bounce{
    0%,100%{ transform:translateY(0); }
    50%{ transform:translateY(-10px); }
}

.empty-state{
    width:100%;
    height:100vh;
    display:flex;
    justify-content:center;
    align-items:center;
}

.empty-card{
    width:380px;
    background:rgba(255,255,255,0.05);
    border-radius:20px;
    padding:50px 30px;
    text-align:center;

    backdrop-filter:blur(12px);
    -webkit-backdrop-filter:blur(12px);

    border:1px solid rgba(255,255,255,0.1);
    box-shadow:0 25px 70px rgba(0,0,0,0.6);
}

/* ICON */
.icon{
    font-size:60px;
    margin-bottom:15px;
}

/* TITLE */
.empty-card h2{
    font-size:24px;
    color:#ffffff;
    margin-bottom:10px;
    font-weight:700;
}

/* TEXT */
.empty-card p{
    font-size:15px;
    color:#bdbdbd;
    line-height:1.6;
    margin-bottom:25px;
}

/* BUTTON */
.primary-btn{
    display:inline-block;
    background:#ff7a00;
    color:white;
    padding:12px 22px;
    border-radius:10px;
    text-decoration:none;
    font-weight:600;
    transition:0.3s;
}

.primary-btn:hover{
    background:#ff9800;
    transform:translateY(-2px);
}
.browse-btn:active{
    transform:scale(0.98);
}
.checkout-btn{
    display:block;
    width:100%;
    text-align:center;
    background:#00c853;
    color:white;
    text-decoration:none;
    padding:18px;
    border-radius:14px;
    font-size:20px;
    font-weight:bold;
    margin-top:25px;
    transition:0.3s;
}

.checkout-btn:hover{
    background:#00b248;
    transform:scale(1.02);
}

.cart-header{
    text-align:left;
    justify-content:flex-start !important;
    padding-left:-20px;
    margin-left:12px !important;
}
.cart-header h1{
    width:100%;
    text-align:left;
}
.top-bar{
    display:flex;
    justify-content:flex-end;
    margin-bottom:20px;
}

.home-btn{
    background:#16a34a;
    color:white;
    text-decoration:none;
    padding:10px 18px;
    border-radius:10px;
    font-weight:bold;
    display:inline-block;
    transition:0.3s;
}

.home-btn:hover{
    background:#15803d;
    transform:scale(1.05);
}

*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:Arial,sans-serif;
}

body{
    background:#121212;
    color:white;
    padding:30px;
}

h1{
    text-align:center;
    color:#ff7a00;
    margin-bottom:30px;
    font-size:40px;
}

.main-container{
    display:flex;
    gap:25px;
    align-items:flex-start;
}


.cart-section{
    flex:2;
}

.bill-section{
    flex:1;
    position:sticky;
    top:20px;
}

.cart-card{
    background:#1f1f1f;
    border-radius:18px;
    padding:18px;
    margin-bottom:20px;
    display:flex;
    justify-content:space-between;
    align-items:center;
    border:1px solid #2c2c2c;
    box-shadow:0 4px 14px rgba(0,0,0,0.4);
    flex-wrap:wrap;
}

.left{
    display:flex;
    align-items:center;
    gap:18px;
}

.left img{
    width:130px;
    height:100px;
    object-fit:cover;
    border-radius:12px;
}

.details h2{
    font-size:24px;
    margin-bottom:6px;
}

.details p{
    color:#c7c7c7;
    margin-bottom:8px;
}

.price{
    color:#ff9800;
    font-size:20px;
    font-weight:bold;
}

.right{
    display:flex;
    align-items:center;
    gap:15px;
}

.qty-box{
    display:flex;
    align-items:center;
    gap:14px;
    background:#2a2a2a;
    padding:8px 14px;
    border-radius:10px;
}

.qty-box a{
    text-decoration:none;
    color:white;
    font-size:22px;
    font-weight:bold;
}

.qty-box span{
    font-size:18px;
    font-weight:bold;
}

.remove-btn{
    background:#ff3b30;
    color:white;
    padding:10px 18px;
    border-radius:10px;
    text-decoration:none;
    font-weight:600;
}

.bill-box{
    background:#0f2b1d;
    padding:25px;
    border-radius:18px;
    border:1px solid #1f5c3f;
    box-shadow:0 4px 14px rgba(0,0,0,0.4);
}

.bill-box h2{
    color:#4dff9c;
    margin-bottom:25px;
    font-size:28px;
}

.bill-row{
    display:flex;
    justify-content:space-between;
    margin-bottom:18px;
    font-size:18px;
    color:#d7ffe8;
}

.total-row{
    border-top:1px solid #2f7a57;
    padding-top:18px;
    margin-top:18px;
    font-size:24px;
    font-weight:bold;
    color:#ffffff;
}

.checkout-btn{
    width:100%;
    margin-top:25px;
    background:#00c853;
    color:white;
    border:none;
    padding:16px;
    border-radius:12px;
    font-size:18px;
    font-weight:bold;
    cursor:pointer;
    transition:0.3s;
}

.checkout-btn:hover{
    background:#00e676;
    transform:scale(1.02);
}

.empty{
    text-align:center;
    margin-top:100px;
    font-size:30px;
    color:#bdbdbd;
}

.add-more-btn{
    display:inline-block;
    margin-top:20px;
    background:#ff7a00;
    color:white;
    padding:12px 22px;
    border-radius:10px;
    text-decoration:none;
    font-weight:600;
}

.add-more-btn:hover{
    background:#ff9200;
}

@media(max-width:900px){

    .main-container{
        flex-direction:column;
    }

    .bill-section{
        width:100%;
        position:static;
    }
}

</style>

</head>

<body>
<div class="top-bar">

    <a href="restaurants" class="home-btn">

        ⬅ Home

    </a>

</div>

<div class="cart-header">

    <h1>
        Your Cart(<%=totalItems%> Items)
    </h1>

</div>
<div class="main-container">

<!-- LEFT SIDE CART -->
<div class="cart-section">

<%
if(items == null || items.isEmpty()){
%>

<div class="empty-container">
    <div class="empty-card">

        <h2>🛒 Your Cart is Empty</h2>

        <p>Add some delicious food</p>

        <a href="<%=request.getContextPath()%>/restaurants" class="btn">
            Browse Restaurants
        </a>

    </div>
</div>
<%
}
else{

    for(CartItem item : items){

        double total =
                item.getPrice() *
                item.getQuantity();

        subTotal += total;
%>
<div class="cart-card">

    <div class="left">

        <img src="<%= item.getImagePath() %>"
             alt="Food">

        <div class="details">

            <h2>
                <%= item.getItemName() %>
            </h2>

            <p>
                Quantity :
                <%= item.getQuantity() %>
            </p>

            <div class="price">
                ₹ <%= total %>
            </div>

        </div>

    </div>

    <div class="right">

        <div class="qty-box">

            <a href="cartAction?action=decrease&itemId=<%= item.getItemId() %>">
                -
            </a>

            <span>
                <%= item.getQuantity() %>
            </span>

            <a href="cartAction?action=increase&itemId=<%= item.getItemId() %>">
                +
            </a>

        </div>

        <a class="remove-btn"
           href="cartAction?action=remove&itemId=<%= item.getItemId() %>">
           Remove
        </a>

    </div>

</div>

<%
    }
}
%>

<%
if(items != null && !items.isEmpty()){
%>

<div style="text-align:center;">

   <a href="<%=request.getContextPath()%>/restaurants"
      class="add-more-btn">
      + Add More Items
   </a>

</div>

<%
}
%>

</div>

<!-- RIGHT SIDE BILL -->
<%
double gst = subTotal * 0.05;
double deliveryCharge = 40;
double platformFee = 10;

double finalTotal =
        subTotal +
        gst +
        deliveryCharge +
        platformFee;
%>

<div class="bill-section">

<%
if(items != null && !items.isEmpty()){
%>

<div class="bill-box">

    <h2>Bill Details</h2>

    <div class="bill-row">
        <span>Item Total</span>
        <span>₹ <%= String.format("%.2f", subTotal) %></span>
    </div>

    <div class="bill-row">
        <span>GST (5%)</span>
        <span>₹ <%= String.format("%.2f", gst) %></span>
    </div>

    <div class="bill-row">
        <span>Delivery Charge</span>
        <span>₹ <%= deliveryCharge %></span>
    </div>

   
    <div class="bill-row total-row">
        <span>Total Amount</span>
        <span>₹ <%= String.format("%.2f", finalTotal) %></span>
    </div>

    <a href="checkout"
   class="checkout-btn">

   Proceed To Checkout

</a>

</div>

<%
}
%>

</div>

</div>

</body>
</html> 