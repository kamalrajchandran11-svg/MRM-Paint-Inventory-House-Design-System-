<%@ Page Language="C#" AutoEventWireup="true" CodeFile="report.aspx.cs" Inherits="report" %>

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
    background: linear-gradient(135deg, #edf3fa 0%, #e6eff8 100%);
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
    color: #2f4f6f;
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
    background: linear-gradient(135deg, #f8fbff 0%, #edf4fb 100%);
    border: 1px solid #cfdae7;
    border-radius: 10px;
    box-shadow: 0 10px 24px rgba(31,50,69,0.1);
    padding: 36px 44px 30px 44px;
    max-width: 560px;
    margin: 0 auto 40px auto;
    border-left: 5px solid #3d6287;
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

.report-mode-select {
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

/* Analysis Dashboard Styles */
.analysis-dashboard-wrap {
    background: linear-gradient(135deg, #f8fbff 0%, #edf4fb 100%);
    border-radius: 10px;
    box-shadow: 0 10px 24px rgba(31,50,69,0.1);
    padding: 40px;
    max-width: 1100px;
    margin: 0 auto 40px auto;
    border-top: 5px solid #3d6287;
}

.stats-cards-container {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
    gap: 16px;
    margin-bottom: 20px;
}

.stat-card {
    background: linear-gradient(135deg, #ffffff 0%, #f9f9f9 100%);
    border-radius: 8px;
    padding: 25px;
    box-shadow: 0 2px 6px rgba(0,0,0,0.06);
    display: flex;
    align-items: center;
    gap: 20px;
    min-width: 0;
    border-left: 4px solid #ddd;
    transition: all 0.3s ease;
}

.stat-card:hover {
    transform: translateY(-2px);
    box-shadow: 0 4px 12px rgba(0,0,0,0.1);
}

.stat-card-primary {
    border-left-color: #3d6287;
}

.stat-card-success {
    border-left-color: #28a745;
}

.stat-card-warning {
    border-left-color: #ffc107;
}

.stat-card-info {
    border-left-color: #17a2b8;
}

.stat-card-danger {
    border-left-color: #dc3545;
}

.stat-icon {
    font-size: 32px;
    width: 50px;
    height: 50px;
    display: flex;
    align-items: center;
    justify-content: center;
    border-radius: 50%;
    background: rgba(61, 98, 135, 0.12);
    color: #3d6287;
}

.stat-card-success .stat-icon {
    background: rgba(40, 167, 69, 0.1);
    color: #28a745;
}

.stat-card-warning .stat-icon {
    background: rgba(255, 193, 7, 0.1);
    color: #ffc107;
}

.stat-card-info .stat-icon {
    background: rgba(23, 162, 184, 0.12);
    color: #17a2b8;
}

.stat-card-danger .stat-icon {
    background: rgba(220, 53, 69, 0.12);
    color: #dc3545;
}

.stat-content h4 {
    font-family: 'Muli', sans-serif;
    font-size: 13px;
    font-weight: 700;
    color: #666;
    text-transform: uppercase;
    letter-spacing: 0.5px;
    margin: 0 0 8px 0;
}

.stat-number {
    font-size: 28px;
    font-weight: 700;
    color: #333;
    margin: 0;
}

.chart-container {
    background: linear-gradient(135deg, #ffffff 0%, #f9f9f9 100%);
    border-radius: 8px;
    padding: 25px;
    box-shadow: 0 2px 6px rgba(0,0,0,0.06);
    min-height: 330px;
    display: flex;
    flex-direction: column;
    justify-content: flex-start;
    align-items: center;
}

.chart-head {
    width: 100%;
    display: flex;
    align-items: center;
    justify-content: space-between;
    margin-bottom: 14px;
}

.chart-title {
    text-align: left;
    margin: 0;
    color: #333;
    font-family: 'Muli', sans-serif;
    font-weight: 700;
    font-size: 18px;
}

.chart-toggle-btn {
    border: 1px solid #cedae8;
    background: #f2f7fc;
    color: #2f4f6f;
    font-size: 11px;
    font-weight: 700;
    border-radius: 18px;
    padding: 6px 12px;
    text-transform: uppercase;
    letter-spacing: 0.4px;
    font-family: 'Muli', sans-serif;
    cursor: pointer;
}

.chart-toggle-btn:hover {
    background: #e5f0fa;
}

.smart-subtitle {
    font-family: 'Muli', sans-serif;
    font-size: 13px;
    font-weight: 700;
    color: #4f6378;
    margin: 0 0 14px 0;
    text-transform: uppercase;
    letter-spacing: 0.7px;
}

.dashboard-grid {
    display: grid;
    grid-template-columns: 1fr;
    gap: 20px;
}

.info-list-card {
    background: linear-gradient(135deg, #ffffff 0%, #f9f9f9 100%);
    border-radius: 8px;
    padding: 22px 24px;
    box-shadow: 0 2px 6px rgba(0,0,0,0.06);
    min-height: 240px;
}

.info-list {
    list-style: none;
    margin: 0;
    padding: 0;
}

.info-list li {
    padding: 10px 0;
    border-bottom: 1px solid #edf1f5;
    color: #374c61;
    font-size: 14px;
    font-family: 'Muli', sans-serif;
    font-weight: 600;
}

.info-list li:last-child {
    border-bottom: none;
}

.alert-high {
    color: #c02929;
}

.alert-medium {
    color: #b17b00;
}

.ai-summary-box {
    margin-top: 20px;
    background: #f8fcff;
    border: 1px solid #d6e4f1;
    border-left: 4px solid #3d6287;
    border-radius: 8px;
    padding: 18px 20px;
}

.ai-summary-title {
    margin: 0 0 8px 0;
    color: #294866;
    font-size: 13px;
    font-family: 'Muli', sans-serif;
    font-weight: 700;
    text-transform: uppercase;
    letter-spacing: 0.7px;
}

.ai-summary-text {
    margin: 0;
    color: #3f5266;
    font-family: 'Muli', sans-serif;
    font-size: 14px;
    line-height: 1.7;
    font-weight: 600;
}

@media (max-width: 768px) {
    .analysis-dashboard-wrap { padding: 20px; }
    .stats-cards-container { grid-template-columns: 1fr; gap: 12px; }
    .stat-card { min-width: 100%; }
    .chart-container { padding: 20px; min-height: 250px; }
    .report-filter-row { gap: 12px; }
    .btn-report-view { width: 100%; }
    .chart-head { flex-direction: column; align-items: flex-start; gap: 8px; }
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
                        <li><a href="Adminviewnewrequest.aspx">Admin View New Request</a></li>
                        <li><a href="Adminemployee.aspx">Employee Details</a></li>
                        <li class="active"><a href="report.aspx">Report</a></li>
                        <li><a href="Index.aspx">Logout</a></li>
                    </ul>
                </nav>
                <div id="mobile-menu-wrap"></div>
            </div>
        </div>
    </header>
    <!-- Header End -->

    <!-- ===== REPORT SECTION ===== -->
    <div class="report-section-wrap">

        <p class="report-page-label">MRM Paint App &mdash; Admin Panel</p>
        <h2 class="report-section-title">Orders Report</h2>
        <hr class="report-title-divider" />

        <!-- Date Filter Card -->
        <div class="report-filter-card">
            <p class="report-filter-card-title">Filter by Date Range</p>
            <div class="report-filter-row">
                <div class="report-filter-field">
                    <label for="DropDownReportMode">Report Option</label>
                    <asp:DropDownList ID="DropDownReportMode" runat="server" CssClass="report-mode-select" AutoPostBack="true" OnSelectedIndexChanged="DropDownReportMode_SelectedIndexChanged">
                        <asp:ListItem Value="1">Option 1 - Standard Report</asp:ListItem>
                        <asp:ListItem Value="2" Selected="True">Option 2 - Smart Dashboard</asp:ListItem>
                    </asp:DropDownList>
                </div>
                <div class="report-filter-field">
                    <label for="TextBox1">From Date</label>
                    <asp:TextBox ID="TextBox1" runat="server" placeholder="dd/mm/yyyy"></asp:TextBox>
                </div>
                <div class="report-filter-field">
                    <label for="TextBox2">To Date</label>
                    <asp:TextBox ID="TextBox2" runat="server" placeholder="dd/mm/yyyy"></asp:TextBox>
                </div>
                <asp:Button ID="Button1" runat="server" Text="View Report"
                    CssClass="btn-report-view"
                    onclick="Button1_Click" />
                <asp:Button ID="ButtonDownloadPdf" runat="server" Text="Download PDF"
                    CssClass="btn-report-view"
                    Style="margin-left:8px;"
                    OnClick="ButtonDownloadPdf_Click" />
            </div>
        </div>
        <!-- End Date Filter Card -->

        <!-- ===== ANALYSIS DASHBOARD SECTION ===== -->
        <asp:Panel ID="PanelSmartDashboard" runat="server">
            <div class="analysis-dashboard-wrap">
                <p class="smart-subtitle">Smart Dashboard</p>
                <div class="row">
                    <div class="col-lg-12 col-md-12">
                        <div class="stats-cards-container">
                            <div class="stat-card stat-card-primary">
                                <div class="stat-icon">
                                    <i class="fa fa-inr"></i>
                                </div>
                                <div class="stat-content">
                                    <h4>Total Sales</h4>
                                    <p class="stat-number"><asp:Label ID="LabelTotalSales" runat="server" Text="Rs. 0"></asp:Label></p>
                                </div>
                            </div>
                            <div class="stat-card stat-card-success">
                                <div class="stat-icon">
                                    <i class="fa fa-line-chart"></i>
                                </div>
                                <div class="stat-content">
                                    <h4>Monthly Revenue</h4>
                                    <p class="stat-number"><asp:Label ID="LabelMonthlyRevenue" runat="server" Text="Rs. 0"></asp:Label></p>
                                </div>
                            </div>
                            <div class="stat-card stat-card-warning">
                                <div class="stat-icon">
                                    <i class="fa fa-user"></i>
                                </div>
                                <div class="stat-content">
                                    <h4>Top Customer</h4>
                                    <p class="stat-number" style="font-size:20px;"><asp:Label ID="LabelTopCustomer" runat="server" Text="N/A"></asp:Label></p>
                                </div>
                            </div>
                            <div class="stat-card stat-card-warning">
                                <div class="stat-icon">
                                    <i class="fa fa-exclamation-triangle"></i>
                                </div>
                                <div class="stat-content">
                                    <h4>Pending Orders</h4>
                                    <p class="stat-number"><asp:Label ID="LabelPendingOrders" runat="server" Text="0"></asp:Label></p>
                                </div>
                            </div>
                            <div class="stat-card stat-card-info">
                                <div class="stat-icon">
                                    <i class="fa fa-shopping-cart"></i>
                                </div>
                                <div class="stat-content">
                                    <h4>Total Orders</h4>
                                    <p class="stat-number"><asp:Label ID="LabelTotalOrders" runat="server" Text="0"></asp:Label></p>
                                </div>
                            </div>
                            <div class="stat-card stat-card-success">
                                <div class="stat-icon">
                                    <i class="fa fa-check-circle"></i>
                                </div>
                                <div class="stat-content">
                                    <h4>Delivery Rate</h4>
                                    <p class="stat-number"><asp:Label ID="LabelDeliveryRate" runat="server" Text="0%"></asp:Label></p>
                                </div>
                            </div>
                            <div class="stat-card stat-card-primary">
                                <div class="stat-icon">
                                    <i class="fa fa-users"></i>
                                </div>
                                <div class="stat-content">
                                    <h4>Total Users</h4>
                                    <p class="stat-number"><asp:Label ID="LabelTotalUsers" runat="server" Text="0"></asp:Label></p>
                                </div>
                            </div>
                            <div class="stat-card stat-card-danger">
                                <div class="stat-icon">
                                    <i class="fa fa-tint"></i>
                                </div>
                                <div class="stat-content">
                                    <h4>Custom Requests</h4>
                                    <p class="stat-number"><asp:Label ID="LabelCustomRequests" runat="server" Text="0"></asp:Label></p>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

                <div class="row" style="margin-top:20px;">
                    <div class="col-lg-7 col-md-12">
                        <div class="chart-container">
                            <div class="chart-head">
                                <h4 class="chart-title" id="revenueChartTitle">Monthly Revenue Trend</h4>
                                <button type="button" id="ButtonRevenueToggle" class="chart-toggle-btn">Expand Day-wise</button>
                            </div>
                            <canvas id="revenueChart" style="max-height: 300px;"></canvas>
                        </div>
                    </div>
                    <div class="col-lg-5 col-md-12">
                        <div class="chart-container">
                            <div class="chart-head">
                                <h4 class="chart-title">Orders Status Distribution</h4>
                            </div>
                            <canvas id="ordersChart" style="max-height: 300px;"></canvas>
                        </div>
                    </div>
                </div>

                <div class="row" style="margin-top:20px;">
                    <div class="col-lg-4 col-md-12">
                        <div class="info-list-card">
                            <h4 style="margin:0 0 12px 0; color:#2f4f6f; font-family:'Muli',sans-serif; font-size:16px; font-weight:700;">Top Customers</h4>
                            <asp:Literal ID="LiteralTopCustomers" runat="server"></asp:Literal>
                        </div>
                    </div>
                    <div class="col-lg-4 col-md-12">
                        <div class="info-list-card">
                            <h4 style="margin:0 0 12px 0; color:#2f4f6f; font-family:'Muli',sans-serif; font-size:16px; font-weight:700;">Top Products</h4>
                            <asp:Literal ID="LiteralTopProducts" runat="server"></asp:Literal>
                        </div>
                    </div>
                    <div class="col-lg-4 col-md-12">
                        <div class="info-list-card">
                            <h4 style="margin:0 0 12px 0; color:#2f4f6f; font-family:'Muli',sans-serif; font-size:16px; font-weight:700;">Custom Request Funnel</h4>
                            <asp:Literal ID="LiteralRequestFunnel" runat="server"></asp:Literal>
                        </div>
                    </div>
                </div>

                <div class="row" style="margin-top:20px;">
                    <div class="col-lg-12 col-md-12">
                        <div class="info-list-card">
                            <h4 style="margin:0 0 12px 0; color:#2f4f6f; font-family:'Muli',sans-serif; font-size:16px; font-weight:700;">Pending Actions</h4>
                            <asp:Literal ID="LiteralPendingActions" runat="server"></asp:Literal>
                        </div>
                    </div>
                </div>

                <div class="ai-summary-box">
                    <h5 class="ai-summary-title">Summary Insights</h5>
                    <p class="ai-summary-text"><asp:Label ID="LabelAISummary" runat="server" Text="Dashboard insights will appear here."></asp:Label></p>
                    <p class="ai-summary-text" style="margin-top:6px; font-size:12px; color:#666;"><asp:Label ID="LabelAISource" runat="server" Text="Source: -"></asp:Label></p>
                </div>
            </div>
        </asp:Panel>
        <!-- End Analysis Dashboard Section -->

        <asp:HiddenField ID="HiddenStatusLabels" runat="server" />
        <asp:HiddenField ID="HiddenStatusValues" runat="server" />
        <asp:HiddenField ID="HiddenRevenueLabels" runat="server" />
        <asp:HiddenField ID="HiddenRevenueValues" runat="server" />
        <asp:HiddenField ID="HiddenDayRevenueLabels" runat="server" />
        <asp:HiddenField ID="HiddenDayRevenueValues" runat="server" />

        <!-- Report Table -->
        <div class="report-table-wrapper">
        <asp:GridView ID="GridView1" runat="server"
    AllowPaging="True"
    PageSize="5"
    Width="100%"
    OnPageIndexChanging="GridView1_PageIndexChanging"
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
        <!-- End Report Table -->

    </div>
    <!-- End Report Section -->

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

    <!-- Chart.js Library -->
    <script src="https://cdn.jsdelivr.net/npm/chart.js@3.9.1/dist/chart.min.js"></script>

    <script type="text/javascript">
        var ordersChartInstance = null;
        var revenueChartInstance = null;
        var showingDayRevenue = false;

        document.addEventListener('DOMContentLoaded', function() {
            initializeOrdersChart();
            initializeRevenueChart();
            bindRevenueToggle();
        });

        function initializeOrdersChart() {
            var ctx = document.getElementById('ordersChart');

            if (ctx) {
                var statusLabelsRaw = document.getElementById('<%=HiddenStatusLabels.ClientID%>').value || '';
                var statusValuesRaw = document.getElementById('<%=HiddenStatusValues.ClientID%>').value || '';
                var labels = statusLabelsRaw.length > 0 ? statusLabelsRaw.split('|') : [];
                var valueStrings = statusValuesRaw.length > 0 ? statusValuesRaw.split('|') : [];
                var dataValues = [];
                var totalOrders = 0;

                for (var i = 0; i < valueStrings.length; i++) {
                    var parsed = parseInt(valueStrings[i], 10) || 0;
                    dataValues.push(parsed);
                    totalOrders += parsed;
                }

                if (ordersChartInstance) {
                    ordersChartInstance.destroy();
                }

                var bgColors = ['rgba(40, 167, 69, 0.82)', 'rgba(255, 193, 7, 0.85)'];
                var borderColors = ['rgba(40, 167, 69, 1)', 'rgba(255, 193, 7, 1)'];

                if (labels.length === 0 || dataValues.length === 0 || totalOrders === 0) {
                    labels = ['No Orders'];
                    dataValues = [1];
                    bgColors = ['rgba(180, 190, 200, 0.7)'];
                    borderColors = ['rgba(180, 190, 200, 1)'];
                }

                ordersChartInstance = new Chart(ctx, {
                    type: 'doughnut',
                    data: {
                        labels: labels,
                        datasets: [{
                            data: dataValues,
                            backgroundColor: bgColors,
                            borderColor: borderColors,
                            borderWidth: 2,
                            borderRadius: 5
                        }]
                    },
                    options: {
                        responsive: true,
                        maintainAspectRatio: true,
                        plugins: {
                            legend: {
                                position: 'bottom',
                                labels: {
                                    font: {
                                        family: "'Muli', sans-serif",
                                        size: 13,
                                        weight: '600'
                                    },
                                    color: '#666',
                                    padding: 20,
                                    usePointStyle: true
                                }
                            },
                            tooltip: {
                                callbacks: {
                                    label: function(context) {
                                        if (totalOrders === 0) {
                                            return 'No orders available';
                                        }
                                        var value = context.parsed || 0;
                                        var pct = totalOrders > 0 ? ((value * 100) / totalOrders).toFixed(1) : 0;
                                        return context.label + ': ' + value + ' (' + pct + '%)';
                                    }
                                }
                            }
                        }
                    }
                });
            }
        }

        function bindRevenueToggle() {
            var btn = document.getElementById('ButtonRevenueToggle');
            if (!btn) {
                return;
            }

            btn.addEventListener('click', function() {
                showingDayRevenue = !showingDayRevenue;
                initializeRevenueChart();
            });
        }

        function initializeRevenueChart() {
            var ctx = document.getElementById('revenueChart');
            if (!ctx) {
                return;
            }

            var labelsRaw = showingDayRevenue
                ? (document.getElementById('<%=HiddenDayRevenueLabels.ClientID%>').value || '')
                : (document.getElementById('<%=HiddenRevenueLabels.ClientID%>').value || '');
            var valuesRaw = showingDayRevenue
                ? (document.getElementById('<%=HiddenDayRevenueValues.ClientID%>').value || '')
                : (document.getElementById('<%=HiddenRevenueValues.ClientID%>').value || '');
            var labels = labelsRaw.length > 0 ? labelsRaw.split('|') : [];
            var valueStrings = valuesRaw.length > 0 ? valuesRaw.split('|') : [];
            var values = [];

            for (var i = 0; i < valueStrings.length; i++) {
                values.push(parseFloat(valueStrings[i]) || 0);
            }

            if (revenueChartInstance) {
                revenueChartInstance.destroy();
            }

            if (labels.length === 0 || values.length === 0) {
                labels = ['No Data'];
                values = [0];
            }

            var title = document.getElementById('revenueChartTitle');
            if (title) {
                title.textContent = showingDayRevenue ? 'Day-wise Revenue Trend' : 'Monthly Revenue Trend';
            }

            var btn = document.getElementById('ButtonRevenueToggle');
            if (btn) {
                btn.textContent = showingDayRevenue ? 'Show Monthly' : 'Expand Day-wise';
            }

            revenueChartInstance = new Chart(ctx, {
                type: 'bar',
                data: {
                    labels: labels,
                    datasets: [{
                        label: 'Revenue (Rs.)',
                        data: values,
                        backgroundColor: 'rgba(61, 98, 135, 0.82)',
                        borderColor: 'rgba(61, 98, 135, 1)',
                        borderWidth: 1,
                        borderRadius: 6,
                        maxBarThickness: 38
                    }]
                },
                options: {
                    responsive: true,
                    maintainAspectRatio: true,
                    plugins: {
                        legend: {
                            display: false
                        }
                    },
                    scales: {
                        y: {
                            beginAtZero: true,
                            ticks: {
                                color: '#63788f',
                                font: {
                                    family: "'Muli', sans-serif",
                                    weight: '600'
                                }
                            }
                        },
                        x: {
                            ticks: {
                                color: '#63788f',
                                font: {
                                    family: "'Muli', sans-serif",
                                    weight: '600'
                                }
                            }
                        }
                    }
                }
            });
        }
    </script>
</body>
</html>

