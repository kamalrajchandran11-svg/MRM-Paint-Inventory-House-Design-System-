<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Newrequest.aspx.cs" Inherits="Newrequest" %>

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

        .request-section-wrap {
            padding: 50px 20px 60px 20px;
            background: #f8f8f8;
        }
        .request-page-label {
            text-align: center;
            font-family: 'Muli', sans-serif;
            font-size: 11px;
            font-weight: 700;
            color: #aaa;
            text-transform: uppercase;
            letter-spacing: 2px;
            margin-bottom: 10px;
        }
        .request-section-title {
            text-align: center;
            color: #cc0000;
            font-size: 26px;
            font-weight: 700;
            font-family: 'Muli', sans-serif;
            margin-bottom: 30px;
        }
        .request-form-box {
            background: #ffffff;
            border: none;
            border-radius: 10px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.08), 0 8px 24px rgba(0,0,0,0.06);
            padding: 40px 48px;
            max-width: 620px;
            margin: 0 auto;
        }
        .form-section-label {
            font-size: 11px;
            font-weight: 700;
            color: #888;
            text-transform: uppercase;
            letter-spacing: 1.2px;
            margin-bottom: 16px;
            font-family: 'Muli', sans-serif;
        }
        .form-row-item {
            display: flex;
            align-items: center;
            margin-bottom: 18px;
            gap: 16px;
        }
        .form-row-item label {
            min-width: 150px;
            font-size: 11px;
            font-weight: 700;
            color: #666;
            font-family: 'Muli', sans-serif;
            text-transform: uppercase;
            letter-spacing: 0.7px;
        }
        .request-form-box input[type="text"],
        .request-form-box select,
        .request-form-box textarea {
            flex: 1;
            width: 100%;
            border: 1px solid #ddd;
            border-radius: 6px;
            padding: 9px 12px;
            font-size: 14px;
            font-family: 'Muli', sans-serif;
            color: #333;
            outline: none;
            box-sizing: border-box;
            transition: border-color 0.2s;
        }
        .request-form-box input[type="text"]:focus,
        .request-form-box select:focus {
            border-color: #aaa;
        }
        .upload-row {
            display: flex;
            align-items: center;
            gap: 10px;
            flex-wrap: wrap;
        }
        .upload-preview {
            margin-top: 4px;
            border: 1px dashed #ccc;
            border-radius: 8px;
            padding: 6px;
            display: inline-block;
        }
        .form-divider {
            border: none;
            border-top: 1px solid #efefef;
            margin: 24px 0;
        }
        .form-btn-row {
            text-align: center;
            margin-top: 28px;
            display: flex;
            justify-content: center;
            gap: 12px;
        }
        .btn-send-request {
            background: #222;
            color: #ffffff;
            border: none;
            padding: 10px 30px;
            font-size: 13px;
            font-weight: 700;
            border-radius: 6px;
            cursor: pointer;
            font-family: 'Muli', sans-serif;
            transition: background 0.2s ease;
            text-transform: uppercase;
        }
        .btn-send-request:hover {
            background: #444;
        }
        .btn-draw-design {
            background: transparent;
            color: #222;
            border: 1px solid #ccc;
            padding: 10px 30px;
            font-size: 13px;
            font-weight: 700;
            border-radius: 6px;
            cursor: pointer;
            font-family: 'Muli', sans-serif;
            transition: background 0.2s ease;
            text-transform: uppercase;
        }
        .btn-draw-design:hover {
            background: #f0f0f0;
        }
        .btn-view-img {
            background: #f0f0f0;
            color: #444;
            border: 1px solid #ddd;
            padding: 7px 16px;
            border-radius: 5px;
            font-size: 12px;
            font-weight: 600;
            cursor: pointer;
            font-family: 'Muli', sans-serif;
            transition: background 0.2s ease;
        }
        .btn-view-img:hover {
            background: #e0e0e0;
        }
        .btn-ai-recommend {
            background: #0b5d3b;
            color: #ffffff;
            border: none;
            padding: 10px 20px;
            font-size: 12px;
            font-weight: 700;
            border-radius: 6px;
            cursor: pointer;
            font-family: 'Muli', sans-serif;
            text-transform: uppercase;
            letter-spacing: 0.4px;
        }
        .btn-ai-recommend:hover {
            background: #0f7d50;
        }
        .btn-ai-next {
            background: #ffffff;
            color: #0b5d3b;
            border: 1px solid #93bfa5;
            padding: 10px 20px;
            font-size: 12px;
            font-weight: 700;
            border-radius: 6px;
            cursor: pointer;
            font-family: 'Muli', sans-serif;
            text-transform: uppercase;
            letter-spacing: 0.4px;
        }
        .btn-ai-next:hover {
            background: #edf7f0;
        }
        .ai-result-box {
            border: 1px solid #d5e7d6;
            border-radius: 10px;
            background: #f5fbf6;
            padding: 14px;
            margin-top: 14px;
        }
        .ai-result-row {
            display: flex;
            gap: 10px;
            margin-bottom: 8px;
            align-items: baseline;
        }
        .ai-result-row .ai-label {
            min-width: 90px;
            font-size: 11px;
            color: #416245;
            font-weight: 700;
            text-transform: uppercase;
            letter-spacing: 0.7px;
        }
        .ai-result-row .ai-value {
            font-size: 14px;
            color: #1e3423;
            font-weight: 600;
        }
        .ai-status {
            display: block;
            margin-top: 10px;
            font-size: 12px;
            color: #4d4d4d;
            font-family: 'Muli', sans-serif;
        }
        .ai-debug {
            display: block;
            margin-top: 6px;
            font-size: 12px;
            color: #b30000;
            font-family: 'Muli', sans-serif;
            word-break: break-word;
        }
        .ai-swatch-row {
            display: grid;
            grid-template-columns: repeat(4, minmax(70px, 1fr));
            gap: 10px;
            margin: 12px 0 10px 0;
        }
        .ai-swatch {
            height: 64px;
            border-radius: 8px;
            border: 1px solid #cfd8cf;
            display: flex;
            align-items: flex-end;
            justify-content: center;
            padding: 6px;
            font-size: 10px;
            font-weight: 700;
            font-family: 'Muli', sans-serif;
            letter-spacing: 0.4px;
            box-sizing: border-box;
            background: #f2f2f2;
        }
        .radio-group label {
            font-weight: 600;
            color: #333;
            margin-right: 12px;
            font-size: 14px;
        }

        .color-config-box {
            border: 1px solid #d8e3ee;
            border-radius: 10px;
            background: #f7fbff;
            padding: 16px 14px 8px 14px;
            margin-bottom: 6px;
        }

        .color-config-box .form-row-item {
            align-items: center;
            margin-bottom: 14px;
        }

        .color-count-wrap {
            flex: 1;
            min-width: 0;
        }

        .color-count-wrap .radio-group {
            display: flex;
            flex-wrap: wrap;
            gap: 10px;
            width: 100%;
        }

        .color-count-wrap .radio-group input[type="radio"] {
            margin-right: 6px;
            vertical-align: middle;
        }

        .request-form-box .color-config-box input[type="text"] {
            max-width: 260px;
        }

        .request-form-box .color-config-box .form-row-item label {
            min-width: 130px;
        }

        @media (max-width: 640px) {
            .request-form-box { padding: 25px 16px; }
            .form-row-item { flex-direction: column; align-items: flex-start; }
            .form-row-item label { min-width: unset; }

            .request-form-box .color-config-box input[type="text"] {
                max-width: 100%;
                width: 100%;
            }

            .ai-result-row {
                flex-direction: column;
                gap: 4px;
            }

            .ai-swatch-row {
                grid-template-columns: 1fr 1fr;
            }

            .color-config-box {
                padding: 14px 10px 6px 10px;
                width: 100%;
            }
        }

    </style>

    <script language="javascript" type="text/javascript">
        function accept(id) {
            location.href = 'Userpurchase1.aspx?id=' + id;
        }
    </script>
    <script src="jscolor.js"></script>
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

    <!-- NEW REQUEST SECTION -->
    <div class="request-section-wrap">
        <p class="request-page-label">MRM Paint App — Design Request</p>
        <h2 class="request-section-title">Send Your Design Request</h2>

        <div class="request-form-box">

            <p class="form-section-label">Upload Reference Image</p>

            <div class="form-row-item">
                <label>Your Image</label>
                <div class="upload-row">
                    <asp:FileUpload ID="FileUpload1" runat="server" />
                    <asp:Button ID="View" runat="server" Text="View"
                        CssClass="btn-view-img" onclick="View_Click" />
                </div>
            </div>
            <div class="form-row-item">
                <label>Preview</label>
                <div class="upload-preview">
                    <asp:Image ID="Image1" runat="server" Width="120px" />
                </div>
            </div>

            <div class="form-row-item">
                <label>AI Suggestion</label>
                <div class="upload-row">
                    <asp:Button ID="ButtonAIRecommend" runat="server" Text="Get Smart Color Recommendation"
                        CssClass="btn-ai-recommend" OnClick="ButtonAIRecommend_Click" />
                    <asp:Button ID="ButtonAINext" runat="server" Text="Change Recommendation"
                        CssClass="btn-ai-next" OnClick="ButtonAINext_Click" />
                </div>
            </div>

            <div class="ai-result-box">
                <div class="ai-swatch-row">
                    <asp:Panel ID="PanelAISwatch1" runat="server" CssClass="ai-swatch">
                        <asp:Label ID="LabelAISwatch1" runat="server" Text="PRIMARY"></asp:Label>
                    </asp:Panel>
                    <asp:Panel ID="PanelAISwatch2" runat="server" CssClass="ai-swatch">
                        <asp:Label ID="LabelAISwatch2" runat="server" Text="SECONDARY"></asp:Label>
                    </asp:Panel>
                    <asp:Panel ID="PanelAISwatch3" runat="server" CssClass="ai-swatch">
                        <asp:Label ID="LabelAISwatch3" runat="server" Text="ACCENT"></asp:Label>
                    </asp:Panel>
                    <asp:Panel ID="PanelAISwatch4" runat="server" CssClass="ai-swatch">
                        <asp:Label ID="LabelAISwatch4" runat="server" Text="FOURTH"></asp:Label>
                    </asp:Panel>
                </div>

                <div class="ai-result-row">
                    <span class="ai-label">Primary</span>
                    <asp:Label ID="LabelAIPrimary" runat="server" CssClass="ai-value" Text="-" />
                </div>
                <div class="ai-result-row">
                    <span class="ai-label">Secondary</span>
                    <asp:Label ID="LabelAISecondary" runat="server" CssClass="ai-value" Text="-" />
                </div>
                <div class="ai-result-row">
                    <span class="ai-label">Accent</span>
                    <asp:Label ID="LabelAIAccent" runat="server" CssClass="ai-value" Text="-" />
                </div>
                <div class="ai-result-row">
                    <span class="ai-label">Fourth</span>
                    <asp:Label ID="LabelAIFourth" runat="server" CssClass="ai-value" Text="-" />
                </div>
                <div class="ai-result-row" style="margin-bottom:0;">
                    <span class="ai-label">Reason</span>
                    <asp:Label ID="LabelAIReason" runat="server" CssClass="ai-value" Text="-" />
                </div>
                <asp:Label ID="LabelAIStatus" runat="server" CssClass="ai-status"></asp:Label>
                <asp:Label ID="lblDebug" runat="server" CssClass="ai-debug" Visible="false"></asp:Label>
            </div>

            <hr class="form-divider" />
            <p class="form-section-label">Color Configuration</p>

            <div class="color-config-box">

            <div class="form-row-item">
                <label>Color Count</label>
                <div class="color-count-wrap">
                <asp:RadioButtonList ID="RadioButtonList1" runat="server"
                    RepeatDirection="Horizontal" AutoPostBack="True"
                    onselectedindexchanged="RadioButtonList1_SelectedIndexChanged"
                    CssClass="radio-group">
                    <asp:ListItem Text="1">1</asp:ListItem>
                    <asp:ListItem Text="2">2</asp:ListItem>
                    <asp:ListItem Text="3">3</asp:ListItem>
                    <asp:ListItem Text="4">4</asp:ListItem>
                </asp:RadioButtonList>
                </div>
            </div>
            <div class="form-row-item">
                <label>First Color</label>
                <asp:TextBox ID="TextBox1" placeholder="Pick first color" data-jscolor="{}" runat="server" />
            </div>
            <div class="form-row-item">
                <label>Second Color</label>
                <asp:TextBox ID="TextBox2" placeholder="Pick second color" data-jscolor="{}" runat="server" />
            </div>
            <div class="form-row-item">
                <label>Third Color</label>
                <asp:TextBox ID="TextBox3" placeholder="Pick third color" data-jscolor="{}" runat="server" />
            </div>
            <div class="form-row-item">
                <label>Fourth Color</label>
                <asp:TextBox ID="TextBox4" placeholder="Pick fourth color" data-jscolor="{}" runat="server" />
            </div>

            </div>

            <hr class="form-divider" />

            <div class="form-btn-row">
                <asp:Button ID="Button1" runat="server" Text="Send Request"
                    CssClass="btn-send-request" onclick="Button1_Click1" />
                <asp:Button ID="Button2" runat="server" Text="Draw Design"
                    CssClass="btn-draw-design" onclick="Button2_Click1" />
            </div>

        </div>
    </div>
    <!-- END NEW REQUEST SECTION -->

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
