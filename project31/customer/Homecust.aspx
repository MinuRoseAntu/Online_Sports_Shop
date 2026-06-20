<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Homecust.aspx.cs" Inherits="project31.customer.Homecust" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<title>SPORTLUX - Home</title>

<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600&display=swap" rel="stylesheet"/>

<style>

body{
    margin:0;
    font-family:Poppins;
    background:#f5f7fb;
}

/* HERO */

.hero{
    height:420px;
    background:linear-gradient(rgba(0,0,0,0.6),rgba(0,0,0,0.6)),
    url('https://images.unsplash.com/photo-1517649763962-0c623066013b');
    background-size:cover;
    background-position:center;
    display:flex;
    align-items:center;
    justify-content:center;
    color:white;
    text-align:center;
}

.hero h1{
    font-size:50px;
}

.hero p{
    font-size:18px;
}

.shopbtn{
    margin-top:20px;
    padding:12px 35px;
    background:#ff6a00;
    border:none;
    color:white;
    font-size:16px;
    border-radius:25px;
}

/* SECTION */

.section{
    padding:60px 8%;
}

.section-title{
    font-size:28px;
    font-weight:600;
    margin-bottom:30px;
}

/* CATEGORY */

.category-container{
    display:flex;
    gap:25px;
}

.category-card{
    flex:1;
    background:white;
    border-radius:12px;
    overflow:hidden;
    box-shadow:0 5px 15px rgba(0,0,0,0.1);
}

.category-card img{
    width:100%;
    height:200px;
    object-fit:cover;
}

.category-name{
    padding:15px;
    text-align:center;
    font-weight:600;
}

/* PRODUCTS */

.product-grid{
    display:grid;
    grid-template-columns:repeat(4,1fr);
    gap:25px;
}

.product-card{
    background:white;
    border-radius:10px;
    box-shadow:0 4px 12px rgba(0,0,0,0.08);
    padding:15px;
    text-align:center;
}

.product-card img{
    width:100%;
    height:180px;
    object-fit:contain;
}

.product-name{
    font-weight:600;
}

.price{
    color:#ff6a00;
    font-weight:600;
}

.buybtn{
    margin-top:10px;
    padding:8px 20px;
    border:none;
    background:#0b5ed7;
    color:white;
    border-radius:20px;
}

/* FOOTER */

.footer{
    background:#111;
    color:white;
    text-align:center;
    padding:20px;
    margin-top:50px;
}

</style>
</head>

<body>

<form id="form1" runat="server">

<!-- HERO -->

<div class="hero">
<div>
<h1>Welcome to SPORTLUX</h1>
<p>Your One Stop Shop For All Sports Equipment</p>
<asp:Button ID="Button1" runat="server" Text="Shop Now" CssClass="shopbtn"/>
</div>
</div>


<!-- CATEGORIES -->

<div class="section">

<div class="section-title">Popular Categories</div>

<div class="category-container">

<div class="category-card">
<img src="https://images.unsplash.com/photo-1579952363873-27f3bade9f55"/>
<div class="category-name">Football</div>
</div>

<div class="category-card">
<img src="https://images.unsplash.com/photo-1546519638-68e109498ffc"/>
<div class="category-name">Basketball</div>
</div>

<div class="category-card">
<img src="https://images.unsplash.com/photo-1593341646782-e0b495cff86d"/>
<div class="category-name">Cricket</div>
</div>

<div class="category-card">
<img src="https://images.unsplash.com/photo-1617083934551-5c7c1a6f3b7a"/>
<div class="category-name">Racket Sports</div>
</div>

</div>

</div>



<!-- PRODUCTS -->

<div class="section">

<div class="section-title">Featured Products</div>

<div class="product-grid">

<div class="product-card">
<img src="https://images.unsplash.com/photo-1614632537423-7e5a6c5f3d6e"/>
<div class="product-name">Professional Football</div>
<div class="price">₹1200</div>
<button class="buybtn">View</button>
</div>

<div class="product-card">
<img src="https://images.unsplash.com/photo-1600180758895-4d99b54a6f9d"/>
<div class="product-name">Football Shoes</div>
<div class="price">₹3500</div>
<button class="buybtn">View</button>
</div>

<div class="product-card">
<img src="https://images.unsplash.com/photo-1580089479825-3a1c70d5d4f4"/>
<div class="product-name">Sports Jersey</div>
<div class="price">₹900</div>
<button class="buybtn">View</button>
</div>

<div class="product-card">
<img src="https://images.unsplash.com/photo-1599058917765-a780eda07a3e"/>
<div class="product-name">Goalkeeper Gloves</div>
<div class="price">₹1500</div>
<button class="buybtn">View</button>
</div>

</div>

</div>


<div class="footer">
© 2026 SPORTLUX Sports Shop
</div>

</form>
</body>
</html>