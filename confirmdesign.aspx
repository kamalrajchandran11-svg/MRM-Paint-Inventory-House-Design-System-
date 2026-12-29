<%@ Page Language="C#" AutoEventWireup="true" CodeFile="confirmdesign.aspx.cs" Inherits="confirmdesign" %>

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
        .confirm-section-wrap {
            background: #f8f8f8;
            padding: 50px 20px 60px 20px;
        }
        .confirm-page-label {
            text-align: center;
            font-family: 'Muli', sans-serif;
            font-size: 11px;
            font-weight: 700;
            color: #aaa;
            text-transform: uppercase;
            letter-spacing: 2px;
            margin-bottom: 10px;
        }
        .confirm-card {
            background: #fff;
            max-width: 760px;
            margin: 0 auto;
            border-radius: 12px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.08), 0 8px 24px rgba(0,0,0,0.06);
            padding: 30px 26px;
            border: 1px solid #ededed;
        }
        .confirm-title {
            text-align: center;
            font-family: 'Muli', sans-serif;
            font-size: 24px;
            color: #cc0000;
            font-weight: 800;
            margin-bottom: 24px;
        }
        .confirm-row {
            display: flex;
            align-items: center;
            gap: 18px;
            padding: 10px 0;
            border-bottom: 1px solid #f1f1f1;
        }
        .confirm-row:last-child {
            border-bottom: none;
        }
        .confirm-label {
            min-width: 180px;
            font-family: 'Muli', sans-serif;
            font-size: 12px;
            text-transform: uppercase;
            letter-spacing: 0.8px;
            color: #666;
            font-weight: 700;
        }
        .confirm-value {
            font-family: 'Muli', sans-serif;
            font-size: 14px;
            color: #333;
            font-weight: 600;
        }
        .confirm-image {
            width: 180px;
            height: 130px;
            object-fit: cover;
            border: 1px solid #e5e5e5;
            border-radius: 8px;
            background: #fff;
            padding: 4px;
        }
        .confirm-actions {
            text-align: center;
            margin-top: 24px;
        }
        .confirm-btn {
            border: none;
            color: #fff;
            font-family: 'Muli', sans-serif;
            font-size: 13px;
            font-weight: 700;
            border-radius: 6px;
            padding: 10px 22px;
            margin: 0 6px;
            cursor: pointer;
            text-transform: uppercase;
            letter-spacing: 0.6px;
        }
        .btn-accept { background: #148f46; }
        .btn-accept:hover { background: #0f7338; }
        .btn-reject { background: #cc3131; }
        .btn-reject:hover { background: #a72727; }
        .confirm-footer {
            background: #1f2933;
            color: #fff;
            text-align: center;
            padding: 14px 10px;
            font-family: 'Muli', sans-serif;
            font-size: 13px;
            font-weight: 600;
        }
        @media (max-width: 600px) {
            .confirm-card { padding: 22px 14px; }
            .confirm-row { flex-direction: column; align-items: flex-start; gap: 6px; }
            .confirm-label { min-width: auto; }
            .confirm-image { width: 100%; max-width: 240px; height: 160px; }
            .confirm-btn { width: 100%; margin: 6px 0; }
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
    <div id="preloder"><div class="loader"></div></div>

    <header class="header-section">
        <div class="header-top"><div class="container"></div></div>
        <div class="container">
            <div class="inner-header">
                <div class="row">
                    <h2 style="font-family:Lucida Sans Typewriter;"><asp:Label ID="Label1" runat="server" align="center" Text="MRM PAINT APP" ForeColor="Red" Font-Bold="true" Font-Size="20"></asp:Label></h2>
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
                        <li><a href="Index.aspx">Logout</a>
                        </li>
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
                            <p>Inspired by You â€” Working Beautifully, Everywhere</p>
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
                            <span>Admin Panel</span>
                            <h1></h1>
                            <p>Inspired by You â€” Working Beautifully, Everywhere</p>
                            <a href="#" class="primary-btn">Shop Now</a>
                        </div>
                    </div>
                    <div class="off-card"><h2>Sale <span>50%</span></h2></div>
                </div>
            </div>
        </div>
    </section>

    <div class="confirm-section-wrap">
        <p class="confirm-page-label">MRM Paint App â€” Admin Panel</p>
        <h2 class="confirm-title">
            <asp:Label ID="Label2" runat="server" Text="Confirm Design Request"></asp:Label>
        </h2>

        <div class="confirm-card">
            <div class="confirm-row">
                <div class="confirm-label">Customer Name</div>
                <asp:Label ID="Label3" runat="server" CssClass="confirm-value"></asp:Label>
            </div>
            <div class="confirm-row">
                <div class="confirm-label">Design Request</div>
                <asp:Label ID="Label4" runat="server" CssClass="confirm-value"></asp:Label>
            </div>
            <div class="confirm-row">
                <div class="confirm-label">Design Image</div>
                <asp:Image ID="Image1" runat="server" CssClass="confirm-image" />
            </div>

            <div class="confirm-actions">
                <asp:Button ID="Button1" runat="server" Text="Accept" CssClass="confirm-btn btn-accept" OnClick="Button1_Click" />
                <asp:Button ID="Button2" runat="server" Text="Reject" CssClass="confirm-btn btn-reject" OnClick="Button2_Click" />
            </div>
        </div>
    </div>

    <footer class="confirm-footer">Â© 2026 MRM Paint App | All Rights Reserved</footer>
</form>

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
