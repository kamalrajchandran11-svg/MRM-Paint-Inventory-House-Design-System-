<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Adminlogin.aspx.cs" Inherits="Adminlogin" %>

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

        /* ============================================
           MRM PAINT - ADMIN LOGIN STYLES
        ============================================ */
        .login-section-wrap {
    background: #f8f8f8;
    padding: 60px 20px 70px 20px;
}
.login-page-title {
    text-align: center;
    font-family: 'Muli', sans-serif;
    font-size: 12px;
    font-weight: 600;
    color: #aaa;
    text-transform: uppercase;
    letter-spacing: 2px;
    margin-bottom: 10px;
}
.login-card {
    background: #ffffff;
  border: none;
border-radius: 10px;
box-shadow: 0 2px 8px rgba(0,0,0,0.08), 0 8px 24px rgba(0,0,0,0.06);
    padding: 44px 44px 34px 44px;
    max-width: 440px;
    margin: 0 auto;
    text-align: center;
}
.admin-badge {
    display: inline-block;
    background: #f2f2f2;
    color: #555;
    font-size: 11px;
    font-weight: 700;
    font-family: 'Muli', sans-serif;
    text-transform: uppercase;
    letter-spacing: 1.5px;
    padding: 4px 16px;
    border-radius: 20px;
    margin-bottom: 16px;
}
.login-card-title {
    font-family: 'Muli', sans-serif;
    font-size: 22px;
    font-weight: 700;
    color: #cc0000;
    margin-bottom: 4px;
}
.login-card-subtitle {
    font-family: 'Muli', sans-serif;
    font-size: 13px;
    color: #999;
    margin-bottom: 28px;
}
.login-divider {
    border: none;
    border-top: 1px solid #efefef;
    margin-bottom: 28px;
}
.login-field {
    margin-bottom: 16px;
    text-align: left;
}
.login-field label {
    display: block;
    font-size: 11px;
    font-weight: 700;
    color: #666;
    margin-bottom: 6px;
    font-family: 'Muli', sans-serif;
    text-transform: uppercase;
    letter-spacing: 0.8px;
}
.login-field input[type="text"],
.login-field input[type="password"] {
    width: 100%;
    border: 1px solid #ddd;
    border-radius: 6px;
    padding: 10px 13px;
    font-size: 14px;
    font-family: 'Muli', sans-serif;
    color: #333;
    outline: none;
    box-sizing: border-box;
    transition: border-color 0.2s;
}
.login-field input:focus { border-color: #aaa; }
.login-forgot {
    text-align: right;
    margin-bottom: 22px;
    margin-top: -8px;
}
.login-forgot a {
    font-size: 12px;
    color: #aaa;
    font-family: 'Muli', sans-serif;
    text-decoration: none;
}
.btn-login {
    width: 100%;
    background: #222;
    color: #fff;
    border: none;
    padding: 11px;
    font-size: 14px;
    font-weight: 700;
    border-radius: 6px;
    cursor: pointer;
    font-family: 'Muli', sans-serif;
    margin-bottom: 20px;
}
.login-signup-row, .login-bottom-row {
    font-size: 13px;
    font-family: 'Muli', sans-serif;
    color: #999;
    border-top: 1px solid #efefef;
    padding-top: 18px;
}
.login-signup-row a, .login-bottom-row a {
    color: #222;
    font-weight: 700;
    text-decoration: none;
}
@media (max-width: 520px) {
    .login-card { padding: 28px 16px; }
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
            <div class="container"></div>
        </div>
        <div class="container">
            <div class="inner-header">
                <div class="row">
                    <h2 style="font-family:Lucida Sans Typewriter;">
                        <asp:Label ID="Label1" runat="server" align="center" Text="MRM PAINT APP"
                            ForeColor="Red" Font-Bold="true" Font-Size="20"></asp:Label>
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
                        <li class="active"><a href="index.aspx">Home</a></li>
                        <li><a href="Adminlogin.aspx">Admin</a></li>
                        <li><a href="Userlogin.aspx">User</a></li>
                    </ul>
                </nav>
                <div id="mobile-menu-wrap"></div>
            </div>
        </div>
    </header>
    <!-- Header End -->

    <!-- Hero Section -->
    <section class="hero-section">
        <div class="hero-items owl-carousel">
            <div class="single-hero-items set-bg" data-setbg="img/hero-1.jpg">
                <div class="container">
                    <div class="row">
                        <div class="col-lg-5">
                            <h1></h1>
                            <p>Inspired by You — Working Beautifully, Everywhere</p>
                            <a href="#" class="primary-btn">Shop Now</a>
                        </div>
                    </div>
                    <div class="off-card">
                        <h2>Sale <span>50%</span></h2>
                    </div>
                </div>
            </div>
            <div class="single-hero-items set-bg" data-setbg="img/hero-2.jpg">
                <div class="container">
                    <div class="row">
                        <div class="col-lg-5">
                            <span>Bag, Womens</span>
                            <h1></h1>
                            <p>Inspired by You — Working Beautifully, Everywhere</p>
                            <a href="#" class="primary-btn">Shop Now</a>
                        </div>
                    </div>
                    <div class="off-card">
                        <h2>Sale <span>50%</span></h2>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- ===== ADMIN LOGIN SECTION ===== -->
    <div class="login-section-wrap">

        <p class="login-page-title">MRM Paint App &mdash; Admin Area</p>

        <!-- Golden Border Admin Login Card -->
        <div class="login-card">

            <!-- Admin badge -->
            <span class="admin-badge">Administrator</span>

            <asp:Panel ID="PnlLogin" runat="server">
                <h2 class="login-card-title">Admin Login</h2>
                <p class="login-card-subtitle">Please enter your admin credentials</p>
                <hr class="login-divider" />

                <!-- Username -->
                <div class="login-field">
                    <label for="TextBox1">Username</label>
                    <asp:TextBox ID="TextBox1" runat="server" placeholder="Enter admin username"></asp:TextBox>
                </div>

                <!-- Password -->
                <div class="login-field">
                    <label for="TextBox2">Password</label>
                    <asp:TextBox ID="TextBox2" runat="server" TextMode="Password" placeholder="Enter admin password"></asp:TextBox>
                </div>

                <!-- Forgot password -->
                <div class="login-forgot">
                    <asp:LinkButton ID="LnkForgotPassword" runat="server" OnClick="LnkForgotPassword_Click">Forgot password?</asp:LinkButton>
                </div>

                <asp:Button ID="Button1" runat="server" Text="Sign In"
                    CssClass="btn-login"
                    onclick="Button1_Click" />
            </asp:Panel>

            <asp:Panel ID="PnlForgot" runat="server" Visible="false">
                <h2 class="login-card-title">Forgot Password</h2>
                <p class="login-card-subtitle">Verify your admin email, then set a new password</p>
                <hr class="login-divider" />

                <div class="login-field">
                    <label for="TxtAdminEmail">Admin Email</label>
                    <asp:TextBox ID="TxtAdminEmail" runat="server" placeholder="Enter admin email"></asp:TextBox>
                </div>

                <asp:Button ID="BtnSendOtp" runat="server" Text="Send OTP"
                    CssClass="btn-login"
                    OnClick="BtnSendOtp_Click" />

                <div class="login-field">
                    <label for="TxtOtp">OTP</label>
                    <asp:TextBox ID="TxtOtp" runat="server" placeholder="Enter OTP"></asp:TextBox>
                </div>

                <div class="login-field">
                    <label for="TxtNewPassword">New Password</label>
                    <asp:TextBox ID="TxtNewPassword" runat="server" TextMode="Password" placeholder="Enter new password"></asp:TextBox>
                </div>

                <div class="login-field">
                    <label for="TxtConfirmPassword">Confirm New Password</label>
                    <asp:TextBox ID="TxtConfirmPassword" runat="server" TextMode="Password" placeholder="Confirm new password"></asp:TextBox>
                </div>

                <asp:Button ID="BtnResetPassword" runat="server" Text="Reset Password"
                    CssClass="btn-login"
                    OnClick="BtnResetPassword_Click" />

                <div class="login-forgot" style="text-align:center; margin-top:8px;">
                    <asp:LinkButton ID="LnkBackToLogin" runat="server" OnClick="LnkBackToLogin_Click">Back to Login</asp:LinkButton>
                </div>
            </asp:Panel>

            <!-- Bottom link -->
            <div class="login-bottom-row">
                Not an admin?&nbsp;
                <a href="Userlogin.aspx">Go to User Login</a>
            </div>

        </div>
        <!-- End Admin Login Card -->

    </div>
    <!-- End Admin Login Section -->

</form>

    <!-- Man Banner Section Begin -->
    <section class="man-banner spad">
        <div class="container-fluid">
            <div class="row">
                <div class="col-lg-8">
                    <div class="filter-control">
                        <ul>
                            <li class="active">Accents</li>
                            <li>OffWhites</li>
                            <li>Red&amp;Pinks</li>
                            <li>Neutrals</li>
                        </ul>
                    </div>
                    <div class="product-slider owl-carousel">
                        <div class="product-item">
                            <div class="pi-pic">
                                <img src="img/products/man-1.jpg" alt="">
                                <div class="sale">Sale</div>
                                <div class="icon"><i class="icon_heart_alt"></i></div>
                                <ul>
                                    <li class="w-icon active"><a href="#"><i class="icon_bag_alt"></i></a></li>
                                    <li class="quick-view"><a href="#">+ Quick View</a></li>
                                    <li class="w-icon"><a href="#"><i class="fa fa-random"></i></a></li>
                                </ul>
                            </div>
                            <div class="pi-text">
                                <div class="catagory-name">House</div>
                                <a href="#"><h5>Purbles And Blue</h5></a>
                                <div class="product-price">Rs.2000 <span>Rs.2000</span></div>
                            </div>
                        </div>
                        <div class="product-item">
                            <div class="pi-pic">
                                <img src="img/products/man-2.jpg" alt="">
                                <div class="icon"><i class="icon_heart_alt"></i></div>
                                <ul>
                                    <li class="w-icon active"><a href="#"><i class="icon_bag_alt"></i></a></li>
                                    <li class="quick-view"><a href="#">+ Quick View</a></li>
                                    <li class="w-icon"><a href="#"><i class="fa fa-random"></i></a></li>
                                </ul>
                            </div>
                            <div class="pi-text">
                                <div class="catagory-name">Primers</div>
                                <a href="#"><h5>Red</h5></a>
                                <div class="product-price">Rs.2100</div>
                            </div>
                        </div>
                        <div class="product-item">
                            <div class="pi-pic">
                                <img src="img/products/man-3.jpg" alt="">
                                <div class="icon"><i class="icon_heart_alt"></i></div>
                                <ul>
                                    <li class="w-icon active"><a href="#"><i class="icon_bag_alt"></i></a></li>
                                    <li class="quick-view"><a href="#">+ Quick View</a></li>
                                    <li class="w-icon"><a href="#"><i class="fa fa-random"></i></a></li>
                                </ul>
                            </div>
                            <div class="pi-text">
                                <div class="catagory-name">Undercoats</div>
                                <a href="#"><h5>SkyBlue</h5></a>
                                <div class="product-price">Rs.2100</div>
                            </div>
                        </div>
                        <div class="product-item">
                            <div class="pi-pic">
                                <img src="img/products/man-4.jpg" alt="">
                                <div class="icon"><i class="icon_heart_alt"></i></div>
                                <ul>
                                    <li class="w-icon active"><a href="#"><i class="icon_bag_alt"></i></a></li>
                                    <li class="quick-view"><a href="#">+ Quick View</a></li>
                                    <li class="w-icon"><a href="#"><i class="fa fa-random"></i></a></li>
                                </ul>
                            </div>
                            <div class="pi-text">
                                <div class="catagory-name">Interior</div>
                                <a href="#"><h5>White</h5></a>
                                <div class="product-price">Rs.2100</div>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="col-lg-3 offset-lg-1">
                    <div class="product-large set-bg m-large" data-setbg="img/products/man-large.jpg">
                        <h2>walls Paint's</h2>
                        <a href="#">Discover More</a>
                    </div>
                </div>
            </div>
        </div>
    </section>
    <!-- Man Banner Section End -->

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
</body>
</html>
