<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Adminemployee.aspx.cs" Inherits="Adminemployee" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head>
    <meta charset="UTF-8">
    <meta name="description" content="Fashi Template">
    <meta name="keywords" content="Fashi, unica, creative, html">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta http-equiv="X-UA-Compatible" content="ie=edge">
    <title>MRM PAINT APP - Employee Details</title>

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
        .admin-home-wrap {
            background: #f8f8f8;
            padding: 40px 20px 70px 20px;
        }
        .admin-home-btn {
            display: inline-block;
            background: #3d6287;
            color: #fff;
            padding: 10px 20px;
            border-radius: 6px;
            font-size: 14px;
            font-weight: 700;
            font-family: 'Muli', sans-serif;
            text-decoration: none;
            border: 0;
        }
        .admin-home-btn:hover {
            color: #fff;
            background: #2f4f6f;
        }
        .employee-module-wrap {
            background: #fff;
            border-radius: 10px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.08), 0 8px 24px rgba(0,0,0,0.06);
            padding: 24px 20px;
            margin-bottom: 28px;
        }
        .employee-title {
            font-family: 'Muli', sans-serif;
            font-size: 26px;
            font-weight: 700;
            color: #222;
            margin-bottom: 8px;
        }
        .employee-sub {
            font-family: 'Muli', sans-serif;
            color: #6f6f6f;
            font-size: 14px;
            margin-bottom: 20px;
        }
        .summary-card {
            background: #f6f7f9;
            border-radius: 8px;
            padding: 14px 16px;
            margin-bottom: 15px;
        }
        .summary-card h6 {
            margin: 0;
            font-size: 13px;
            color: #666;
            text-transform: uppercase;
            letter-spacing: 1px;
            font-family: 'Muli', sans-serif;
        }
        .summary-card .count {
            margin-top: 6px;
            font-size: 24px;
            font-weight: 700;
            color: #1f1f1f;
            font-family: 'Muli', sans-serif;
        }
        .employee-toolbar .form-control,
        .employee-form .form-control,
        .employee-toolbar .custom-select,
        .employee-form .custom-select {
            height: 42px;
            border-radius: 5px;
            border: 1px solid #d9d9d9;
            font-size: 14px;
        }
        .employee-grid {
            border: 1px solid #ececec;
            border-radius: 8px;
            overflow: hidden;
        }
        .employee-grid table {
            margin-bottom: 0;
        }
        .employee-grid th {
            background: #f5f5f5;
            color: #222;
            font-size: 13px;
            text-transform: uppercase;
            font-weight: 700;
            border: 0;
            padding: 12px 10px;
        }
        .employee-grid td {
            border-top: 1px solid #efefef;
            padding: 11px 10px;
            font-size: 14px;
            color: #555;
        }
        .employee-action {
            color: #222;
            font-weight: 600;
            margin-right: 12px;
            text-decoration: none;
        }
        .employee-action:hover {
            color: #000;
            text-decoration: underline;
        }
        .status-badge {
            display: inline-block;
            padding: 5px 10px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 700;
            font-family: 'Muli', sans-serif;
        }
        .status-active {
            background: #e4f8eb;
            color: #1e7e34;
        }
        .status-onleave {
            background: #fff4de;
            color: #bd7800;
        }
        .status-inactive {
            background: #eceff3;
            color: #5f6670;
        }
        .employee-form {
            margin-top: 20px;
            background: #fafafa;
            border: 1px solid #efefef;
            border-radius: 8px;
            padding: 18px 16px;
        }
        .employee-form h5 {
            font-family: 'Muli', sans-serif;
            font-size: 18px;
            font-weight: 700;
            color: #222;
            margin-bottom: 14px;
        }
        .msg-label {
            display: block;
            margin-top: 10px;
            font-size: 14px;
            font-weight: 600;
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
    <div id="preloder">
        <div class="loader"></div>
    </div>

    <header class="header-section">
        <div class="header-top">
            <div class="container"></div>
        </div>
        <div class="container">
            <div class="inner-header">
                <div class="row">
                    <h2 style="font-family:Lucida Sans Typewriter;"><asp:Label ID="Label1" runat="server" align="center" Text="MRM PAINT APP" ForeColor="Red" Font-Bold="true" Font-Size="20"></asp:Label></h2>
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
                        <li class="active"><a href="Adminemployee.aspx">Employee Details</a></li>
                        <li><a href="report.aspx">Report</a></li>
                        <li><a href="Index.aspx">Logout</a></li>
                    </ul>
                </nav>
                <div id="mobile-menu-wrap"></div>
            </div>
        </div>
    </header>

    <section class="admin-home-wrap">
        <div class="container">
            <div class="employee-module-wrap">
                <h3 class="employee-title">Employee Management</h3>
                <p class="employee-sub">Manage employee profiles, branch details and availability status.</p>

                <div class="row">
                    <div class="col-lg-3 col-md-6">
                        <div class="summary-card">
                            <h6>Total Employees</h6>
                            <div class="count"><asp:Literal ID="litTotal" runat="server" Text="0"></asp:Literal></div>
                        </div>
                    </div>
                    <div class="col-lg-3 col-md-6">
                        <div class="summary-card">
                            <h6>Active</h6>
                            <div class="count"><asp:Literal ID="litActive" runat="server" Text="0"></asp:Literal></div>
                        </div>
                    </div>
                    <div class="col-lg-3 col-md-6">
                        <div class="summary-card">
                            <h6>On Leave</h6>
                            <div class="count"><asp:Literal ID="litOnLeave" runat="server" Text="0"></asp:Literal></div>
                        </div>
                    </div>
                    <div class="col-lg-3 col-md-6">
                        <div class="summary-card">
                            <h6>Inactive</h6>
                            <div class="count"><asp:Literal ID="litInactive" runat="server" Text="0"></asp:Literal></div>
                        </div>
                    </div>
                </div>

                <div class="row employee-toolbar">
                    <div class="col-lg-4 col-md-6 mb-2">
                        <asp:TextBox ID="txtSearch" runat="server" CssClass="form-control" placeholder="Search by name or employee code"></asp:TextBox>
                    </div>
                    <div class="col-lg-3 col-md-6 mb-2">
                        <asp:DropDownList ID="ddlDepartmentFilter" runat="server" CssClass="custom-select">
                            <asp:ListItem Value="">All Departments</asp:ListItem>
                            <asp:ListItem>Sales</asp:ListItem>
                            <asp:ListItem>Design</asp:ListItem>
                            <asp:ListItem>Operations</asp:ListItem>
                            <asp:ListItem>Finance</asp:ListItem>
                            <asp:ListItem>Support</asp:ListItem>
                        </asp:DropDownList>
                    </div>
                    <div class="col-lg-3 col-md-6 mb-2">
                        <asp:DropDownList ID="ddlStatusFilter" runat="server" CssClass="custom-select">
                            <asp:ListItem Value="">All Status</asp:ListItem>
                            <asp:ListItem>Active</asp:ListItem>
                            <asp:ListItem>On Leave</asp:ListItem>
                            <asp:ListItem>Inactive</asp:ListItem>
                        </asp:DropDownList>
                    </div>
                    <div class="col-lg-2 col-md-6 mb-2 text-md-right">
                        <asp:LinkButton ID="btnSearch" runat="server" CssClass="admin-home-btn" OnClick="btnSearch_Click">Search</asp:LinkButton>
                    </div>
                    <div class="col-lg-2 col-md-6 mb-2 text-md-right">
                        <asp:LinkButton ID="btnReset" runat="server" CssClass="admin-home-btn" OnClick="btnReset_Click">Reset</asp:LinkButton>
                    </div>
                    <div class="col-lg-2 col-md-6 mb-2 text-md-right">
                        <asp:LinkButton ID="btnAddNew" runat="server" CssClass="admin-home-btn" OnClick="btnAddNew_Click">+ Add Employee</asp:LinkButton>
                    </div>
                </div>

                <div class="employee-grid table-responsive">
                    <asp:GridView ID="gvEmployees" runat="server" AutoGenerateColumns="False" CssClass="table"
                        DataKeyNames="EmployeeId" OnRowCommand="gvEmployees_RowCommand"
                        EmptyDataText="No employee records found.">
                        <Columns>
                            <asp:BoundField DataField="EmployeeCode" HeaderText="Employee ID" />
                            <asp:BoundField DataField="FullName" HeaderText="Employee Name" />
                            <asp:BoundField DataField="Department" HeaderText="Department" />
                            <asp:BoundField DataField="Designation" HeaderText="Designation" />
                            <asp:TemplateField HeaderText="Status">
                                <ItemTemplate>
                                    <span class='status-badge <%# GetStatusCss(Eval("Status").ToString()) %>'><%# Eval("Status") %></span>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Actions">
                                <ItemTemplate>
                                    <asp:LinkButton ID="lnkView" runat="server" CssClass="employee-action" CommandName="ViewEmployee"
                                        CommandArgument='<%# Eval("EmployeeId") %>' CausesValidation="false">View</asp:LinkButton>
                                    <asp:LinkButton ID="lnkDelete" runat="server" CssClass="employee-action" CommandName="DeleteEmployee"
                                        CommandArgument='<%# Eval("EmployeeId") %>' CausesValidation="false"
                                        OnClientClick="return confirm('Delete this employee record?');">Delete</asp:LinkButton>
                                </ItemTemplate>
                            </asp:TemplateField>
                        </Columns>
                    </asp:GridView>
                </div>

                <asp:Panel ID="pnlEmployeeForm" runat="server" CssClass="employee-form" Visible="false">
                    <h5><asp:Literal ID="litFormTitle" runat="server" Text="Add Employee"></asp:Literal></h5>
                    <asp:HiddenField ID="hfEmployeeId" runat="server" />
                    <div class="row">
                        <div class="col-md-4 mb-3">
                            <asp:TextBox ID="txtEmpCode" runat="server" CssClass="form-control" placeholder="Employee Code"></asp:TextBox>
                        </div>
                        <div class="col-md-4 mb-3">
                            <asp:TextBox ID="txtEmpName" runat="server" CssClass="form-control" placeholder="Full Name"></asp:TextBox>
                        </div>
                        <div class="col-md-4 mb-3">
                            <asp:DropDownList ID="ddlDepartment" runat="server" CssClass="custom-select">
                                <asp:ListItem Value="">Select Department</asp:ListItem>
                                <asp:ListItem>Sales</asp:ListItem>
                                <asp:ListItem>Design</asp:ListItem>
                                <asp:ListItem>Operations</asp:ListItem>
                                <asp:ListItem>Finance</asp:ListItem>
                                <asp:ListItem>Support</asp:ListItem>
                            </asp:DropDownList>
                        </div>
                        <div class="col-md-4 mb-3">
                            <asp:TextBox ID="txtDesignation" runat="server" CssClass="form-control" placeholder="Designation"></asp:TextBox>
                        </div>
                        <div class="col-md-4 mb-3">
                            <asp:TextBox ID="txtBranch" runat="server" CssClass="form-control" placeholder="Branch"></asp:TextBox>
                        </div>
                        <div class="col-md-4 mb-3">
                            <asp:TextBox ID="txtJoinDate" runat="server" CssClass="form-control" TextMode="Date"></asp:TextBox>
                        </div>
                        <div class="col-md-4 mb-3">
                            <asp:TextBox ID="txtPhone" runat="server" CssClass="form-control" placeholder="Phone"></asp:TextBox>
                        </div>
                        <div class="col-md-4 mb-3">
                            <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" placeholder="Email"></asp:TextBox>
                        </div>
                        <div class="col-md-4 mb-3">
                            <asp:DropDownList ID="ddlEmpStatus" runat="server" CssClass="custom-select">
                                <asp:ListItem>Active</asp:ListItem>
                                <asp:ListItem>On Leave</asp:ListItem>
                                <asp:ListItem>Inactive</asp:ListItem>
                            </asp:DropDownList>
                        </div>
                        <div class="col-md-12 mb-3">
                            <asp:TextBox ID="txtAddress" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="3" placeholder="Address"></asp:TextBox>
                        </div>
                        <div class="col-md-12">
                            <asp:LinkButton ID="btnSave" runat="server" CssClass="admin-home-btn" OnClick="btnSave_Click">Save Employee</asp:LinkButton>
                            <asp:LinkButton ID="btnCancel" runat="server" CssClass="admin-home-btn" style="margin-left:10px;" OnClick="btnCancel_Click" CausesValidation="false">Cancel</asp:LinkButton>
                            <asp:Label ID="lblEmployeeMsg" runat="server" CssClass="msg-label"></asp:Label>
                        </div>
                    </div>
                </asp:Panel>
            </div>
        </div>
    </section>

    <footer class="footer-section" style="background:#111;padding:15px 0;margin-top:30px;">
        <div class="container">
            <div class="text-center" style="color:#fff;">&copy; 2026 MRM Paint App | All Rights Reserved</div>
        </div>
    </footer>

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
</form>
</body>
</html>
