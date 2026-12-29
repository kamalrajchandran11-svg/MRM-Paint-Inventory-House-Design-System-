<%@ Page Language="C#" AutoEventWireup="true" CodeFile="viewreqstatus.aspx.cs" Inherits="viewreqstatus" %>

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

        .reqstatus-section-wrap {
            background: #f8f8f8;
            padding: 50px 30px 60px 30px;
        }

        .reqstatus-page-label {
            text-align: center;
            font-family: 'Muli', sans-serif;
            font-size: 13px;
            font-weight: 700;
            color: #aaa;
            text-transform: uppercase;
            letter-spacing: 2px;
            margin-bottom: 8px;
        }

        .reqstatus-section-title {
            text-align: center;
            font-family: 'Muli', sans-serif;
            font-size: 30px;
            font-weight: 800;
            color: #cc0000;
            margin-bottom: 8px;
            letter-spacing: 1px;
        }

        .reqstatus-title-divider {
            width: 70px;
            height: 3px;
            background: #e7ab3c;
            border: none;
            border-radius: 3px;
            margin: 0 auto 35px auto;
        }

        /* Professional table wrapper */
        .reqstatus-table-wrapper {
            background: #ffffff;
            border-radius: 10px;
            box-shadow: 0px 4px 24px rgba(0,0,0,0.09);
            padding: 0;
            max-width: 1200px;
            margin: 0 auto;
            overflow-x: auto;
            border: 1px solid #e4e4e4;
        }

        #GridView1 {
            width: 100% !important;
            border-collapse: collapse;
            font-family: 'Muli', sans-serif;
        }

        #GridView1 th {
            background: #2c3e50 !important;
            color: #ffffff !important;
            font-family: 'Muli', sans-serif !important;
            font-size: 12px !important;
            font-weight: 700 !important;
            text-transform: uppercase;
            letter-spacing: 0.8px;
            padding: 14px 16px !important;
            border: none !important;
            white-space: nowrap;
        }

        #GridView1 thead tr th:first-child { border-top-left-radius: 9px; }
        #GridView1 thead tr th:last-child  { border-top-right-radius: 9px; }

        #GridView1 td {
            font-family: 'Muli', sans-serif !important;
            font-size: 13px !important;
            font-weight: 500 !important;
            font-style: normal !important;
            color: #444 !important;
            padding: 11px 16px !important;
            border-bottom: 1px solid #f0f0f0 !important;
            border-left: none !important;
            border-right: none !important;
            vertical-align: middle;
            white-space: nowrap;
        }

        #GridView1 tr.alt-row td { background: #f9fafb !important; }

        #GridView1 tr:not(:first-child):hover td {
            background: #eef2f7 !important;
            transition: background 0.2s ease;
        }

        /* Status badge */
        .status-pending  { display:inline-block; background:#fff3cd; color:#856404; font-size:11px; font-weight:700; padding:4px 12px; border-radius:20px; font-family:'Muli',sans-serif; }
        .status-accepted { display:inline-block; background:#d4edda; color:#155724; font-size:11px; font-weight:700; padding:4px 12px; border-radius:20px; font-family:'Muli',sans-serif; }
        .status-rejected { display:inline-block; background:#f8d7da; color:#721c24; font-size:11px; font-weight:700; padding:4px 12px; border-radius:20px; font-family:'Muli',sans-serif; }

        /* Images in table */
        #GridView1 td img {
            height: 70px;
            width: 100px;
            object-fit: cover;
            border-radius: 5px;
            border: 1px solid #eee;
        }

        .img-view-link {
            display: inline-block;
            margin-top: 6px;
            padding: 3px 10px;
            border-radius: 14px;
            background: #2c3e50;
            color: #ffffff !important;
            font-size: 11px;
            font-weight: 700;
            text-decoration: none;
            font-family: 'Muli', sans-serif;
            transition: background 0.2s ease;
        }

        .img-view-link:hover {
            background: #1f2e3d;
            color: #ffffff !important;
            text-decoration: none;
        }

        /* Pager */
        #GridView1 tr.pager-row td {
            background: #f4f5f7 !important;
            text-align: center;
            padding: 12px !important;
            border-bottom: none !important;
        }

        #GridView1 tr.pager-row td a,
        #GridView1 tr.pager-row td span {
            display: inline-block;
            padding: 5px 13px;
            margin: 0 2px;
            border-radius: 5px;
            font-family: 'Muli', sans-serif;
            font-size: 13px;
            font-weight: 700;
            color: #2c3e50;
            text-decoration: none;
            border: 1.5px solid #dde1e7;
            background: #fff;
            transition: all 0.2s ease;
        }

        #GridView1 tr.pager-row td span {
            background: #2c3e50;
            color: #fff;
            border-color: #2c3e50;
        }

        #GridView1 tr.pager-row td a:hover { background: #eef2f7; border-color: #bbb; }
        #GridView1 tfoot td { background: #f4f5f7 !important; border: none !important; }

    </style>

    <script language="javascript" type="text/javascript">
        function accept(id) {
            location.href = 'adminviewreq1.aspx?id=' + id;
        }
    </script>
</head>

<body>
<form id="form1" runat="server">

    <div id="preloder"><div class="loader"></div></div>

    <!-- Header -->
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
                        <li><a href="Userhome.aspx">Home</a></li>
                        <li><a href="Product.aspx">Product</a></li>
                        <li><a href="Uservieworder.aspx">View My Order</a></li>
                        <li><a href="Newrequest.aspx">New Design Request</a></li>
                        <li class="active"><a href="viewreqstatus.aspx">View Status</a></li>
                        <li><a href="Index.aspx">Logout</a></li>
                    </ul>
                </nav>
                <div id="mobile-menu-wrap"></div>
            </div>
        </div>
    </header>

    <!-- Hero Section -->
    <section class="hero-section">
        <div class="hero-items owl-carousel">
            <div class="single-hero-items set-bg" data-setbg="img/hero-1.jpg">
                <div class="container">
                    <div class="row"><div class="col-lg-5">
                        <h1></h1><p>Inspired by You — Working Beautifully, Everywhere</p>
                        <a href="#" class="primary-btn">Shop Now</a>
                    </div></div>
                    <div class="off-card"><h2>Sale <span>50%</span></h2></div>
                </div>
            </div>
            <div class="single-hero-items set-bg" data-setbg="img/hero-2.jpg">
                <div class="container">
                    <div class="row"><div class="col-lg-5">
                        <span>Bag, Womens</span><h1></h1>
                        <p>Inspired by You — Working Beautifully, Everywhere</p>
                        <a href="#" class="primary-btn">Shop Now</a>
                    </div></div>
                    <div class="off-card"><h2>Sale <span>50%</span></h2></div>
                </div>
            </div>
        </div>
    </section>

    <!-- ===== VIEW REQUEST STATUS SECTION ===== -->
    <div class="reqstatus-section-wrap">

        <p class="reqstatus-page-label">MRM Paint App &mdash; My Account</p>
        <h2 class="reqstatus-section-title">Requested Designs</h2>
        <hr class="reqstatus-title-divider" />

        <div class="reqstatus-table-wrapper">

            <asp:GridView ID="GridView1" runat="server"
                AutoGenerateColumns="False"
                AllowPaging="True"
                PageSize="5"
                Width="100%"
                CellPadding="0"
                CellSpacing="0"
                GridLines="Horizontal"
                BorderStyle="None"
                BorderWidth="0px"
                onselectedindexchanged="GridView1_SelectedIndexChanged"
                BackColor="White"
                ForeColor="#333333"
                AlternatingRowStyle-CssClass="alt-row"
                PagerStyle-CssClass="pager-row">

                <Columns>
                    <asp:BoundField DataField="id" HeaderText="ID" />
                    <asp:BoundField DataField="username" HeaderText="Username" />
                    <asp:BoundField DataField="countingcolors" HeaderText="Colors" />
                    <asp:BoundField DataField="dateofrequest" HeaderText="Request Date" />
                    <asp:BoundField DataField="firstcolor" HeaderText="1st Color" />
                    <asp:BoundField DataField="secondcolor" HeaderText="2nd Color" />
                    <asp:BoundField DataField="thirdcolor" HeaderText="3rd Color" />
                    <asp:BoundField DataField="fourthcolor" HeaderText="4th Color" />
                    <asp:BoundField DataField="status" HeaderText="Status" />
                    <asp:BoundField DataField="paintingrate" HeaderText="Painting Rate" />

                    <asp:TemplateField HeaderText="Given Image">
                        <ItemTemplate>
                            <asp:Image ID="Image1" runat="server"
                                ImageUrl='<%# "./sampledesign/" + Eval("sampleimage") %>' />
                            <br />
                            <asp:HyperLink ID="lnkViewGiven" runat="server" CssClass="img-view-link" Text="View"
                                NavigateUrl='<%# "./sampledesign/" + Eval("sampleimage") %>' Target="_blank" />
                        </ItemTemplate>
                        <ItemStyle HorizontalAlign="Center" />
                    </asp:TemplateField>

                    <asp:TemplateField HeaderText="Output Image">
                        <ItemTemplate>
                            <asp:Image ID="Image2" runat="server"
                                ImageUrl='<%# "./acceptfiles/" + Eval("replyimage") %>' />
                            <br />
                            <asp:HyperLink ID="lnkViewOutput" runat="server" CssClass="img-view-link" Text="View"
                                NavigateUrl='<%# "./acceptfiles/" + Eval("replyimage") %>' Target="_blank" />
                        </ItemTemplate>
                        <ItemStyle HorizontalAlign="Center" />
                    </asp:TemplateField>
                </Columns>

                <HeaderStyle BackColor="#2c3e50" ForeColor="White" Font-Bold="True" />
                <RowStyle BackColor="White" />
                <AlternatingRowStyle BackColor="#f9fafb" />
                <SelectedRowStyle BackColor="#2c3e50" ForeColor="White" Font-Bold="True" />
                <PagerStyle BackColor="#f4f5f7" ForeColor="#333" HorizontalAlign="Center" />
                <FooterStyle BackColor="#f4f5f7" />

            </asp:GridView>

        </div>

    </div>

</form>

    <!-- Man Banner + Footer (same as other pages) -->
    <section class="man-banner spad">
        <div class="container-fluid">
            <div class="row">
                <div class="col-lg-8">
                    <div class="filter-control"><ul><li class="active">Accents</li><li>OffWhites</li><li>Red&amp;Pinks</li><li>Neutrals</li></ul></div>
                    <div class="product-slider owl-carousel">
                        <div class="product-item"><div class="pi-pic"><img src="img/products/man-1.jpg" alt=""><div class="sale">Sale</div><div class="icon"><i class="icon_heart_alt"></i></div><ul><li class="w-icon active"><a href="Userlogin.aspx"><i class="icon_bag_alt"></i></a></li><li class="quick-view"><a href="Userlogin.aspx">+ Quick View</a></li><li class="w-icon"><a href="Userlogin.aspx"><i class="fa fa-random"></i></a></li></ul></div><div class="pi-text"><div class="catagory-name">House</div><a href="#"><h5>Purbles And Blue</h5></a><div class="product-price">Rs.2000 <span>Rs.2000</span></div></div></div>
                        <div class="product-item"><div class="pi-pic"><img src="img/products/man-2.jpg" alt=""><div class="icon"><i class="icon_heart_alt"></i></div><ul><li class="w-icon active"><a href="Userlogin.aspx"><i class="icon_bag_alt"></i></a></li><li class="quick-view"><a href="Userlogin.aspx">+ Quick View</a></li><li class="w-icon"><a href="Userlogin.aspx"><i class="fa fa-random"></i></a></li></ul></div><div class="pi-text"><div class="catagory-name">Primers</div><a href="#"><h5>Red</h5></a><div class="product-price">Rs.2100</div></div></div>
                        <div class="product-item"><div class="pi-pic"><img src="img/products/man-3.jpg" alt=""><div class="icon"><i class="icon_heart_alt"></i></div><ul><li class="w-icon active"><a href="Userlogin.aspx"><i class="icon_bag_alt"></i></a></li><li class="quick-view"><a href="Userlogin.aspx">+ Quick View</a></li><li class="w-icon"><a href="Userlogin.aspx"><i class="fa fa-random"></i></a></li></ul></div><div class="pi-text"><div class="catagory-name">Undercoats</div><a href="Userlogin.aspx"><h5>SkyBlue</h5></a><div class="product-price">Rs.2100</div></div></div>
                        <div class="product-item"><div class="pi-pic"><img src="img/products/man-4.jpg" alt=""><div class="icon"><i class="icon_heart_alt"></i></div><ul><li class="w-icon active"><a href="Userlogin.aspx"><i class="icon_bag_alt"></i></a></li><li class="quick-view"><a href="Userlogin.aspx">+ Quick View</a></li><li class="w-icon"><a href="Userlogin.aspx"><i class="fa fa-random"></i></a></li></ul></div><div class="pi-text"><div class="catagory-name">Interior</div><a href="Userlogin.aspx"><h5>White</h5></a><div class="product-price">Rs.2100</div></div></div>
                    </div>
                </div>
                <div class="col-lg-3 offset-lg-1"><div class="product-large set-bg m-large" data-setbg="img/products/man-large.jpg"><h2>walls Paint's</h2><a href="Userlogin.aspx">Discover More</a></div></div>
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
