<%@ Page Language="C#" AutoEventWireup="true" CodeFile="adminviewreq1.aspx.cs" Inherits="adminviewreq1" %>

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

        .adminreq1-section-wrap {
            background: #f8f8f8;
            padding: 50px 30px 60px 30px;
        }

        .adminreq1-page-label {
            text-align: center;
            font-family: 'Muli', sans-serif;
            font-size: 12px;
            font-weight: 600;
            color: #aaa;
            text-transform: uppercase;
            letter-spacing: 2px;
            margin-bottom: 10px;
        }

        .adminreq1-section-title {
            text-align: center;
            font-family: 'Muli', sans-serif;
            font-size: 28px;
            font-weight: 800;
            color: #cc0000;
            margin-bottom: 6px;
        }

        .adminreq1-title-divider {
            width: 60px;
            height: 2px;
            background: #ddd;
            border: none;
            border-radius: 2px;
            margin: 0 auto 35px auto;
        }

        /* Clean card - no golden border */
        .adminreq1-card {
            background: #ffffff;
            border: none;
            border-radius: 10px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.08), 0 8px 24px rgba(0,0,0,0.06);
            padding: 44px 48px 38px 48px;
            max-width: 620px;
            margin: 0 auto;
        }

        /* Customer image preview */
        .customer-img-box {
            text-align: center;
            margin-bottom: 24px;
        }

        /* Info row (read-only label pair) */
        .info-row {
            display: flex;
            align-items: center;
            margin-bottom: 14px;
            gap: 14px;
        }

        .info-row .info-label {
            font-family: 'Muli', sans-serif;
            font-size: 11px;
            font-weight: 700;
            color: #666;
            text-transform: uppercase;
            letter-spacing: 0.8px;
            min-width: 150px;
        }

        .info-row .info-value {
            font-family: 'Muli', sans-serif;
            font-size: 14px;
            font-weight: 600;
            color: #333;
        }

        /* Form fields */
        .ar1-field {
            margin-bottom: 18px;
        }

        .ar1-field label {
            display: block;
            font-size: 11px;
            font-weight: 700;
            color: #666;
            margin-bottom: 6px;
            font-family: 'Muli', sans-serif;
            text-transform: uppercase;
            letter-spacing: 0.8px;
        }

        .adminreq1-card input[type="text"] {
            width: 100%;
            border: 1px solid #ddd;
            border-radius: 6px;
            padding: 10px 13px;
            font-size: 14px;
            font-family: 'Muli', sans-serif;
            color: #333;
            transition: border-color 0.2s;
            outline: none;
            box-sizing: border-box;
        }

        .adminreq1-card input[type="text"]:focus {
            border-color: #aaa;
        }

        .ar1-divider {
            border: none;
            border-top: 1px solid #efefef;
            margin: 22px 0;
        }

        /* 2-col grid for color fields */
        .color-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 14px;
            margin-bottom: 18px;
        }

        .request-swatch-grid {
            display: grid;
            grid-template-columns: repeat(4, minmax(95px, 1fr));
            gap: 10px;
            margin-top: 2px;
            margin-bottom: 18px;
        }

        .request-swatch {
            height: 68px;
            border-radius: 8px;
            border: 2px solid #333;
            box-shadow: 0 1px 4px rgba(0,0,0,0.12);
            display: flex;
            align-items: flex-end;
            justify-content: center;
            padding: 5px;
            font-size: 10px;
            font-weight: 700;
            letter-spacing: 0.4px;
            font-family: 'Muli', sans-serif;
            box-sizing: border-box;
            background: #f2f2f2;
            color: #222;
        }

        /* Clean dark button */
        .btn-ar1-update {
            width: 100%;
            background: #222;
            color: #ffffff;
            border: none;
            padding: 11px;
            font-size: 13px;
            font-weight: 700;
            border-radius: 6px;
            cursor: pointer;
            font-family: 'Muli', sans-serif;
            letter-spacing: 0.5px;
            text-transform: uppercase;
            transition: background 0.2s;
        }

        .btn-ar1-update:hover {
            background: #444;
        }

        .submit-overlay {
            display: none;
            position: fixed;
            inset: 0;
            background: rgba(0, 0, 0, 0.45);
            z-index: 9999;
            align-items: center;
            justify-content: center;
        }

        .submit-overlay .submit-box {
            background: #ffffff;
            border-radius: 10px;
            padding: 20px 24px;
            min-width: 240px;
            text-align: center;
            font-family: 'Muli', sans-serif;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.25);
            color: #222;
            font-weight: 700;
            letter-spacing: 0.4px;
        }

        .submit-overlay .submit-note {
            margin-top: 6px;
            color: #666;
            font-size: 12px;
            font-weight: 600;
        }

        @media (max-width: 640px) {
            .adminreq1-card { padding: 24px 16px; }
            .color-grid { grid-template-columns: 1fr; }
            .request-swatch-grid { grid-template-columns: 1fr 1fr; }
            .info-row { flex-direction: column; align-items: flex-start; gap: 4px; }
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

        function beforeUpdateRequest(btn) {
            var fileInput = document.getElementById('<%= FileUpload1.ClientID %>');
            var priceInput = document.getElementById('<%= TextBox1.ClientID %>');

            if (!fileInput || !fileInput.value) {
                alert('Please choose an image before updating.');
                return false;
            }

            var validPrice = priceInput && priceInput.value && !isNaN(parseFloat(priceInput.value));
            if (!validPrice) {
                alert('Please enter valid painting rate.');
                return false;
            }

            if (fileInput.files && fileInput.files.length > 0) {
                var size = fileInput.files[0].size;
                var maxBytes = 10 * 1024 * 1024;
                if (size > maxBytes) {
                    alert('Image is too large. Please upload up to 10 MB.');
                    return false;
                }
            }

            var overlay = document.getElementById('submitOverlay');
            var message = document.getElementById('submitOverlayMessage');
            var note = document.getElementById('submitOverlayNote');
            if (overlay) {
                overlay.style.display = 'flex';
            }

            if (message) {
                message.innerHTML = 'Please wait... Upload in progress.';
            }

            if (note) {
                note.innerHTML = 'Do not close this page.';
            }

            window.setTimeout(function () {
                var noteLater = document.getElementById('submitOverlayNote');
                if (noteLater) {
                    noteLater.innerHTML = 'Still uploading... Large images or slow internet can take longer.';
                }
            }, 12000);

            btn.disabled = true;
            btn.value = 'Please wait...';
            return true;
        }
    </script>
</head>

<body>
<form id="form1" runat="server" enctype="multipart/form-data">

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

    <!-- Hero Section -->
    <section class="hero-section">
        <div class="hero-items owl-carousel">
            <div class="single-hero-items set-bg" data-setbg="img/hero-1.jpg">
                <div class="container"><div class="row"><div class="col-lg-5">
                    <h1></h1><p>Inspired by You â€” Working Beautifully, Everywhere</p>
                    <a href="#" class="primary-btn">Shop Now</a>
                </div></div><div class="off-card"><h2>Sale <span>50%</span></h2></div></div>
            </div>
            <div class="single-hero-items set-bg" data-setbg="img/hero-2.jpg">
                <div class="container"><div class="row"><div class="col-lg-5">
                    <span>Bag, Womens</span><h1></h1>
                    <p>Inspired by You â€” Working Beautifully, Everywhere</p>
                    <a href="#" class="primary-btn">Shop Now</a>
                </div></div><div class="off-card"><h2>Sale <span>50%</span></h2></div></div>
            </div>
        </div>
    </section>

    <!-- ===== ADMIN VIEW REQUEST DETAIL SECTION ===== -->
    <div class="adminreq1-section-wrap">

        <p class="adminreq1-page-label">MRM Paint App &mdash; Admin Panel</p>
        <h2 class="adminreq1-section-title">User Design Request</h2>
        <hr class="adminreq1-title-divider" />

        <div class="adminreq1-card">

            <!-- Customer Image -->
            <div class="customer-img-box">
                <asp:Image ID="Image1" runat="server" Width="200px"
                    style="border-radius:8px; border:1px solid #ddd;" />
            </div>

            <!-- Read-only info -->
            <div class="info-row">
                <span class="info-label">Color Counting</span>
                <asp:Label ID="Label3" runat="server" CssClass="info-value"></asp:Label>
            </div>
            <div class="info-row">
                <span class="info-label">Date of Request</span>
                <asp:Label ID="Label4" runat="server" CssClass="info-value"></asp:Label>
            </div>

            <hr class="ar1-divider" />

            <!-- Color fields in 2-col grid -->
            <div class="color-grid">
                <div class="ar1-field">
                    <label>First Color</label>
                    <asp:TextBox ID="TextBox2" runat="server" placeholder="First color"></asp:TextBox>
                </div>
                <div class="ar1-field">
                    <label>Second Color</label>
                    <asp:TextBox ID="TextBox3" runat="server" placeholder="Second color"></asp:TextBox>
                </div>
                <div class="ar1-field">
                    <label>Third Color</label>
                    <asp:TextBox ID="TextBox4" runat="server" placeholder="Third color"></asp:TextBox>
                </div>
                <div class="ar1-field">
                    <label>Fourth Color</label>
                    <asp:TextBox ID="TextBox5" runat="server" placeholder="Fourth color"></asp:TextBox>
                </div>
            </div>

            <div class="request-swatch-grid">
                <asp:Panel ID="PanelReqColor1" runat="server" CssClass="request-swatch">
                    <asp:Label ID="LabelReqColor1" runat="server" Text="COLOR 1"></asp:Label>
                </asp:Panel>
                <asp:Panel ID="PanelReqColor2" runat="server" CssClass="request-swatch">
                    <asp:Label ID="LabelReqColor2" runat="server" Text="COLOR 2"></asp:Label>
                </asp:Panel>
                <asp:Panel ID="PanelReqColor3" runat="server" CssClass="request-swatch">
                    <asp:Label ID="LabelReqColor3" runat="server" Text="COLOR 3"></asp:Label>
                </asp:Panel>
                <asp:Panel ID="PanelReqColor4" runat="server" CssClass="request-swatch">
                    <asp:Label ID="LabelReqColor4" runat="server" Text="COLOR 4"></asp:Label>
                </asp:Panel>
            </div>

            <!-- Upload + Price -->
            <div class="ar1-field">
                <label>Upload New Design</label>
                <asp:FileUpload ID="FileUpload1" runat="server" />
            </div>

            <div class="ar1-field">
                <label>Price Amount (Rs.)</label>
                <asp:TextBox ID="TextBox1" runat="server" placeholder="Enter price amount"></asp:TextBox>
            </div>

            <hr class="ar1-divider" />

            <asp:Button ID="Button1" runat="server" Text="Update &amp; Send Reply"
                CssClass="btn-ar1-update"
                OnClientClick="return beforeUpdateRequest(this);"
                OnClick="Button1_Click1" />

        </div>

    </div>

    <div id="submitOverlay" class="submit-overlay">
        <div class="submit-box">
            <div id="submitOverlayMessage">Please wait... Upload in progress.</div>
            <div id="submitOverlayNote" class="submit-note">Do not close this page.</div>
        </div>
    </div>

</form>

    <!-- Man Banner -->
    <section class="man-banner spad">
        <div class="container-fluid"><div class="row">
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
        </div></div>
    </section>

    <!-- Footer -->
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

