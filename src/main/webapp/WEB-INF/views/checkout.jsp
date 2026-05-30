<%@ page language="java"
contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>

<head>

<meta charset="UTF-8">

<title>Checkout</title>

<style>

*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:Arial,sans-serif;
}

body{
    background:#0f0f0f;
    color:white;
    padding:40px;
}

/* MAIN CONTAINER */

.checkout-container{
    display:flex;
    gap:30px;
    flex-wrap:wrap;
}

/* LEFT SIDE */

.checkout-left{
    flex:2;
    background:#1b1b1b;
    padding:30px;
    border-radius:20px;
}

/* RIGHT SIDE */

.checkout-right{
    flex:1;
    background:#032d1f;
    padding:30px;
    border-radius:20px;
    height:fit-content;
    border:1px solid #00c853;
}

/* TITLE */

h1{
    color:#ff7b00;
    margin-bottom:30px;
}

/* INPUT GROUP */

.input-group{
    margin-bottom:20px;
}

.input-group label{
    display:block;
    margin-bottom:8px;
    color:#d1d5db;
    font-size:15px;
}

.input-group input,
.input-group textarea,
.input-group select{

    width:100%;
    padding:14px;
    border:none;
    border-radius:12px;
    background:#2b2b2b;
    color:white;
    font-size:15px;
    outline:none;
}

/* TEXTAREA */

textarea{
    resize:none;
    height:100px;
}

/* BILL DETAILS */

.bill-title{
    font-size:34px;
    margin-bottom:25px;
    color:#4ade80;
    font-weight:bold;
}

.bill-row{
    display:flex;
    justify-content:space-between;
    margin-bottom:20px;
    font-size:20px;
}

.total{
    border-top:1px solid rgba(255,255,255,0.2);
    padding-top:20px;
    margin-top:20px;
    font-size:32px;
    font-weight:bold;
}

/* BUTTON */

.place-btn{
    width:100%;
    margin-top:30px;
    background:#00c853;
    border:none;
    padding:18px;
    border-radius:14px;
    color:white;
    font-size:22px;
    font-weight:bold;
    cursor:pointer;
    transition:0.3s;
}

.place-btn:hover{
    background:#00b248;
    transform:scale(1.02);
}

/* HOME BUTTON */

.top-bar{
    display:flex;
    justify-content:flex-end;
    margin-bottom:30px;
}

.home-btn{
    background:#16a34a;
    color:white;
    text-decoration:none;
    padding:12px 22px;
    border-radius:10px;
    font-weight:bold;
    transition:0.3s;
}

.home-btn:hover{
    background:#15803d;
}

</style>

</head>

<body>

<!-- TOP BUTTON -->

<div class="top-bar">

    <a href="restaurants"
       class="home-btn">

       ← Home

    </a>

</div>

<h1>Checkout</h1>

<div class="checkout-container">

    <!-- LEFT SIDE -->

    <div class="checkout-left">

       <form action="<%=request.getContextPath()%>/placeOrder" method="post">

    <div class="input-group">
        <label>Full Name</label>
        <input type="text" name="name" required>
    </div>

    <div class="input-group">
        <label>Phone Number</label>
        <input type="text" name="phone" required>
    </div>

    <div class="input-group">
        <label>Delivery Address</label>
        <textarea name="address" required></textarea>
    </div>

    <div class="input-group">
        <label>Landmark</label>
        <input type="text" name="landmark">
    </div>

    <div class="input-group">
        <label>Payment Method</label>
        <select name="paymentMode">
            <option>Cash On Delivery</option>
            <option>UPI</option>
            <option>Card</option>
        </select>
    </div>

    <button type="submit" class="place-btn">
        Place Order
    </button>

</form>

    </div>

    <!-- RIGHT SIDE -->

    <div class="checkout-right">

        <div class="bill-title">

            Bill Details

        </div>

        <div class="bill-row">

            <span>Item Total</span>

            <span>₹ 770.00</span>

        </div>

        <div class="bill-row">

            <span>GST (5%)</span>

            <span>₹ 38.50</span>

        </div>

        <div class="bill-row">

            <span>Delivery Charge</span>

            <span>₹ 40.00</span>

        </div>

        <div class="bill-row total">

            <span>Total Amount</span>

            <span>₹ 858.50</span>

        </div>

    </div>

</div>

</body>
</html>