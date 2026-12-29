<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Viewdesign.aspx.cs" Inherits="Viewdesign" %>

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
    /* Section wrap */
.viewdesign-section-wrap,
.report-section-wrap {
    background: #f8f8f8;
    padding: 50px 30px 60px 30px;
}

/* Top labels */
.viewdesign-page-label,
.report-page-label {
    text-align: center;
    font-family: 'Muli', sans-serif;
    font-size: 11px;
    font-weight: 700;
    color: #aaa;
    text-transform: uppercase;
    letter-spacing: 2px;
    margin-bottom: 8px;
}
.viewdesign-section-title,
.report-section-title {
    text-align: center;
    font-family: 'Muli', sans-serif;
    font-size: 26px;
    font-weight: 700;
    color: #cc0000;
    margin-bottom: 8px;
}
.viewdesign-title-divider,
.report-title-divider {
    border: none;
    border-top: 1px solid #e8e8e8;
    max-width: 60px;
    margin: 0 auto 35px auto;
}

/* Edit form card / filter card */
.editdesign-card,
.report-filter-card {
    background: #ffffff;
    border: none;
    border-radius: 10px;
    box-shadow: 0 2px 8px rgba(0,0,0,0.08), 0 8px 24px rgba(0,0,0,0.06);
    padding: 36px 44px 30px 44px;
    max-width: 560px;
    margin: 0 auto 40px auto;
}
.editdesign-card-title,
.report-filter-card-title {
    font-family: 'Muli', sans-serif;
    font-size: 13px;
    font-weight: 700;
    color: #555;
    text-transform: uppercase;
    letter-spacing: 1px;
    margin-bottom: 22px;
    text-align: center;
}
.ed-field,
.report-filter-field {
    margin-bottom: 16px;
}
.ed-field label,
.report-filter-field label {
    display: block;
    font-size: 11px;
    font-weight: 700;
    color: #666;
    margin-bottom: 6px;
    font-family: 'Muli', sans-serif;
    text-transform: uppercase;
    letter-spacing: 0.8px;
}
.editdesign-card input[type="text"],
.editdesign-card select,
.report-filter-card input[type="text"] {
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
}
.editdesign-card input:focus,
.editdesign-card select:focus,
.report-filter-card input:focus {
    border-color: #aaa;
}
.editdesign-card span[id*="RequiredField"] {
    color: #cc0000;
    font-size: 12px;
    font-weight: 700;
    margin-left: 5px;
}
.ed-form-divider {
    border: none;
    border-top: 1px solid #efefef;
    margin: 20px 0 18px 0;
}
.btn-ed-update {
    width: 100%;
    background: #222;
    color: #ffffff;
    border: none;
    padding: 11px;
    font-size: 14px;
    font-weight: 700;
    border-radius: 6px;
    cursor: pointer;
    font-family: 'Muli', sans-serif;
    text-transform: uppercase;
    transition: background 0.2s ease;
}
.btn-ed-update:hover {
    background: #444;
}

/* Report filter row */
.report-filter-row {
    display: flex;
    gap: 18px;
    align-items: flex-end;
    flex-wrap: wrap;
}
.report-filter-field {
    flex: 1;
    min-width: 130px;
}
.btn-report-view {
    background: #222;
    color: #ffffff;
    border: none;
    padding: 10px 26px;
    font-size: 13px;
    font-weight: 700;
    border-radius: 6px;
    cursor: pointer;
    font-family: 'Muli', sans-serif;
    text-transform: uppercase;
    white-space: nowrap;
    transition: background 0.2s ease;
}
.btn-report-view:hover {
    background: #444;
}

/* Table wrapper */
.designs-table-wrapper,
.report-table-wrapper {
    background: #ffffff;
    border-radius: 10px;
    box-shadow: 0 2px 8px rgba(0,0,0,0.08), 0 8px 24px rgba(0,0,0,0.06);
    max-width: 1100px;
    margin: 0 auto;
    overflow-x: auto;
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
#GridView1 tr.alt-row td {
    background: #f9fafb !important;
}
#GridView1 tr:not(:first-child):hover td {
    background: #f2f4f6 !important;
}
#GridView1 td img {
    height: 70px;
    width: 100px;
    object-fit: cover;
    border-radius: 5px;
    border: 1px solid #eee;
}
/* Action badges */
.action-view {
    display: inline-block;
    background: #2c3e50;
    color: #ffffff !important;
    font-size: 11px !important;
    font-weight: 700 !important;
    padding: 5px 14px;
    border-radius: 20px;
    text-decoration: none;
    font-family: 'Muli', sans-serif !important;
    transition: background 0.2s ease;
}
.action-view:hover {
    background: #1a2a38;
    color: #fff !important;
    text-decoration: none;
}
.action-delete {
    display: inline-block;
    background: #dc3545;
    color: #ffffff !important;
    font-size: 11px !important;
    font-weight: 700 !important;
    padding: 5px 14px;
    border-radius: 20px;
    text-decoration: none;
    font-family: 'Muli', sans-serif !important;
    transition: background 0.2s ease;
}
.action-delete:hover {
    background: #a71d2a;
    color: #fff !important;
    text-decoration: none;
}
/* Pager */
#GridView1 tr.pager-row td {
    background: #f7f8f9 !important;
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
    border: 1px solid #dde1e7;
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
}
#GridView1 tfoot td {
    background: #f7f8f9 !important;
    border: none !important;
}
@media (max-width: 768px) {
    .editdesign-card, .report-filter-card { padding: 22px 14px; }
    .report-filter-row { flex-direction: column; }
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
            location.href = 'Viewdesign.aspx?id=' + id;
        }
        function dele(id1) {
            if (confirm('Are you sure you want to delete this design?')) {
                location.href = 'Viewdesign.aspx?id1=' + id1;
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
                        <li><a href="Viewuser.aspx">View User</a></li>
                        <li class="active"><a href="Viewdesign.aspx">Update Products</a></li>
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

    <!-- ===== VIEW DESIGN SECTION ===== -->
    <div class="viewdesign-section-wrap">

        <p class="viewdesign-page-label">MRM Paint App &mdash; Admin Panel</p>
        <h2 class="viewdesign-section-title">Update Products</h2>
        <hr class="viewdesign-title-divider" />

        <!-- Edit / Update Form Card -->
        <div class="editdesign-card">
            <p class="editdesign-card-title">Update Design</p>

            <div class="ed-field">
                <label for="DropDownList1">Category Name</label>
                <asp:DropDownList ID="DropDownList1" runat="server" Width="100%">
                    <asp:ListItem>Select</asp:ListItem>
                    <asp:ListItem>Houses</asp:ListItem>
                    <asp:ListItem>Shops</asp:ListItem>
                    <asp:ListItem>Industries</asp:ListItem>
                </asp:DropDownList>
            </div>

            <div class="ed-field">
                <label for="DropDownList2">Sub Category</label>
                <asp:DropDownList ID="DropDownList2" runat="server" Width="100%">
                    <asp:ListItem>Select</asp:ListItem>
                    <asp:ListItem>Interior Wall</asp:ListItem>
                    <asp:ListItem>Exterior Wall</asp:ListItem>
                    <asp:ListItem>Wood Metal</asp:ListItem>
                </asp:DropDownList>
            </div>

            <div class="ed-field">
                <label for="TextBox1">Paint Name</label>
                <asp:TextBox ID="TextBox1" runat="server" placeholder="Enter paint name"></asp:TextBox>
                <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server"
                    ControlToValidate="TextBox1" ErrorMessage="Required" ForeColor="Red"
                    Font-Size="12px" Display="Dynamic"></asp:RequiredFieldValidator>
            </div>

            <div class="ed-field">
                <label>Photo</label>
                <asp:FileUpload ID="FileUpload1" runat="server" />
            </div>

            <div class="ed-field">
                <label for="TextBox3">Amount (Rs.)</label>
                <asp:TextBox ID="TextBox3" runat="server" placeholder="Enter amount"></asp:TextBox>
                <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server"
                    ControlToValidate="TextBox3" ErrorMessage="Required" ForeColor="Red"
                    Font-Size="12px" Display="Dynamic"></asp:RequiredFieldValidator>
            </div>

            <hr class="ed-form-divider" />

            <asp:Button ID="Button1" runat="server" Text="Update Design"
                CssClass="btn-ed-update"
                onclick="Button1_Click" />
        </div>
        <!-- End Edit Card -->

        <!-- Designs Table -->
        <div class="designs-table-wrapper">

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

                    <asp:BoundField DataField="id" HeaderText="ID" />

                    <asp:BoundField DataField="Categoryname" HeaderText="Category" />

                    <asp:BoundField DataField="subcategory" HeaderText="Sub Category" />

                    <asp:BoundField DataField="design" HeaderText="Paint Name" />

                    <asp:BoundField DataField="Amount" HeaderText="Amount" />

                    <asp:TemplateField HeaderText="Photo">
                        <ItemTemplate>
                            <asp:Image ID="Image1" runat="server"
                                ImageUrl='<%# "./images/" + Eval("Photo") %>' />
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

                    <asp:TemplateField HeaderText="Delete">
                        <ItemTemplate>
                            <a href="javascript:dele('<%# DataBinder.Eval(Container.DataItem,"id") %>')"
                                class="action-delete">Delete</a>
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
        <!-- End Designs Table -->

    </div>
    <!-- End View Design Section -->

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

