<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Add To Cart.aspx.cs" Inherits="Addtocart" %>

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

        .cart-section-wrap {
            background: #f8f8f8;
            padding: 50px 20px 60px 20px;
        }
        .cart-page-label {
            text-align: center;
            font-family: 'Muli', sans-serif;
            font-size: 11px;
            font-weight: 700;
            color: #aaa;
            text-transform: uppercase;
            letter-spacing: 2px;
            margin-bottom: 10px;
        }
        .cart-card {
            background: #ffffff;
            border: none;
            border-radius: 10px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.08), 0 8px 24px rgba(0,0,0,0.06);
            padding: 40px 48px 36px 48px;
            max-width: 600px;
            margin: 0 auto 40px auto;
        }
        .cart-card-title {
            font-family: 'Muli', sans-serif;
            font-size: 22px;
            font-weight: 700;
            color: #cc0000;
            margin-bottom: 28px;
            text-align: center;
        }
        .cart-divider {
            border: none;
            border-top: 1px solid #efefef;
            margin-bottom: 24px;
        }
        .cart-field {
            margin-bottom: 16px;
            display: flex;
            align-items: center;
            gap: 16px;
        }
        .cart-field label {
            min-width: 130px;
            font-size: 11px;
            font-weight: 700;
            color: #666;
            text-transform: uppercase;
            letter-spacing: 0.7px;
            font-family: 'Muli', sans-serif;
        }
        .cart-card input[type="text"],
        .cart-card select {
            flex: 1;
            border: 1px solid #ddd;
            border-radius: 6px;
            padding: 9px 12px;
            font-size: 14px;
            font-family: 'Muli', sans-serif;
            color: #333;
            outline: none;
            box-sizing: border-box;
            background: #fff;
            transition: border-color 0.2s;
        }
        .cart-card input[type="text"]:focus,
        .cart-card select:focus {
            border-color: #aaa;
        }
        .btn-get-otp {
            background: #f0f0f0;
            color: #444;
            border: 1px solid #ddd;
            padding: 8px 16px;
            border-radius: 6px;
            font-size: 12px;
            font-weight: 700;
            cursor: pointer;
            font-family: 'Muli', sans-serif;
            white-space: nowrap;
            transition: background 0.2s;
        }
        .btn-get-otp:hover {
            background: #e0e0e0;
        }
        .qr-wrap {
            text-align: center;
            margin: 18px auto 6px auto;
            max-width: 320px;
            padding: 16px 14px 12px 14px;
            background: #fafafa;
            border: 1px solid #ececec;
            border-radius: 12px;
            box-shadow: inset 0 1px 0 rgba(255,255,255,0.8);
        }
        .upi-qr-image {
            width: 240px;
            height: 240px;
            max-width: 100%;
            object-fit: contain;
            border-radius: 10px;
            border: 1px solid #e4e4e4;
            background: #fff;
            padding: 6px;
        }
        .btn-cart-purchase {
            width: 100%;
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
            letter-spacing: 0.8px;
            margin-top: 24px;
            transition: background 0.2s ease;
        }
        .btn-cart-purchase:hover {
            background: #444;
        }
        .cart-table-wrapper {
            background: #ffffff;
            border-radius: 10px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.08), 0 8px 24px rgba(0,0,0,0.06);
            max-width: 960px;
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
            color: #fff !important;
            font-size: 12px !important;
            font-weight: 700 !important;
            text-transform: uppercase;
            letter-spacing: 0.8px;
            padding: 13px 16px !important;
            border: none !important;
            white-space: nowrap;
        }
        #GridView1 td {
            font-size: 13px !important;
            font-weight: 500 !important;
            color: #444 !important;
            padding: 11px 16px !important;
            border-bottom: 1px solid #f0f0f0 !important;
            border-left: none !important;
            border-right: none !important;
            vertical-align: middle;
        }
        #GridView1 td img {
            height: 70px;
            width: 90px;
            object-fit: cover;
            border-radius: 5px;
        }
        #GridView1 tr:hover td {
            background: #f5f6f8 !important;
        }
        #GridView1 tr.alt-row td {
            background: #f9fafb !important;
        }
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
        }
        #GridView1 tr.pager-row td span {
            background: #2c3e50;
            color: #fff;
            border-color: #2c3e50;
        }
        @media (max-width: 600px) {
            .cart-card { padding: 26px 16px; }
            .cart-field { flex-direction: column; align-items: flex-start; }
            .cart-field label { min-width: unset; }
            .qr-wrap { max-width: 100%; }
            .upi-qr-image { width: 210px; height: 210px; }
        }
        .cart-simple-footer {
            background: #1f2933;
            color: #ffffff;
            text-align: center;
            padding: 14px 10px;
            font-family: 'Muli', sans-serif;
            font-size: 13px;
            font-weight: 600;
            letter-spacing: 0.3px;
        }

    </style>

    <script language="javascript" type="text/javascript">
        function clearText(field) {
            if (field.defaultValue == field.value) field.value = '';
            else if (field.value == '') field.value = field.defaultValue;
        }

        function syncRequestedColor(picker) {
            var txt = document.getElementById('<%= TxtRequestedColor.ClientID %>');
            var hidden = document.getElementById('<%= HiddenSelectedColor.ClientID %>');
            if (txt && picker) {
                txt.value = picker.value;
            }
            if (hidden && picker) {
                hidden.value = picker.value;
            }
        }

        function isHexColor(value) {
            return /^#[0-9a-fA-F]{6}$/.test(value || '');
        }

        function syncColorBeforePostback() {
            var picker = document.getElementById('ColorPicker1');
            var txt = document.getElementById('<%= TxtRequestedColor.ClientID %>');
            var hidden = document.getElementById('<%= HiddenSelectedColor.ClientID %>');
            if (!picker) {
                return;
            }

            if (hidden) {
                hidden.value = picker.value;
            }

            if (txt && isHexColor(picker.value)) {
                txt.value = picker.value;
            }
        }

        function restoreColorPickerFromSaved() {
            var picker = document.getElementById('ColorPicker1');
            var txt = document.getElementById('<%= TxtRequestedColor.ClientID %>');
            var hidden = document.getElementById('<%= HiddenSelectedColor.ClientID %>');
            if (!picker) {
                return;
            }

            var saved = '';
            if (txt && isHexColor(txt.value)) {
                saved = txt.value;
            } else if (hidden && isHexColor(hidden.value)) {
                saved = hidden.value;
            }

            if (saved.length > 0) {
                picker.value = saved;
                if (txt && isHexColor(saved)) {
                    txt.value = saved;
                }
            }
        }

        document.addEventListener('DOMContentLoaded', function () {
            restoreColorPickerFromSaved();
            var form = document.getElementById('form1');
            if (form) {
                form.addEventListener('submit', syncColorBeforePostback);
            }
        });
    </script>
</head>

<body>
<form id="form1" runat="server">

    <div id="preloder"><div class="loader"></div></div>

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

    <!-- CART SECTION -->
    <div class="cart-section-wrap">
        <p class="cart-page-label">MRM Paint App — Order</p>

        <div class="cart-card">
            <h2 class="cart-card-title">Add To Cart</h2>
            <hr class="cart-divider" />

            <asp:Label ID="LblFlowInfo" runat="server" ForeColor="#1a4fa0" Font-Bold="true"></asp:Label>
            <asp:HiddenField ID="HiddenCustomRequestId" runat="server" />
            <asp:HiddenField ID="HiddenSelectedColor" runat="server" />

            <div class="cart-field">
                <label>Category</label>
                <asp:DropDownList ID="DropDownList1" runat="server">
                    <asp:ListItem>Select</asp:ListItem>
                    <asp:ListItem>Houses</asp:ListItem>
                    <asp:ListItem>Shops</asp:ListItem>
                    <asp:ListItem>Industries</asp:ListItem>
                </asp:DropDownList>
            </div>
            <div class="cart-field">
                <label>Sub Category</label>
                <asp:TextBox ID="TextBox1" runat="server"></asp:TextBox>
                <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server"
                    ControlToValidate="TextBox1" ErrorMessage="*" ForeColor="Red"></asp:RequiredFieldValidator>
            </div>
            <div class="cart-field">
                <label>Design</label>
                <asp:TextBox ID="TextBox2" runat="server"></asp:TextBox>
                <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server"
                    ControlToValidate="TextBox2" ErrorMessage="*" ForeColor="Red"></asp:RequiredFieldValidator>
            </div>
            <div class="cart-field">
                <label>Requested Color</label>
                <asp:TextBox ID="TxtRequestedColor" runat="server" placeholder="#RRGGBB or color name"></asp:TextBox>
                <input id="ColorPicker1" type="color" value="#1a4fa0" style="width:56px;height:38px;border:none;background:transparent;" oninput="syncRequestedColor(this)" onchange="syncRequestedColor(this)" />
            </div>
            <div class="cart-field">
                <label>Quantity</label>
                <asp:TextBox ID="TextBox3" runat="server" AutoPostBack="True"
                    ontextchanged="TextBox3_TextChanged"></asp:TextBox>
                <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server"
                    ControlToValidate="TextBox3" ErrorMessage="*" ForeColor="Red"></asp:RequiredFieldValidator>
            </div>
            <div class="cart-field">
                <label>Price</label>
                <asp:TextBox ID="TextBox11" runat="server" AutoPostBack="True"
                    ontextchanged="TextBox11_TextChanged"></asp:TextBox>
                <asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server"
                    ControlToValidate="TextBox11" ErrorMessage="*" ForeColor="Red"></asp:RequiredFieldValidator>
            </div>
            <div class="cart-field">
                <label>Total Cost</label>
                <asp:TextBox ID="TextBox6" runat="server"></asp:TextBox>
                <asp:RequiredFieldValidator ID="RequiredFieldValidator5" runat="server"
                    ControlToValidate="TextBox6" ErrorMessage="*" ForeColor="Red"></asp:RequiredFieldValidator>
            </div>
            <div class="cart-field">
                <label>Payment Type</label>
                <asp:TextBox ID="TextBox8" runat="server" ReadOnly="True" Text="UPI via QR Code"></asp:TextBox>
            </div>

            <div class="qr-wrap">
                <asp:Image ID="Image2" ImageUrl="./qr_fixed.PNG" runat="server" CssClass="upi-qr-image" />
                <p style="margin-top:10px; font-size:13px; color:#666; font-family:'Muli', sans-serif;">Scan and pay using any UPI app.</p>
            </div>

            <asp:Button ID="Button3" runat="server" Text="Confirm Purchase"
                CssClass="btn-cart-purchase" onclick="Button1_Click" />
        </div>

        <div class="cart-table-wrapper">
            <asp:GridView ID="GridView1" runat="server"
                AutoGenerateColumns="False"
                AllowPaging="True" PageSize="5"
                Width="100%" CellPadding="0" CellSpacing="0"
                GridLines="Horizontal" BorderStyle="None" BorderWidth="0px"
                onpageindexchanging="GridView1_PageIndexChanging"
                onselectedindexchanged="GridView1_SelectedIndexChanged"
                BackColor="White"
                AlternatingRowStyle-CssClass="alt-row"
                PagerStyle-CssClass="pager-row">
                <Columns>
                    <asp:BoundField DataField="id" HeaderText="ID" />
                    <asp:BoundField DataField="Categoryname" HeaderText="Category" />
                    <asp:BoundField DataField="subcategory" HeaderText="Sub Category" />
                    <asp:BoundField DataField="design" HeaderText="Design" />
                    <asp:BoundField DataField="Amount" HeaderText="Amount" />
                    <asp:TemplateField HeaderText="Photo">
                        <ItemTemplate>
                            <asp:Image ID="Image1" runat="server"
                                Height="70" ImageUrl='<%# "./images/" + Eval("photo") %>' />
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
                <HeaderStyle BackColor="#2c3e50" ForeColor="White" Font-Bold="True" />
                <RowStyle BackColor="White" />
                <AlternatingRowStyle BackColor="#f9fafb" />
                <PagerStyle BackColor="#f4f5f7" HorizontalAlign="Center" />
            </asp:GridView>
        </div>
    </div>
    <!-- END CART SECTION -->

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

    <footer class="cart-simple-footer">© 2026 MRM Paint App | All Rights Reserved</footer>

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
