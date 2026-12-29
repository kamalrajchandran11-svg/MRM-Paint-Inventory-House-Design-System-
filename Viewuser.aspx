<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Viewuser.aspx.cs" Inherits="Viewuser" %>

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
           MRM PAINT - VIEW USER STYLES
        ============================================ */

        .users-section-wrap {
            background: #f8f8f8;
            padding: 50px 30px 60px 30px;
        }

        .users-page-label {
            text-align: center;
            font-family: 'Muli', sans-serif;
            font-size: 13px;
            font-weight: 700;
            color: #aaa;
            text-transform: uppercase;
            letter-spacing: 2px;
            margin-bottom: 8px;
        }

        .users-section-title {
            text-align: center;
            font-family: 'Muli', sans-serif;
            font-size: 30px;
            font-weight: 800;
            color: #cc0000;
            margin-bottom: 8px;
            letter-spacing: 1px;
        }

        .users-title-divider {
            width: 70px;
            height: 3px;
            background: #e7ab3c;
            border: none;
            border-radius: 3px;
            margin: 0 auto 35px auto;
        }

        /* Professional table wrapper â€” no gold border */
        .users-table-wrapper {
            background: #ffffff;
            border-radius: 10px;
            box-shadow: 0px 4px 24px rgba(0, 0, 0, 0.09);
            padding: 0;
            max-width: 1160px;
            margin: 0 auto;
            overflow-x: auto;
            border: 1px solid #e4e4e4;
        }

        /* GridView table */
        #GridView1 {
            width: 100% !important;
            border-collapse: collapse;
            font-family: 'Muli', sans-serif;
            table-layout: auto;
        }

        /* Header */
        #GridView1 th {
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

        #GridView1 thead tr th:first-child { border-top-left-radius: 9px; }
        #GridView1 thead tr th:last-child  { border-top-right-radius: 9px; }

        /* Data rows */
        #GridView1 td {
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

        #GridView1 td.email-col {
            white-space: nowrap !important;
            word-break: normal !important;
            overflow-wrap: normal !important;
            font-size: 11px !important;
            letter-spacing: 0.1px;
            min-width: 180px;
        }

        #GridView1 td.action-col,
        #GridView1 th.action-col {
            white-space: nowrap !important;
            min-width: 84px;
            text-align: center;
        }

        #GridView1 .action-accept,
        #GridView1 .action-reject,
        #GridView1 .action-delete {
            padding: 5px 10px;
            font-size: 11px !important;
            min-width: 72px;
            text-align: center;
        }

        /* Alternating row */
        #GridView1 tr.alt-row td {
            background: #f9fafb !important;
        }

        /* Row hover */
        #GridView1 tr:not(:first-child):hover td {
            background: #eef2f7 !important;
            transition: background 0.2s ease;
        }

        /* Accept action badge â€” green */
        .action-accept {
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

        .action-accept:hover {
            background: #1e7e34;
            color: #ffffff !important;
            text-decoration: none;
        }

        /* Delete action badge â€” dark grey */
        .action-delete {
            display: inline-block;
            background: #6c757d;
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

        .action-delete:hover {
            background: #495057;
            color: #ffffff !important;
            text-decoration: none;
        }

        /* Reject action badge â€” red */
        .action-reject {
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

        .action-reject:hover {
            background: #a71d2a;
            color: #ffffff !important;
            text-decoration: none;
        }

        /* Pager row */
        #GridView1 tr.pager-row td {
            background: #f4f5f7 !important;
            text-align: center;
            padding: 12px !important;
            border-bottom: none !important;
            border-bottom-left-radius: 9px;
            border-bottom-right-radius: 9px;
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

        #GridView1 tr.pager-row td a:hover {
            background: #eef2f7;
            border-color: #bbb;
        }

        #GridView1 tfoot td {
            background: #f4f5f7 !important;
            border: none !important;
        }

        @media (max-width: 768px) {
            .users-table-wrapper { padding: 0; border-radius: 8px; }
            .users-section-wrap { padding: 30px 14px 40px 14px; }
            #GridView1 th,
            #GridView1 td {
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
            location.href = 'Viewuser.aspx?id=' + id;
        }
        function reject(id1) {
            location.href = 'Viewuser.aspx?id1=' + id1;
        }
        function deleteuser(id2) {
            if (confirm('Are you sure you want to delete this user?')) {
                location.href = 'Viewuser.aspx?id2=' + id2;
            }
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
                        <li><a href="Adminvieworder.aspx">Admin View Order</a></li>
                        <li class="active"><a href="Viewuser.aspx">View User</a></li>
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

    <!-- ===== VIEW USER SECTION ===== -->
    <div class="users-section-wrap">

        <p class="users-page-label">MRM Paint App &mdash; Admin Panel</p>
        <h2 class="users-section-title">User Details</h2>
        <hr class="users-title-divider" />

        <!-- Professional table wrapper -->
        <div class="users-table-wrapper">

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
                onpageindexchanging="GridView1_PageIndexChanging"
                onselectedindexchanged="GridView1_SelectedIndexChanged"
                BackColor="White"
                ForeColor="#333333"
                AlternatingRowStyle-CssClass="alt-row"
                PagerStyle-CssClass="pager-row">

                <Columns>

                    <asp:BoundField DataField="id" HeaderText="ID" ItemStyle-Width="60px" HeaderStyle-Width="60px" />

                    <asp:BoundField DataField="Name" HeaderText="Name" ItemStyle-Width="140px" HeaderStyle-Width="140px" />

                    <asp:BoundField DataField="Contactno" HeaderText="Contact No" ItemStyle-Width="130px" HeaderStyle-Width="130px" />

                    <asp:BoundField DataField="Username" HeaderText="Username" ItemStyle-Width="140px" HeaderStyle-Width="140px" />

                    <asp:BoundField DataField="Password" HeaderText="Password" ItemStyle-Width="130px" HeaderStyle-Width="130px" />

                    <asp:BoundField DataField="Emailid" HeaderText="Email ID" ItemStyle-CssClass="email-col" ItemStyle-Width="220px" HeaderStyle-Width="220px" />

                    <asp:BoundField DataField="Status" HeaderText="Status" ItemStyle-Width="100px" HeaderStyle-Width="100px" />

                    <asp:TemplateField HeaderText="Accept">
                        <ItemTemplate>
                            <a href="javascript:accept('<%# DataBinder.Eval(Container.DataItem,"id") %>')"
                                class="action-accept">Accept</a>
                        </ItemTemplate>
                        <HeaderStyle CssClass="action-col" Width="84px" />
                        <ItemStyle HorizontalAlign="Center" CssClass="action-col" Width="84px" />
                    </asp:TemplateField>

                    <asp:TemplateField HeaderText="Reject">
                        <ItemTemplate>
                            <a href="javascript:reject('<%# DataBinder.Eval(Container.DataItem,"id") %>')"
                                class="action-reject">Reject</a>
                        </ItemTemplate>
                        <HeaderStyle CssClass="action-col" Width="84px" />
                        <ItemStyle HorizontalAlign="Center" CssClass="action-col" Width="84px" />
                    </asp:TemplateField>

                    <asp:TemplateField HeaderText="Delete">
                        <ItemTemplate>
                            <a href="javascript:deleteuser('<%# DataBinder.Eval(Container.DataItem,"id") %>')"
                                class="action-delete">Delete</a>
                        </ItemTemplate>
                        <HeaderStyle CssClass="action-col" Width="84px" />
                        <ItemStyle HorizontalAlign="Center" CssClass="action-col" Width="84px" />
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

    </div>
    <!-- End View User Section -->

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

