<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Adminviewnewrequest.aspx.cs" Inherits="Adminviewnewrequest" %>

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

      
        .newreq-section-wrap {
            background: #f8f8f8;
            padding: 34px 20px 40px 20px;
        }

        .newreq-page-label {
            text-align: center;
            font-family: 'Muli', sans-serif;
            font-size: 13px;
            font-weight: 700;
            color: #aaa;
            text-transform: uppercase;
            letter-spacing: 2px;
            margin-bottom: 8px;
        }

        .newreq-section-title {
            text-align: center;
            font-family: 'Muli', sans-serif;
            font-size: 26px;
            font-weight: 800;
            color: #cc0000;
            margin-bottom: 6px;
            letter-spacing: 1px;
        }

        .newreq-title-divider {
            width: 70px;
            height: 3px;
            background: #e7ab3c;
            border: none;
            border-radius: 3px;
            margin: 0 auto 24px auto;
        }

        /* Professional table wrapper */
        .newreq-table-wrapper {
            background: #ffffff;
            border-radius: 10px;
            box-shadow: 0px 4px 24px rgba(0, 0, 0, 0.09);
            padding: 0;
            max-width: 1080px;
            margin: 0 auto;
            overflow-x: visible;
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
            font-size: 11px !important;
            font-weight: 700 !important;
            text-transform: uppercase;
            letter-spacing: 0.6px;
            padding: 10px 10px !important;
            border: none !important;
            white-space: normal;
        }

        #GridView1 thead tr th:first-child { border-top-left-radius: 9px; }
        #GridView1 thead tr th:last-child  { border-top-right-radius: 9px; }

        #GridView1 td {
            font-family: 'Muli', sans-serif !important;
            font-size: 12px !important;
            font-weight: 500 !important;
            font-style: normal !important;
            color: #444 !important;
            padding: 8px 10px !important;
            border-bottom: 1px solid #f0f0f0 !important;
            border-left: none !important;
            border-right: none !important;
            vertical-align: middle;
            white-space: normal;
            line-height: 1.35;
        }

        #GridView1 tr.alt-row td {
            background: #f9fafb !important;
        }

        #GridView1 tr:not(:first-child):hover td {
            background: #eef2f7 !important;
            transition: background 0.2s ease;
        }

        /* View badge â€” blue */
        .action-view {
            display: inline-block;
            background: #1a4fa0;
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

        .action-view:hover {
            background: #133a7a;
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

        #GridView1 tr.pager-row td a:hover {
            background: #eef2f7;
            border-color: #bbb;
        }

        #GridView1 tfoot td {
            background: #f4f5f7 !important;
            border: none !important;
        }

        /* Sample image in table */
        #GridView1 td img {
            height: 56px;
            width: 84px;
            object-fit: cover;
            border-radius: 5px;
            border: 1px solid #eee;
        }

        .req-status-badge {
            display: inline-block;
            padding: 3px 10px;
            border-radius: 12px;
            font-size: 10px;
            font-weight: 700;
            letter-spacing: 0.3px;
            text-transform: uppercase;
            line-height: 1.2;
        }

        .status-pending {
            background: #fff1f1;
            color: #b3261e;
            border: 1px solid #f3c8c4;
        }

        .status-completed {
            background: #e9f8ee;
            color: #1f7a3d;
            border: 1px solid #b7e6c6;
        }

        .reply-view-link {
            display: inline-block;
            margin-top: 3px;
            color: #1a4fa0;
            font-size: 11px;
            font-weight: 700;
            text-decoration: none;
        }

        .reply-view-link:hover {
            color: #133a7a;
            text-decoration: underline;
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
            location.href = 'adminviewreq1.aspx?id=' + id;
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
                        <li><a href="Viewuser.aspx">View User</a></li>
                        <li><a href="Viewdesign.aspx">Update Products</a></li>
                        <li class="active"><a href="Adminviewnewrequest.aspx">Admin View New Request</a></li>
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

    <!-- ===== ADMIN VIEW NEW REQUEST SECTION ===== -->
    <div class="newreq-section-wrap">

        <p class="newreq-page-label">MRM Paint App &mdash; Admin Panel</p>
        <h2 class="newreq-section-title">User Design Requests</h2>
        <hr class="newreq-title-divider" />

        <div class="newreq-table-wrapper">

           <asp:GridView ID="GridView1" runat="server"
    AutoGenerateColumns="False"
        AllowPaging="False"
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

                    <asp:BoundField DataField="countingcolors" HeaderText="Counting Colors" />

                    <asp:BoundField DataField="dateofrequest" HeaderText="Request Date" />

                    <asp:BoundField DataField="emailid" HeaderText="Email ID" />

                    <asp:TemplateField HeaderText="Sample Photo">
                        <ItemTemplate>
                            <asp:Image ID="Image1" runat="server"
                                ImageUrl='<%# "./sampledesign/" + Eval("sampleimage") %>' />
                        </ItemTemplate>
                        <ItemStyle HorizontalAlign="Center" />
                    </asp:TemplateField>

                    <asp:TemplateField HeaderText="View">
                        <ItemTemplate>
                            <a href="javascript:accept('<%# DataBinder.Eval(Container.DataItem,"id") %>')"
                                class="action-view">View</a>
                        </ItemTemplate>
                        <ItemStyle HorizontalAlign="Center" />
                    </asp:TemplateField>

                    <asp:TemplateField HeaderText="Admin Uploaded Image">
                        <ItemTemplate>
                            <asp:Image ID="ImageReply" runat="server"
                                Visible='<%# HasReplyImage(Eval("replyimage")) %>'
                                ImageUrl='<%# GetReplyImageUrl(Eval("replyimage")) %>' />
                            <br runat="server" visible='<%# HasReplyImage(Eval("replyimage")) %>' />
                            <asp:HyperLink ID="ReplyImageViewLink" runat="server"
                                CssClass="reply-view-link"
                                NavigateUrl='<%# GetReplyImageUrl(Eval("replyimage")) %>'
                                Target="_blank"
                                Text="View"
                                Visible='<%# HasReplyImage(Eval("replyimage")) %>' />
                            <span runat="server"
                                visible='<%# !HasReplyImage(Eval("replyimage")) %>'
                                class='req-status-badge status-pending'>Pending</span>
                        </ItemTemplate>
                        <ItemStyle HorizontalAlign="Center" />
                    </asp:TemplateField>

                    <asp:TemplateField HeaderText="Request Status">
                        <ItemTemplate>
                            <span class='<%# GetRequestStatusCss(Eval("status")) %>'><%# GetRequestStatusText(Eval("status")) %></span>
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

    </div>
    <!-- End Section -->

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

    <!-- Footer Section Begin -->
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

