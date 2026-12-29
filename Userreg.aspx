<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Userreg.aspx.cs" Inherits="Userreg" %>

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

        /* ============================================
           MRM PAINT - USER REGISTRATION STYLES
        ============================================ */

        .register-section-wrap {
    background: linear-gradient(135deg, #f0f0f0 0%, #d9d9d9 100%);
    padding: 60px 20px 70px 20px;
}
.register-page-title {
    text-align: center;
    font-family: 'Muli', sans-serif;
    font-size: 12px;
    font-weight: 600;
    color: #aaa;
    text-transform: uppercase;
    letter-spacing: 2px;
    margin-bottom: 10px;
}
.register-card {
    background: #ffffff;
  border: none;
border-radius: 10px;
box-shadow: 0 2px 8px rgba(0,0,0,0.08), 0 8px 24px rgba(0,0,0,0.06);
    padding: 44px 48px 38px 48px;
    max-width: 620px;
    margin: 0 auto;
    border-left: 5px solid #cc0000;
}
.register-card-title {
    font-family: 'Muli', sans-serif;
    font-size: 22px;
    font-weight: 700;
    color: #cc0000;
    margin-bottom: 4px;
    text-align: center;
}
.register-card-subtitle {
    font-family: 'Muli', sans-serif;
    font-size: 13px;
    color: #999;
    margin-bottom: 28px;
    text-align: center;
}
.register-divider {
    border: none;
    border-top: 1px solid #efefef;
    margin-bottom: 28px;
}
.reg-row {
    display: flex;
    gap: 18px;
    margin-bottom: 18px;
}
.reg-col { flex: 1; }
.reg-field { margin-bottom: 18px; }
.reg-field label, .reg-col label {
    display: block;
    font-size: 11px;
    font-weight: 700;
    color: #666;
    margin-bottom: 6px;
    font-family: 'Muli', sans-serif;
    text-transform: uppercase;
    letter-spacing: 0.8px;
}
.register-card input[type="text"],
.register-card input[type="password"] {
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
.register-card input[type="text"]:focus,
.register-card input[type="password"]:focus {
    border-color: #aaa;
}
.register-card .form-divider {
    border: none;
    border-top: 1px solid #efefef;
    margin: 24px 0 20px 0;
}
.reg-btn-row {
    display: flex;
    justify-content: flex-end;
    gap: 10px;
}
.btn-reg-reset {
    background: transparent;
    color: #777;
    border: 1px solid #ddd;
    padding: 9px 22px;
    font-size: 13px;
    border-radius: 6px;
    cursor: pointer;
    font-family: 'Muli', sans-serif;
}
.btn-reg-submit {
    background: #222;
    color: #fff;
    border: none;
    padding: 9px 28px;
    font-size: 13px;
    font-weight: 700;
    border-radius: 6px;
    cursor: pointer;
    font-family: 'Muli', sans-serif;
}
.register-login-row {
    font-size: 13px;
    font-family: 'Muli', sans-serif;
    color: #999;
    border-top: 1px solid #efefef;
    padding-top: 18px;
    margin-top: 20px;
    text-align: center;
}
.register-login-row a {
    color: #222;
    font-weight: 700;
    text-decoration: none;
}
@media (max-width: 580px) {
    .register-card { padding: 28px 16px; }
    .reg-row { flex-direction: column; gap: 0; }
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
                            ForeColor="Red" Font-Bold="true" Font-Size="Medium"></asp:Label>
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
                        <li><a href="index.aspx">Home</a></li>
                        <li><a href="Adminlogin.aspx">Admin</a></li>
                        <li class="active"><a href="Userlogin.aspx">User</a></li>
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

    <!-- ===== REGISTRATION SECTION ===== -->
    <div class="register-section-wrap">

        <p class="register-page-title">MRM Paint App &mdash; New Member</p>

        <!-- Golden Border Registration Card -->
        <div class="register-card">

            <h2 class="register-card-title">User Registration</h2>
            <p class="register-card-subtitle">Create your account to get started</p>
            <hr class="register-divider" />

            <!-- Row 1: Name + Username -->
            <div class="reg-row">
                <div class="reg-col">
                    <label for="TextBox1">Full Name</label>
                    <asp:TextBox ID="TextBox1" runat="server" placeholder="Enter your name"></asp:TextBox>
                </div>
                <div class="reg-col">
                    <label for="TextBox7">Username</label>
                    <asp:TextBox ID="TextBox7" runat="server" placeholder="Choose a username"></asp:TextBox>
                </div>
            </div>

            <!-- Row 2: Password + Contact -->
            <div class="reg-row">
                <div class="reg-col">
                    <label for="TextBox8">Password</label>
                    <asp:TextBox ID="TextBox8" runat="server" TextMode="Password" placeholder="Create a password"></asp:TextBox>
                </div>
                <div class="reg-col">
                    <label for="TextBox5">Contact No</label>
                    <asp:TextBox ID="TextBox5" runat="server" placeholder="Mobile number"></asp:TextBox>
                </div>
            </div>

            <!-- Address -->
            <div class="reg-field">
                <label for="TextBox4">Address</label>
                <asp:TextBox ID="TextBox4" runat="server" placeholder="Enter your address"></asp:TextBox>
            </div>

            <!-- Email -->
            <div class="reg-field">
                <label for="TextBox6">Email ID</label>
                <asp:TextBox ID="TextBox6" runat="server" placeholder="Enter your email"></asp:TextBox>
            </div>

            <hr class="form-divider" />

            <!-- Buttons -->
            <div class="reg-btn-row">
                <button type="button" class="btn-reg-reset" onclick="resetForm()">Reset</button>
                <asp:Button ID="Button1" runat="server" Text="Register"
                    CssClass="btn-reg-submit"
                    onclick="Button1_Click" />
            </div>

            <!-- Already have account -->
            <div class="register-login-row">
                Already have an account?&nbsp;
                <a href="Userlogin.aspx">Sign In</a>
            </div>

        </div>
        <!-- End Registration Card -->

    </div>
    <!-- End Registration Section -->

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

    <script type="text/javascript">
        function resetForm() {
            // Clear all ASP.NET TextBox controls
            document.getElementById("<%=TextBox1.ClientID%>").value = "";
            document.getElementById("<%=TextBox7.ClientID%>").value = "";
            document.getElementById("<%=TextBox8.ClientID%>").value = "";
            document.getElementById("<%=TextBox5.ClientID%>").value = "";
            document.getElementById("<%=TextBox4.ClientID%>").value = "";
            document.getElementById("<%=TextBox6.ClientID%>").value = "";
        }
    </script>
</body>
</html>
