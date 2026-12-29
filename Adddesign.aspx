<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Adddesign.aspx.cs" Inherits="Adddesign" %>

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
    .adddesign-section-wrap {
    background: #f8f8f8;
    padding: 55px 20px 65px 20px;
}
.adddesign-page-title {
    text-align: center;
    font-family: 'Muli', sans-serif;
    font-size: 11px;
    font-weight: 700;
    color: #aaa;
    text-transform: uppercase;
    letter-spacing: 2px;
    margin-bottom: 10px;
}
.adddesign-card {
    background: #ffffff;
    border: none;
    border-radius: 10px;
    box-shadow: 0 2px 8px rgba(0,0,0,0.08), 0 8px 24px rgba(0,0,0,0.06);
    padding: 44px 50px 38px 50px;
    max-width: 560px;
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
.adddesign-card-title {
    font-family: 'Muli', sans-serif;
    font-size: 22px;
    font-weight: 700;
    color: #cc0000;
    margin-bottom: 4px;
}
.adddesign-card-subtitle {
    font-family: 'Muli', sans-serif;
    font-size: 13px;
    color: #999;
    margin-bottom: 28px;
}
.adddesign-divider {
    border: none;
    border-top: 1px solid #efefef;
    margin-bottom: 28px;
}
.ad-field {
    margin-bottom: 18px;
    text-align: left;
}
.ad-field label {
    display: block;
    font-size: 11px;
    font-weight: 700;
    color: #666;
    margin-bottom: 6px;
    font-family: 'Muli', sans-serif;
    text-transform: uppercase;
    letter-spacing: 0.8px;
}
.adddesign-card input[type="text"],
.adddesign-card select {
    width: 100%;
    border: 1px solid #ddd;
    border-radius: 6px;
    padding: 10px 13px;
    font-size: 14px;
    font-family: 'Muli', sans-serif;
    color: #333;
    outline: none;
    box-sizing: border-box;
    background: #fff;
    transition: border-color 0.2s;
    appearance: none;
    -webkit-appearance: none;
}
.adddesign-card input[type="text"]:focus,
.adddesign-card select:focus {
    border-color: #aaa;
}
.adddesign-card span[id*="RequiredField"] {
    color: #cc0000;
    font-size: 12px;
    font-weight: 700;
    margin-left: 5px;
}
.file-upload-row {
    display: flex;
    align-items: center;
    gap: 10px;
    flex-wrap: wrap;
}
.form-divider {
    border: none;
    border-top: 1px solid #efefef;
    margin: 24px 0 20px 0;
}
.ad-btn-row {
    display: flex;
    gap: 12px;
}
.btn-ad-submit {
    flex: 1;
    background: #222;
    color: #ffffff;
    border: none;
    padding: 12px;
    font-size: 14px;
    font-weight: 700;
    border-radius: 6px;
    cursor: pointer;
    font-family: 'Muli', sans-serif;
    text-transform: uppercase;
    transition: background 0.2s ease;
}
.btn-ad-submit:hover {
    background: #444;
}
.btn-ad-reset {
    flex: 1;
    background: transparent;
    color: #555;
    border: 1px solid #ddd;
    padding: 12px;
    font-size: 14px;
    font-weight: 700;
    border-radius: 6px;
    cursor: pointer;
    font-family: 'Muli', sans-serif;
    text-transform: uppercase;
    transition: background 0.2s ease;
}
.btn-ad-reset:hover {
    background: #f0f0f0;
}
@media (max-width: 580px) {
    .adddesign-card { padding: 28px 16px; }
    .ad-btn-row { flex-direction: column; }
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
                        <li><a href="Adminhome.aspx">Home</a></li>
                        <li class="active"><a href="Adddesign.aspx">Add Products</a></li>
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

    <!-- ===== ADD DESIGN SECTION ===== -->
    <div class="adddesign-section-wrap">

        <p class="adddesign-page-title">MRM Paint App &mdash; Admin Panel</p>

        <!-- Golden Border Card -->
        <div class="adddesign-card">

            <div style="text-align:center;">
                <span class="admin-badge">Administrator</span>
            </div>

            <h2 class="adddesign-card-title">Add Products</h2>
            <p class="adddesign-card-subtitle">Fill in the details to add a new paint product</p>
            <hr class="adddesign-divider" />

            <!-- Category Name -->
            <div class="ad-field">
                <label for="DropDownList1">Category Name</label>
                <asp:DropDownList ID="DropDownList1" runat="server" Width="100%">
                    <asp:ListItem>Select</asp:ListItem>
                    <asp:ListItem>Houses</asp:ListItem>
                    <asp:ListItem>Shops</asp:ListItem>
                    <asp:ListItem>Industries</asp:ListItem>
                </asp:DropDownList>
            </div>

            <!-- Sub Category -->
            <div class="ad-field">
                <label for="DropDownList2">Sub Category</label>
                <asp:DropDownList ID="DropDownList2" runat="server" Width="100%">
                    <asp:ListItem>Select</asp:ListItem>
                    <asp:ListItem>Interior Wall</asp:ListItem>
                    <asp:ListItem>Exterior Wall</asp:ListItem>
                    <asp:ListItem>Wood Metal</asp:ListItem>
                </asp:DropDownList>
            </div>

            <!-- Paint Name -->
            <div class="ad-field">
                <label for="TextBox1">Paint Name</label>
                <asp:TextBox ID="TextBox1" runat="server" placeholder="Enter paint name"></asp:TextBox>
                <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server"
                    ControlToValidate="TextBox1" ErrorMessage="Paint name is required" ForeColor="Red"
                    Font-Size="12px" Display="Dynamic"></asp:RequiredFieldValidator>
            </div>

            <!-- Photo Upload -->
            <div class="ad-field">
                <label>Photo</label>
                <div class="file-upload-row">
                    <asp:FileUpload ID="FileUpload1" runat="server" />
                </div>
            </div>

            <!-- Amount -->
            <div class="ad-field">
                <label for="TextBox3">Amount (Rs.)</label>
                <asp:TextBox ID="TextBox3" runat="server" placeholder="Enter price amount"></asp:TextBox>
                <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server"
                    ControlToValidate="TextBox3" ErrorMessage="Amount is required" ForeColor="Red"
                    Font-Size="12px" Display="Dynamic"></asp:RequiredFieldValidator>
            </div>

            <hr class="form-divider" />

            <!-- Buttons -->
            <div class="ad-btn-row">
                <asp:Button ID="Button1" runat="server" Text="Submit"
                    CssClass="btn-ad-submit"
                    onclick="Button1_Click1" />
                <asp:Button ID="Button2" runat="server" Text="Reset"
                    CssClass="btn-ad-reset"
                    CausesValidation="false"
                    onclick="Button2_Click" />
            </div>

        </div>
        <!-- End Card -->

    </div>
    <!-- End Add Design Section -->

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
                                    <li class="w-icon active"><a href="Userlogin.aspx"><i class="icon_bag_alt"></i></a></li>
                                    <li class="quick-view"><a href="Userlogin.aspx">+ Quick View</a></li>
                                    <li class="w-icon"><a href="Userlogin.aspx"><i class="fa fa-random"></i></a></li>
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
                                    <li class="w-icon active"><a href="Userlogin.aspx"><i class="icon_bag_alt"></i></a></li>
                                    <li class="quick-view"><a href="Userlogin.aspx">+ Quick View</a></li>
                                    <li class="w-icon"><a href="Userlogin.aspx"><i class="fa fa-random"></i></a></li>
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
                                    <li class="w-icon active"><a href="Userlogin.aspx"><i class="icon_bag_alt"></i></a></li>
                                    <li class="quick-view"><a href="Userlogin.aspx">+ Quick View</a></li>
                                    <li class="w-icon"><a href="Userlogin.aspx"><i class="fa fa-random"></i></a></li>
                                </ul>
                            </div>
                            <div class="pi-text">
                                <div class="catagory-name">Undercoats</div>
                                <a href="Userlogin.aspx"><h5>SkyBlue</h5></a>
                                <div class="product-price">Rs.2100</div>
                            </div>
                        </div>
                        <div class="product-item">
                            <div class="pi-pic">
                                <img src="img/products/man-4.jpg" alt="">
                                <div class="icon"><i class="icon_heart_alt"></i></div>
                                <ul>
                                    <li class="w-icon active"><a href="Userlogin.aspx"><i class="icon_bag_alt"></i></a></li>
                                    <li class="quick-view"><a href="Userlogin.aspx">+ Quick View</a></li>
                                    <li class="w-icon"><a href="Userlogin.aspx"><i class="fa fa-random"></i></a></li>
                                </ul>
                            </div>
                            <div class="pi-text">
                                <div class="catagory-name">Interior</div>
                                <a href="Userlogin.aspx"><h5>White</h5></a>
                                <div class="product-price">Rs.2100</div>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="col-lg-3 offset-lg-1">
                    <div class="product-large set-bg m-large" data-setbg="img/products/man-large.jpg">
                        <h2>walls Paint's</h2>
                        <a href="Userlogin.aspx">Discover More</a>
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

