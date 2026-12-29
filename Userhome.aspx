<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Userhome.aspx.cs" Inherits="Userhome" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head>
    <meta charset="UTF-8">
    <meta name="description" content="Fashi Template">
    <meta name="keywords" content="Fashi, unica, creative, html">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta http-equiv="X-UA-Compatible" content="ie=edge">
    <title>MRM PAINT APP</title>

    <!-- Google Font -->
    <link href="https://fonts.googleapis.com/css?family=Muli:300,400,500,600,700,800,900&display=swap" rel="stylesheet">

    <!-- Css Styles -->
    <link rel="stylesheet" href="css/bootstrap.min.css" type="text/css">
    <link rel="stylesheet" href="css/font-awesome.min.css" type="text/css">
    <link rel="stylesheet" href="css/themify-icons.css" type="text/css">
    <link rel="stylesheet" href="css/elegant-icons.css" type="text/css">
    <link rel="stylesheet" href="css/owl.carousel.min.css" type="text/css">
    <link rel="stylesheet" href="css/nice-select.css" type="text/css">
    <link rel="stylesheet" href="css/jquery-ui.min.css" type="text/css">
    <link rel="stylesheet" href="css/slicknav.min.css" type="text/css">
    <link rel="stylesheet" href="css/style.css" type="text/css">

    <style type="text/css">
        .hero-items .single-hero-items.set-bg {
            background-size: cover !important;
            background-position: center center !important;
            min-height: 720px;
            display: flex;
            align-items: center;
        }

        @media (max-width: 768px) {
            .hero-items .single-hero-items.set-bg {
                min-height: 460px;
            }
        }

        .user-home-wrap {
            background: #f8f8f8;
            padding: 60px 20px 70px 20px;
        }
        .user-home-title {
            text-align: center;
            font-family: 'Muli', sans-serif;
            font-size: 12px;
            font-weight: 600;
            color: #9b9b9b;
            text-transform: uppercase;
            letter-spacing: 2px;
            margin-bottom: 16px;
        }
        .user-home-card {
            background: #ffffff;
            border-radius: 10px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.08), 0 8px 24px rgba(0,0,0,0.06);
            padding: 28px 24px;
            text-align: center;
            margin-bottom: 20px;
            min-height: 190px;
        }
        .user-home-card h4 {
            font-family: 'Muli', sans-serif;
            font-size: 20px;
            font-weight: 700;
            color: #222;
            margin-bottom: 10px;
        }
        .user-home-card p {
            font-family: 'Muli', sans-serif;
            color: #7c7c7c;
            font-size: 14px;
            margin-bottom: 16px;
        }
        .user-home-btn {
            display: inline-block;
            background: #222;
            color: #fff;
            padding: 10px 20px;
            border-radius: 6px;
            font-size: 14px;
            font-weight: 700;
            font-family: 'Muli', sans-serif;
            text-decoration: none;
        }
        .user-home-btn:hover {
            color: #fff;
            background: #000;
        }
    </style>
</head>

<body>
<form id="form1" runat="server">
    <!-- Page Preloder -->
    <div id="preloder">
        <div class="loader"></div>
    </div>

    <!-- Header Section Begin -->
    <header class="header-section">
        <div class="header-top">
            <div class="container">
            </div>
        </div>
        <div class="container">
            <div class="inner-header">
                <div class="row">
                  
                       
                            <%--<a href="./index.html">--%>
                             <h2 style="font-family:Lucida Sans Typewriter;"><asp:Label ID="Label1" runat="server" align="center" Text="MRM PAINT APP" ForeColor="Red" Font-Bold="true" Font-Size="20"></asp:Label></h2>
                           
                       
                   
                    <div class="col-lg-3 text-right col-md-3">
                        <ul class="nav-right">
                            <li class="heart-icon">
                            </li>
                        </ul>
                    </div>
                </div>
            </div>
        </div>
        <div class="nav-item">
            <div class="container">
                <div class="nav-depart">
                    <%--<div class="depart-btn">
                        <i class="ti-menu"></i>
                        <span>All departments</span>
                        <ul class="depart-hover">
                            <li class="active"><a href="#">Women’s Clothing</a></li>
                            <li><a href="#">Men’s Clothing</a></li>
                            <li><a href="#">Underwear</a></li>
                            <li><a href="#">Kid's Clothing</a></li>
                            <li><a href="#">Brand Fashion</a></li>
                            <li><a href="#">Accessories/Shoes</a></li>
                            <li><a href="#">Luxury Brands</a></li>
                            <li><a href="#">Brand Outdoor Apparel</a></li>
                        </ul>
                    </div>--%>
                </div>
                <nav class="nav-menu mobile-menu">
                    <ul>
                        <li class="active"><a href="Userhome.aspx">Home</a></li>
                        <li><a href="Product.aspx">Product</a></li>
                        <li><a href="Uservieworder.aspx">View My Order</a></li>
                        <li><a href="Newrequest.aspx">New Design Request</a></li>
                        <li><a href="viewreqstatus.aspx">View Status</a></li>
                        <li><a href="Index.aspx">Logout</a></li>
                    </ul>
                </nav>
                <div id="mobile-menu-wrap"></div>
            </div>
        </div>
    </header>
    <!-- Header End -->

    <!-- Hero Section Begin -->
    <section class="hero-section">
        <div class="hero-items owl-carousel">
            <div class="single-hero-items set-bg" data-setbg="img/hero-1.jpg">
                <div class="container">
                    <div class="row">
                        <div class="col-lg-5">
                            <p>Browse products and place your order quickly.</p>
                        </div>
                    </div>
                </div>
            </div>
            <div class="single-hero-items set-bg" data-setbg="img/hero-2.jpg">
                <div class="container">
                    <div class="row">
                        <div class="col-lg-5">
                            <p>Request custom designs and track status from one page.</p>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <section class="user-home-wrap">
        <div class="container">
            <p class="user-home-title">MRM Paint App - User Dashboard</p>
            <div class="row justify-content-center">
                <div class="col-lg-4 col-md-6">
                    <div class="user-home-card">
                        <h4>Products</h4>
                        <p>Browse available paint products and details.</p>
                        <a href="Product.aspx" class="user-home-btn">Open</a>
                    </div>
                </div>
                <div class="col-lg-4 col-md-6">
                    <div class="user-home-card">
                        <h4>My Orders</h4>
                        <p>View your order history and updates.</p>
                        <a href="Uservieworder.aspx" class="user-home-btn">Open</a>
                    </div>
                </div>
                <div class="col-lg-4 col-md-6">
                    <div class="user-home-card">
                        <h4>New Design Request</h4>
                        <p>Submit custom paint design requirements.</p>
                        <a href="Newrequest.aspx" class="user-home-btn">Open</a>
                    </div>
                </div>
                <div class="col-lg-4 col-md-6">
                    <div class="user-home-card">
                        <h4>Request Status</h4>
                        <p>Track the latest status of your requests.</p>
                        <a href="viewreqstatus.aspx" class="user-home-btn">Open</a>
                    </div>
                </div>
            </div>
        </div>
    </section>


        <!-- Footer Section Begin -->
    <footer class="footer-section" style="background:#111;padding:15px 0;margin-top:30px;">
        <div class="container">
            <div class="text-center" style="color:#fff;">&copy; 2026 MRM Paint App | All Rights Reserved</div>
        </div>
    </footer>
    <!-- Footer Section End -->

    <!-- Js Plugins -->
    <script src="js/jquery-3.3.1.min.js"></script>
    <script src="js/bootstrap.min.js"></script>
    <script src="js/jquery-ui.min.js"></script>
    <script src="js/jquery.countdown.min.js"></script>
    <script src="js/jquery.nice-select.min.js"></script>
    <script src="js/jquery.zoom.min.js"></script>
    <script src="js/jquery.dd.min.js"></script>
    <script src="js/jquery.slicknav.js"></script>
    <script src="js/owl.carousel.min.js"></script>
    <script src="js/main.js"></script>
</form>
</body>

</html>