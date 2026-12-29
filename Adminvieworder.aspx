<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Adminvieworder.aspx.cs" Inherits="Adminvieworder" %>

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

  
        .orders-section-wrap {
            background: #f8f8f8;
            padding: 50px 30px 60px 30px;
        }

        /* Page top label */
        .orders-page-label {
            text-align: center;
            font-family: 'Muli', sans-serif;
            font-size: 13px;
            font-weight: 700;
            color: #aaa;
            text-transform: uppercase;
            letter-spacing: 2px;
            margin-bottom: 8px;
        }

        /* Section title */
        .orders-section-title {
            text-align: center;
            font-family: 'Muli', sans-serif;
            font-size: 30px;
            font-weight: 800;
            color: #cc0000;
            margin-bottom: 8px;
            letter-spacing: 1px;
        }

        /* Gold divider under title */
        .orders-title-divider {
            width: 70px;
            height: 3px;
            background: #e7ab3c;
            border: none;
            border-radius: 3px;
            margin: 0 auto 35px auto;
        }

        /* Professional clean table wrapper */
        .orders-table-wrapper {
            background: #ffffff;
            border-radius: 10px;
            box-shadow: 0px 4px 24px rgba(0, 0, 0, 0.09);
            padding: 0;
            max-width: 1150px;
            margin: 0 auto;
            overflow-x: hidden;
            border: 1px solid #e4e4e4;
        }

        .custom-requests-section {
            margin-top: 34px;
        }

        .custom-requests-title {
            text-align: center;
            font-family: 'Muli', sans-serif;
            font-size: 28px;
            font-weight: 800;
            color: #2f4f6f;
            margin-bottom: 8px;
            letter-spacing: 0.8px;
        }

        .custom-requests-note {
            text-align: center;
            font-family: 'Muli', sans-serif;
            font-size: 13px;
            color: #6e8194;
            margin: 0 0 14px 0;
        }

        /* GridView table itself */
        #GridView1,
        #GridViewColorRequests {
            width: 100% !important;
            border-collapse: collapse;
            font-family: 'Muli', sans-serif;
            table-layout: fixed;
        }

        /* Header row */
        #GridView1 th,
        #GridViewColorRequests th {
            background: #2c3e50 !important;
            color: #ffffff !important;
            font-family: 'Muli', sans-serif !important;
            font-size: 12px !important;
            font-weight: 700 !important;
            text-transform: uppercase;
            letter-spacing: 0.8px;
            padding: 12px 10px !important;
            border: none !important;
            white-space: normal;
            word-break: break-word;
            overflow-wrap: anywhere;
            line-height: 1.3;
            text-align: center;
        }

        /* First header cell rounded top-left */
        #GridView1 thead tr th:first-child,
        #GridViewColorRequests thead tr th:first-child {
            border-top-left-radius: 9px;
        }
        /* Last header cell rounded top-right */
        #GridView1 thead tr th:last-child,
        #GridViewColorRequests thead tr th:last-child {
            border-top-right-radius: 9px;
        }

        /* Data rows */
        #GridView1 td,
        #GridViewColorRequests td {
            font-family: 'Muli', sans-serif !important;
            font-size: 12px !important;
            font-weight: 500 !important;
            font-style: normal !important;
            color: #444 !important;
            padding: 10px 8px !important;
            border-bottom: 1px solid #f0f0f0 !important;
            border-left: none !important;
            border-right: none !important;
            vertical-align: middle;
            white-space: normal;
            word-break: break-word;
            overflow-wrap: anywhere;
            line-height: 1.35;
            text-align: center;
        }

        #GridViewColorRequests td {
            font-size: 12px !important;
            padding: 11px 14px !important;
        }

        #GridView1 .action-delivered,
        #GridView1 .action-notdelivered,
        #GridViewColorRequests .action-delivered,
        #GridViewColorRequests .action-notdelivered {
            white-space: nowrap !important;
        }

        /* Alternating rows */
        #GridView1 tr.alt-row td,
        #GridViewColorRequests tr.alt-row td {
            background: #f9fafb !important;
        }

        /* Row hover */
        #GridView1 tr:not(:first-child):hover td,
        #GridViewColorRequests tr:not(:first-child):hover td {
            background: #eef2f7 !important;
            transition: background 0.2s ease;
        }

        /* Delivered action link */
        .action-delivered {
            display: inline-block;
            background: #28a745;
            color: #ffffff !important;
            font-size: 12px !important;
            font-weight: 700 !important;
            font-style: normal !important;
            padding: 5px 14px;
            border-radius: 20px;
            text-decoration: none;
            font-family: 'Muli', sans-serif !important;
            transition: background 0.2s ease;
            white-space: nowrap;
        }

        .action-delivered:hover {
            background: #1e7e34;
            color: #ffffff !important;
            text-decoration: none;
        }

        /* Not Delivered action link */
        .action-notdelivered {
            display: inline-block;
            background: #dc3545;
            color: #ffffff !important;
            font-size: 12px !important;
            font-weight: 700 !important;
            font-style: normal !important;
            padding: 5px 14px;
            border-radius: 20px;
            text-decoration: none;
            font-family: 'Muli', sans-serif !important;
            transition: background 0.2s ease;
            white-space: nowrap;
        }

        .action-notdelivered:hover {
            background: #a71d2a;
            color: #ffffff !important;
            text-decoration: none;
        }

        #GridViewColorRequests .action-delivered,
        #GridViewColorRequests .action-notdelivered {
            padding: 6px 12px;
            font-size: 11px !important;
            min-width: 92px;
            text-align: center;
        }

        /* Pager row */
        #GridView1 tr.pager-row td,
        #GridViewColorRequests tr.pager-row td {
            background: #f4f5f7 !important;
            text-align: center;
            padding: 12px !important;
            border-bottom: none !important;
            border-bottom-left-radius: 9px;
            border-bottom-right-radius: 9px;
        }

        #GridView1 tr.pager-row td a,
        #GridView1 tr.pager-row td span,
        #GridViewColorRequests tr.pager-row td a,
        #GridViewColorRequests tr.pager-row td span {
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

        #GridView1 tr.pager-row td span,
        #GridViewColorRequests tr.pager-row td span {
            background: #2c3e50;
            color: #fff;
            border-color: #2c3e50;
        }

        #GridView1 tr.pager-row td a:hover,
        #GridViewColorRequests tr.pager-row td a:hover {
            background: #eef2f7;
            border-color: #bbb;
        }

        /* Footer row */
        #GridView1 tfoot td,
        #GridViewColorRequests tfoot td {
            background: #f4f5f7 !important;
            border: none !important;
        }

        /* Responsive note */
        @media (max-width: 768px) {
            .orders-table-wrapper {
                padding: 0;
                border-radius: 8px;
            }
            #GridView1 th,
            #GridView1 td,
            #GridViewColorRequests th,
            #GridViewColorRequests td {
                font-size: 11px !important;
                padding: 8px 6px !important;
            }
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

    <script language="javascript" type="text/javascript">
        function accept(id) {
            location.href = 'Adminvieworder.aspx?id=' + id;
        }

        function approveColor(id) {
            location.href = 'Adminvieworder.aspx?crid=' + id + '&caction=approve';
        }

        function rejectColor(id) {
            location.href = 'Adminvieworder.aspx?crid=' + id + '&caction=reject';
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
                        <li><a href="Adddesign.aspx">Add Products</a></li>
                        <li class="active"><a href="Adminvieworder.aspx">Admin View Order</a></li>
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

    <!-- ===== ORDERS SECTION ===== -->
    <div class="orders-section-wrap">

        <p class="orders-page-label">MRM Paint App &mdash; Admin Panel</p>
        <h2 class="orders-section-title">User Orders</h2>
        <hr class="orders-title-divider" />

        <!-- Golden border wrapper around the table -->
        <div class="orders-table-wrapper">

            <asp:GridView ID="GridView1" runat="server"
                AutoGenerateColumns="False"
                AllowPaging="True"
                PageSize="10"
                Width="100%"
                CellPadding="0"
                CellSpacing="0"
                GridLines="Horizontal"
                BorderStyle="None"
                BorderWidth="0px"
                onpageindexchanging="GridView1_PageIndexChanging"
                onselectedindexchanged="GridView1_SelectedIndexChanged"
                BackColor="White"
                ForeColor="#333333"
                RowStyle-CssClass=""
                AlternatingRowStyle-CssClass="alt-row"
                PagerStyle-CssClass="pager-row"
                FooterStyle-CssClass="">

                <Columns>

                    <asp:BoundField DataField="id" HeaderText="Id" Visible="false" />

                    <asp:BoundField DataField="username" HeaderText="Username" />

                    <asp:BoundField DataField="Itemname" HeaderText="Item Name" />

                    <asp:BoundField DataField="Categories" HeaderText="Categories" />

                    <asp:BoundField DataField="Quantity" HeaderText="Qty" />

                    <asp:BoundField DataField="Cost" HeaderText="Cost" />

                    <asp:BoundField DataField="Totalcost" HeaderText="Total Cost" />

                    <asp:BoundField DataField="Paymenttype" HeaderText="Payment" />

                    <asp:BoundField DataField="Purchasedate" HeaderText="Date" />

                    <asp:BoundField DataField="Status" HeaderText="Status" />

                    <asp:TemplateField HeaderText="Delivered">
                        <ItemTemplate>
                            <a href="javascript:accept('<%# DataBinder.Eval(Container.DataItem,"id") %>')"
                                class="action-delivered">Delivered</a>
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
                <SortedAscendingCellStyle BackColor="#F5F5F5" />
                <SortedAscendingHeaderStyle BackColor="#3d5166" />
                <SortedDescendingCellStyle BackColor="#EBEBEB" />
                <SortedDescendingHeaderStyle BackColor="#1a2a38" />

            </asp:GridView>

        </div>
        <!-- End Table Wrapper -->

        <div class="custom-requests-section">
        <h2 class="custom-requests-title">Custom Color Requests</h2>
        <p class="custom-requests-note">Review color requests and mark availability clearly.</p>
        <hr class="orders-title-divider" />

        <div class="orders-table-wrapper">
            <asp:GridView ID="GridViewColorRequests" runat="server"
                AutoGenerateColumns="False"
                AllowPaging="True"
                PageSize="10"
                Width="100%"
                CellPadding="0"
                CellSpacing="0"
                GridLines="Horizontal"
                BorderStyle="None"
                BorderWidth="0px"
                onpageindexchanging="GridViewColorRequests_PageIndexChanging"
                BackColor="White"
                ForeColor="#333333"
                AlternatingRowStyle-CssClass="alt-row"
                PagerStyle-CssClass="pager-row">

                <Columns>
                    <asp:BoundField DataField="Id" HeaderText="Id" />
                    <asp:BoundField DataField="UserName" HeaderText="Username" />
                    <asp:BoundField DataField="CategoryName" HeaderText="Category" />
                    <asp:BoundField DataField="SubCategory" HeaderText="Item" />
                    <asp:BoundField DataField="RequestedColor" HeaderText="Requested Color" />
                    <asp:BoundField DataField="Quantity" HeaderText="Qty" />
                    <asp:BoundField DataField="TotalCost" HeaderText="Total" />
                    <asp:BoundField DataField="KnownAvailable" HeaderText="Color In DB" />
                    <asp:BoundField DataField="Status" HeaderText="Status" />

                    <asp:TemplateField HeaderText="Available">
                        <ItemTemplate>
                            <a href="javascript:approveColor('<%# DataBinder.Eval(Container.DataItem,"Id") %>')"
                                class="action-delivered">Available</a>
                        </ItemTemplate>
                        <ItemStyle HorizontalAlign="Center" />
                    </asp:TemplateField>

                    <asp:TemplateField HeaderText="Not Available">
                        <ItemTemplate>
                            <a href="javascript:rejectColor('<%# DataBinder.Eval(Container.DataItem,"Id") %>')"
                                class="action-notdelivered">Not Available</a>
                        </ItemTemplate>
                        <ItemStyle HorizontalAlign="Center" />
                    </asp:TemplateField>

                </Columns>

                <HeaderStyle BackColor="#2c3e50" ForeColor="White" Font-Bold="True" />
                <RowStyle BackColor="White" />
                <AlternatingRowStyle BackColor="#f9fafb" />
                <PagerStyle BackColor="#f4f5f7" ForeColor="#333" HorizontalAlign="Center" />

            </asp:GridView>
        </div>
        </div>

    </div>
    <!-- End Orders Section -->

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

