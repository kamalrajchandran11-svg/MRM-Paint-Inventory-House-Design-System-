<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Adminhome.aspx.cs" Inherits="Adminhome" %>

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

        .admin-home-wrap {
            background: #f8f8f8;
            padding: 60px 20px 70px 20px;
        }
        .admin-home-title {
            text-align: center;
            font-family: 'Muli', sans-serif;
            font-size: 12px;
            font-weight: 600;
            color: #9b9b9b;
            text-transform: uppercase;
            letter-spacing: 2px;
            margin-bottom: 16px;
        }
        .admin-home-card {
            background: #ffffff;
            border-radius: 10px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.08), 0 8px 24px rgba(0,0,0,0.06);
            padding: 28px 24px;
            text-align: center;
            margin-bottom: 20px;
            min-height: 190px;
        }
        .admin-home-card h4 {
            font-family: 'Muli', sans-serif;
            font-size: 20px;
            font-weight: 700;
            color: #222;
            margin-bottom: 10px;
        }
        .admin-home-card p {
            font-family: 'Muli', sans-serif;
            color: #7c7c7c;
            font-size: 14px;
            margin-bottom: 16px;
        }
        .admin-home-btn {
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
        .admin-home-btn:hover {
            color: #fff;
            background: #000;
        }

        @media (min-width: 992px) {
            .nav-menu ul {
                display: flex;
                justify-content: center;
                align-items: center;
                flex-wrap: nowrap;
            }
            .nav-menu ul li {
                margin-right: 0;
                flex: 0 0 auto;
            }
            .nav-menu ul li a {
                font-size: 12px;
                padding: 16px 8px 13px;
                white-space: nowrap;
            }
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
                            <li class="active"><a href="#">Womenâ€™s Clothing</a></li>
                            <li><a href="#">Menâ€™s Clothing</a></li>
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
                        <li class="active"><a href="Adminhome.aspx">Home</a></li>
                        <li><a href="Adddesign.aspx">Add Products</a></li>
                        <li><a href="Adminvieworder.aspx">Admin View Order</a></li>
                        <li><a href="Viewuser.aspx">View User</a></li>
                        <li><a href="Viewdesign.aspx">Update Products</a></li>
                        <li><a href="Adminviewnewrequest.aspx">Admin View New Request</a></li>
                        <li><a href="Adminemployee.aspx">Employee Details</a></li>
                        <li><a href="report.aspx">Report</a></li>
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
                            <p>Manage users, designs and reports with one dashboard.</p>
                        </div>
                    </div>
                </div>
            </div>
            <div class="single-hero-items set-bg" data-setbg="img/hero-2.jpg">
                <div class="container">
                    <div class="row">
                        <div class="col-lg-5">
                            <p>Quickly navigate to all admin tools from this page.</p>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <section class="admin-home-wrap">
        <div class="container">
            <p class="admin-home-title">MRM Paint App - Admin Dashboard</p>
            <div class="row justify-content-center">
                <div class="col-lg-4 col-md-6">
                    <div class="admin-home-card">
                        <h4>Add Products</h4>
                        <p>Add new paint products and details.</p>
                        <a href="Adddesign.aspx" class="admin-home-btn">Open</a>
                    </div>
                </div>
                <div class="col-lg-4 col-md-6">
                    <div class="admin-home-card">
                        <h4>View Orders</h4>
                        <p>Check all customer paint orders.</p>
                        <a href="Adminvieworder.aspx" class="admin-home-btn">Open</a>
                    </div>
                </div>
                <div class="col-lg-4 col-md-6">
                    <div class="admin-home-card">
                        <h4>View Users</h4>
                        <p>Review registered user details.</p>
                        <a href="Viewuser.aspx" class="admin-home-btn">Open</a>
                    </div>
                </div>
                <div class="col-lg-4 col-md-6">
                    <div class="admin-home-card">
                        <h4>Update Products</h4>
                        <p>Update product details and stock.</p>
                        <a href="Viewdesign.aspx" class="admin-home-btn">Open</a>
                    </div>
                </div>
                <div class="col-lg-4 col-md-6">
                    <div class="admin-home-card">
                        <h4>New Requests</h4>
                        <p>Handle incoming design requests.</p>
                        <a href="Adminviewnewrequest.aspx" class="admin-home-btn">Open</a>
                    </div>
                </div>
                <div class="col-lg-4 col-md-6">
                    <div class="admin-home-card">
                        <h4>Employee Details</h4>
                        <p>Manage employee records and status.</p>
                        <a href="Adminemployee.aspx" class="admin-home-btn">Open</a>
                    </div>
                </div>
                <div class="col-lg-4 col-md-6">
                    <div class="admin-home-card">
                        <h4>Reports</h4>
                        <p>Generate and review admin reports.</p>
                        <a href="report.aspx" class="admin-home-btn">Open</a>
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
