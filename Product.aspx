<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Product.aspx.cs" Inherits="Product" %>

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

    .products-section-wrap {
        padding: 44px 18px 56px;
        background: transparent;
    }

    .products-shell {
        max-width: 1200px;
        margin: 0 auto;
    }

    .products-head {
        background: linear-gradient(145deg, rgba(255,255,255,0.85) 0%, rgba(240,247,255,0.78) 100%);
        border: 1px solid rgba(189, 207, 224, 0.8);
        border-radius: 14px;
        box-shadow: 0 14px 28px rgba(31, 50, 69, 0.11);
        padding: 24px 26px;
        margin-bottom: 22px;
        text-align: center;
    }

    .products-page-label {
        font-size: 11px;
        font-weight: 700;
        color: #6a7f95;
        letter-spacing: 1.5px;
        text-transform: uppercase;
        margin-bottom: 8px;
    }

    .products-section-title {
        color: #2f4f6f;
        font-size: 33px;
        line-height: 1.2;
        font-weight: 800;
        margin-bottom: 8px;
        font-family: 'Muli', sans-serif;
    }

    .products-subtitle {
        font-size: 15px;
        color: #647a90;
        max-width: 780px;
        margin: 0 auto;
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
        width: 100% !important;
        border-collapse: separate;
        border-spacing: 10px !important;
    }

    .paint-card-wrapper {
        background: linear-gradient(145deg, rgba(255,255,255,0.86) 0%, rgba(241,248,255,0.78) 100%);
        border: 1px solid rgba(192, 210, 227, 0.9);
        border-radius: 14px;
        box-shadow: 0 12px 24px rgba(31,50,69,0.12);
        padding: 10px;
        text-align: left;
        width: 100%;
        max-width: 225px;
        margin: 0 auto;
        transition: transform 0.2s ease, box-shadow 0.2s ease;
    }

    .paint-card-wrapper:hover {
        transform: translateY(-3px);
        box-shadow: 0 16px 30px rgba(31,50,69,0.15);
    }

    .paint-img-wrap {
        border-radius: 10px;
        overflow: hidden;
        margin-bottom: 12px;
        background: #dfeaf5;
    }

    .paint-card-wrapper img {
        width: 100%;
        height: 130px;
        object-fit: cover;
        display: block;
    }

    .paint-cat {
        display: inline-block;
        font-size: 9px;
        font-weight: 700;
        text-transform: uppercase;
        letter-spacing: 1px;
        color: #406487;
        background: #e8f1fb;
        padding: 4px 8px;
        border-radius: 999px;
        margin-bottom: 8px;
    }

    .paint-title {
        font-size: 14px;
        color: #22384d;
        font-weight: 800;
        margin-bottom: 6px;
        display: block;
        font-family: 'Muli', sans-serif;
    }

    .paint-design {
        font-size: 12px;
        color: #6a7f95;
        line-height: 1.45;
        min-height: 32px;
        margin-bottom: 10px;
    }

    .paint-color-row {
        display: flex;
        align-items: center;
        gap: 8px;
        margin-bottom: 10px;
        padding: 6px 8px;
        border: 1px solid #dbe7f3;
        border-radius: 8px;
        background: #f7fbff;
    }

    .paint-swatch {
        width: 16px;
        height: 16px;
        border-radius: 50%;
        border: 1px solid rgba(0, 0, 0, 0.2);
        display: inline-block;
        flex-shrink: 0;
    }

    .paint-color-name {
        font-size: 11px;
        font-weight: 700;
        color: #2f4f6f;
        font-family: 'Muli', sans-serif;
        letter-spacing: 0.3px;
        text-transform: uppercase;
    }

    .paint-meta {
        display: flex;
        align-items: center;
        justify-content: space-between;
        gap: 8px;
    }

    .paint-price {
        font-size: 15px;
        font-weight: 800;
        color: #2f5f8e;
    }

    .paint-details-link {
        display: inline-block;
        background: linear-gradient(120deg, #2f4f6f 0%, #43688c 100%);
        color: #fff !important;
        font-size: 11px;
        font-weight: 700;
        text-decoration: none;
        padding: 7px 11px;
        border-radius: 8px;
        font-family: 'Muli', sans-serif;
        transition: filter 0.2s ease;
    }

    .paint-details-link:hover {
        filter: brightness(1.08);
        text-decoration: none;
    }

    @media (max-width: 991px) {
        .products-section-title { font-size: 28px; }
        #DataList1 table { border-spacing: 10px !important; }
        .paint-card-wrapper { max-width: 210px; }
    }

    @media (max-width: 767px) {
        .products-head { padding: 18px 14px; }
        .products-section-title { font-size: 24px; }
        .products-subtitle { font-size: 14px; }
        #DataList1 table { border-spacing: 8px !important; }
        .paint-card-wrapper { max-width: 100%; }
    }

    </style>

    <script language="javascript" type="text/javascript">
        function clearText(field) {
            if (field.defaultValue == field.value) field.value = '';
            else if (field.value == '') field.value = field.defaultValue;
        }
    </script>
    <script language="javascript" type="text/javascript">
        function accept(id) {
            location.href = 'OrderProduct.aspx?id=' + id;
        }
    </script>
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
                        <li><a href="Userhome.aspx">Home</a></li>
                        <li class="active"><a href="Product.aspx">Product</a></li>
                        <li><a href="Uservieworder.aspx">View My Order</a></li>
                        <li><a href="Newrequest.aspx">New Design Request</a></li>
                        <li><a href="Index.aspx">Logout</a></li>
                    </ul>
                </nav>
                <div id="mobile-menu-wrap"></div>
            </div>
        </div>
    </header>
    <!-- Header End -->

    <!-- Products Section -->
    <div class="products-section-wrap">
        <div class="products-shell">
        <asp:DataList ID="DataList1" runat="server"
            RepeatColumns="4"
            RepeatDirection="Horizontal"
            Width="100%"
            CellPadding="5"
            CellSpacing="10"
            BorderStyle="None"
            onitemcommand="DataList1_ItemCommand"
            onitemdatabound="DataList1_ItemDataBound"
            onselectedindexchanged="DataList1_SelectedIndexChanged">

            <HeaderTemplate></HeaderTemplate>

            <ItemTemplate>
                <div class="paint-card-wrapper">

                    <div class="paint-img-wrap">
                        <asp:Image ID="Image1" runat="server"
                            ImageUrl='<%# "./images/" + Eval("Photo") %>'
                            AlternateText='<%# Eval("subcategory") %>'
                            onerror="this.onerror=null;this.src='img/products/paint-bottle-1.svg';" />
                    </div>

                    <span class="paint-cat"><%# Eval("categoryname") %></span>

                    <span class="paint-title"><%# Eval("subcategory") %></span>

                    <p class="paint-design"><%# Eval("design") %></p>

                    <div class="paint-color-row">
                        <asp:Label ID="LabelColorSwatch" runat="server" CssClass="paint-swatch"></asp:Label>
                        <asp:Label ID="LabelColorHex" runat="server" Text='<%# Eval("ColorHex") %>' Visible="false"></asp:Label>
                        <span class="paint-color-name"><%# Eval("ColorLabel") %></span>
                    </div>

                    <div class="paint-meta">
                        <span class="paint-price">Rs. <%# Eval("Amount") %></span>

                        <a href="javascript:accept('<%# DataBinder.Eval(Container.DataItem, "id") %>')"
                            class="paint-details-link">
                            Order Now
                        </a>
                    </div>

                </div>
            </ItemTemplate>

            <ItemStyle HorizontalAlign="Center" VerticalAlign="Top" />

        </asp:DataList>

        </div>
    </div>
    <!-- Products Section End -->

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
                                <img src="img/products/paint-bottle-1.svg" alt="Generic paint bottle image">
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
                                <img src="img/products/paint-bottle-2.svg" alt="Generic paint bottle image">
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
                                <img src="img/products/paint-bottle-3.svg" alt="Generic paint bottle image">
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
                                <img src="img/products/paint-bottle-4.svg" alt="Generic paint bottle image">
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
                    <div class="product-large set-bg m-large" data-setbg="img/products/paint-bottle-large.svg">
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
