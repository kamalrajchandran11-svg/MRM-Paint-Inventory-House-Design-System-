<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Orderproduct.aspx.cs" Inherits="Orderproduct" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head>
    <meta charset="UTF-8">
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

        .order-section-wrap {
            background: #f8f8f8;
            padding: 46px 18px 58px;
        }
        .order-shell {
            max-width: 1180px;
            margin: 0 auto;
        }
        .order-head-plain {
            text-align: center;
            margin: 0 auto 18px;
            max-width: 720px;
        }
        .order-page-label {
            font-size: 11px;
            font-weight: 700;
            color: #6a7f95;
            letter-spacing: 1.4px;
            text-transform: uppercase;
            margin-bottom: 7px;
            font-family: 'Muli', sans-serif;
        }
        .order-section-title {
            text-align: center;
            font-family: 'Muli', sans-serif;
            font-size: 28px;
            font-weight: 800;
            color: #2f4f6f;
            margin-bottom: 5px;
            line-height: 1.2;
        }
        .order-subtitle {
            color: #647a90;
            font-size: 14px;
            margin: 0;
            font-family: 'Muli', sans-serif;
        }
        #DataList1,
        #DataList1 table,
        #DataList1 tbody,
        #DataList1 tr,
        #DataList1 td {
            border: none !important;
            background: transparent !important;
        }
        #DataList1 table {
            width: auto !important;
            margin: 0 auto;
            border-collapse: separate;
            border-spacing: 10px !important;
        }
        .order-detail-card {
            background: linear-gradient(145deg, rgba(255,255,255,0.9) 0%, rgba(241,248,255,0.8) 100%);
            border: 1px solid rgba(192, 210, 227, 0.92);
            border-radius: 14px;
            box-shadow: 0 12px 24px rgba(31,50,69,0.12);
            overflow: hidden;
            width: 100%;
            max-width: 430px;
            margin: 10px auto 6px;
            font-family: 'Muli', sans-serif;
            transition: transform 0.2s ease, box-shadow 0.2s ease;
        }
        .order-detail-card:hover {
            transform: translateY(-2px);
            box-shadow: 0 16px 30px rgba(31,50,69,0.15);
        }
        .order-detail-card img {
            width: 100%;
            height: 250px;
            object-fit: cover;
            display: block;
            border-bottom: 1px solid #d9e5f1;
        }
        .order-detail-body {
            padding: 18px 20px;
        }
        .order-detail-row {
            display: flex;
            justify-content: space-between;
            align-items: flex-start;
            gap: 12px;
            padding: 9px 0;
            border-bottom: 1px solid #f0f0f0;
            font-size: 14px;
        }
        .order-detail-row:last-child {
            border-bottom: none;
        }
        .order-detail-label {
            color: #888;
            font-weight: 600;
            text-transform: uppercase;
            font-size: 11px;
            letter-spacing: 0.6px;
            padding-top: 2px;
        }
        .order-detail-value {
            color: #222;
            font-weight: 700;
            font-size: 14px;
            text-align: right;
            max-width: 66%;
            line-height: 1.35;
            word-break: break-word;
        }
        .order-card-footer {
            margin-top: 14px;
            padding-top: 14px;
            border-top: 1px solid #e8eef5;
            text-align: center;
        }
        .purchase-wrap {
            text-align: center;
            margin-top: 18px;
        }
        .btn-purchase {
            display: inline-block;
            background: linear-gradient(120deg, #2f4f6f 0%, #43688c 100%);
            color: #ffffff;
            font-family: 'Muli', sans-serif;
            font-size: 13px;
            font-weight: 700;
            padding: 11px 24px;
            min-width: 165px;
            border-radius: 8px;
            text-decoration: none;
            border: none;
            cursor: pointer;
            transition: filter 0.2s ease;
            text-transform: uppercase;
            letter-spacing: 0.8px;
        }
        .btn-purchase:hover {
            filter: brightness(1.08);
            color: #fff;
            text-decoration: none;
        }
        @media (max-width: 767px) {
            .order-section-title { font-size: 24px; }
            .order-detail-card { max-width: 100%; }
            .order-detail-card img { height: 210px; }
            .btn-purchase { width: 100%; max-width: 320px; }
        }

    </style>

    <script language="javascript" type="text/javascript">
        function accept(id) {
            location.href = 'OrderProduct.aspx?id=' + id;
        }
    </script>
</head>

<body>
<form id="form1" runat="server">

    <div id="preloder">
        <div class="loader"></div>
    </div>

    <header class="header-section">
        <div class="header-top"><div class="container"></div></div>
        <div class="container">
            <div class="inner-header">
                <div class="row">
                    <h2 style="font-family:Lucida Sans Typewriter;">
                        <asp:Label ID="Label1" runat="server" Text="MRM PAINT APP" ForeColor="Red" Font-Bold="true" Font-Size="20"></asp:Label>
                    </h2>
                    <div class="col-lg-3 text-right col-md-3">
                        <ul class="nav-right"><li class="heart-icon"></li></ul>
                    </div>
                </div>
            </div>
        </div>
        <div class="nav-item">
            <div class="container">
                <div class="nav-depart"></div>
                <nav class="nav-menu mobile-menu">
                    <ul>
                        <li class="active"><a href="Userhome.aspx">Home</a></li>
                        <li><a href="Product.aspx">Product</a></li>
                        <li><a href="Uservieworder.aspx">View My Order</a></li>
                        <li><a href="Newrequest.aspx">New Design Request</a></li>
                        <li><a href="Index.aspx">Logout</a></li>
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
                        <div class="col-lg-5">
                            <h1></h1>
                            <p>Inspired by You — Working Beautifully, Everywhere</p>
                            <a href="#" class="primary-btn">Shop Now</a>
                        </div>
                    </div>
                    <div class="off-card"><h2>Sale <span>50%</span></h2></div>
                </div>
            </div>
            <div class="single-hero-items set-bg" data-setbg="img/hero-2.jpg">
                <div class="container">
                    <div class="row">
                        <div class="col-lg-5">
                            <h1></h1>
                            <p>Inspired by You — Working Beautifully, Everywhere</p>
                            <a href="#" class="primary-btn">Shop Now</a>
                        </div>
                    </div>
                    <div class="off-card"><h2>Sale <span>50%</span></h2></div>
                </div>
            </div>
        </div>
    </section>

    <!-- ORDER SECTION -->
    <div class="order-section-wrap">
        <div class="order-shell">
        <div class="order-head-plain">
            <p class="order-page-label">MRM Paint App - Product Checkout</p>
            <h2 class="order-section-title">Order Here</h2>
            <p class="order-subtitle">Review selected paint details and continue to cart.</p>
        </div>

        <asp:DataList ID="DataList1" runat="server"
            RepeatColumns="1" RepeatDirection="Horizontal"
            Width="100%" CellPadding="10" CellSpacing="10"
            BorderStyle="None" BorderWidth="0px"
            onselectedindexchanged="DataList1_SelectedIndexChanged">
            <HeaderTemplate></HeaderTemplate>
            <ItemTemplate>
                <div class="order-detail-card">
                    <asp:Image ID="Image1" runat="server"
                        ImageUrl='<%# "./images/" + Eval("Photo") %>'
                        onerror="this.onerror=null;this.src='img/products/paint-bottle-1.svg';" />
                    <div class="order-detail-body">
                        <div class="order-detail-row">
                            <span class="order-detail-label">Category</span>
                            <span class="order-detail-value"><%# Eval("categoryname") %></span>
                        </div>
                        <div class="order-detail-row">
                            <span class="order-detail-label">Sub Category</span>
                            <span class="order-detail-value"><%# Eval("subcategory") %></span>
                        </div>
                        <div class="order-detail-row">
                            <span class="order-detail-label">Paint Design</span>
                            <span class="order-detail-value"><%# Eval("design") %></span>
                        </div>
                        <div class="order-detail-row">
                            <span class="order-detail-label">Amount</span>
                            <span class="order-detail-value">Rs. <%# Eval("Amount") %></span>
                        </div>
                        <div class="order-card-footer">
                            <asp:LinkButton ID="LinkButton6" runat="server"
                                CssClass="btn-purchase"
                                onclick="LinkButton6_Click">Purchase</asp:LinkButton>
                        </div>
                    </div>
                </div>
            </ItemTemplate>
            <ItemStyle HorizontalAlign="Center" VerticalAlign="Top" />
        </asp:DataList>
        </div>
    </div>
    <!-- END ORDER SECTION -->

</form>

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
                                <a href="#"><h5>Purples And Blue</h5></a>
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
                        <h2>Walls Paint</h2>
                        <a href="Userlogin.aspx">Discover More</a>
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
