<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Index.aspx.cs" Inherits="Index" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head>
    <meta charset="UTF-8">
    <meta name="description" content="Fashi Template">
    <meta name="keywords" content="Fashi, unica, creative, html">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta http-equiv="X-UA-Compatible" content="ie=edge">
    <title>MRM PAINT APP</title>

    <link href="https://fonts.googleapis.com/css?family=Muli:300,400,500,600,700,800,900&display=swap" rel="stylesheet">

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
        .hero-copy-box {
            background: rgba(0, 0, 0, 0.42);
            border-radius: 8px;
            padding: 20px 22px;
            max-width: 500px;
        }
        .hero-copy-box h1 {
            margin: 0 0 10px 0;
            font-family: 'Muli', sans-serif;
            color: #ffffff;
            font-size: 34px;
            font-weight: 800;
            line-height: 1.25;
        }
        .hero-copy-box p {
            margin: 0 0 15px 0;
            color: #ecf4ff;
            font-family: 'Muli', sans-serif;
            font-size: 15px;
            line-height: 1.6;
            font-weight: 600;
        }
        .home-login-wrap {
            background: #f8f8f8;
            padding: 60px 20px 70px 20px;
        }
        .home-login-title {
            text-align: center;
            font-family: 'Muli', sans-serif;
            font-size: 12px;
            font-weight: 600;
            color: #9b9b9b;
            text-transform: uppercase;
            letter-spacing: 2px;
            margin-bottom: 16px;
        }
        .home-login-card {
            background: #ffffff;
            border-radius: 10px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.08), 0 8px 24px rgba(0,0,0,0.06);
            padding: 34px 28px;
            text-align: center;
            margin-bottom: 20px;
        }
        .home-login-card h3 {
            font-family: 'Muli', sans-serif;
            font-size: 22px;
            font-weight: 700;
            color: #222;
            margin-bottom: 8px;
        }
        .home-login-card p {
            font-family: 'Muli', sans-serif;
            color: #7c7c7c;
            font-size: 14px;
            margin-bottom: 18px;
        }
        .home-login-btn {
            display: inline-block;
            background: #222;
            color: #fff;
            padding: 10px 22px;
            border-radius: 6px;
            font-size: 14px;
            font-weight: 700;
            font-family: 'Muli', sans-serif;
            text-decoration: none;
        }
        .home-login-btn:hover {
            color: #fff;
            background: #000;
        }
        @media (max-width: 768px) {
            .hero-items .single-hero-items.set-bg {
                min-height: 460px;
            }
            .hero-copy-box h1 {
                font-size: 26px;
            }
            .hero-copy-box {
                padding: 16px;
            }
        }
    </style>
</head>

<body>
<form id="form1" runat="server">

    <div id="preloder">
        <div class="loader"></div>
    </div>

    <header class="header-section">
        <div class="header-top">
            <div class="container"></div>
        </div>
        <div class="container">
            <div class="inner-header">
                <div class="row">
                    <h2 style="font-family:Lucida Sans Typewriter;">
                        <asp:Label ID="Label1" runat="server" align="center" Text="MRM PAINT APP" ForeColor="Red" Font-Bold="true" Font-Size="20"></asp:Label>
                    </h2>
                    <div class="col-lg-3 text-right col-md-3">
                        <ul class="nav-right">
                            <li class="heart-icon"></li>
                        </ul>
                    </div>
                </div>
            </div>
        </div>
        <div class="nav-item">
            <div class="container">
                <div class="nav-depart"></div>
                <nav class="nav-menu mobile-menu">
                    <ul>
                        <li class="active"><a href="Index.aspx">Home</a></li>
                        <li><a href="Adminlogin.aspx">Admin</a></li>
                        <li><a href="Userlogin.aspx">User</a></li>
                    </ul>
                </nav>
                <div id="mobile-menu-wrap"></div>
            </div>
        </div>
    </header>

    <section class="hero-section">
        <div class="hero-items owl-carousel">
            <div class="single-hero-items set-bg" data-setbg="img/hero-1.jpg">
                <div class="container">
                    <div class="row">
                        <div class="col-lg-6">
                            <div class="hero-copy-box">
                                <h1>MRM Paint App</h1>
                                <p>Choose beautiful paint combinations for your home with a simple and clean experience.</p>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            <div class="single-hero-items set-bg" data-setbg="img/hero-2.jpg">
                <div class="container">
                    <div class="row">
                        <div class="col-lg-6">
                            <div class="hero-copy-box">
                                <h1>Color Your Space</h1>
                                <p>Explore paint shades that match walls, furniture, and interior style perfectly.</p>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <section class="home-login-wrap">
        <div class="container">
            <p class="home-login-title">MRM Paint App - Welcome</p>
            <div class="row justify-content-center">
                <div class="col-lg-4 col-md-6">
                    <div class="home-login-card">
                        <h3>Admin Login</h3>
                        <p>Manage designs, orders and reports.</p>
                        <a href="Adminlogin.aspx" class="home-login-btn">Login</a>
                    </div>
                </div>
                <div class="col-lg-4 col-md-6">
                    <div class="home-login-card">
                        <h3>User Login</h3>
                        <p>Explore paint designs and place orders.</p>
                        <a href="Userlogin.aspx" class="home-login-btn">Login</a>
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

</form>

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
</body>

</html>