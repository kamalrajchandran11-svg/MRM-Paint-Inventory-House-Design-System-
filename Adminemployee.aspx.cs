using System;
using System.Collections;
using System.Configuration;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.Security;
using System.Web.UI;
using System.Web.UI.HtmlControls;
using System.Web.UI.WebControls;
using System.Web.UI.WebControls.WebParts;
using System.Xml.Linq;
using System.Data.SqlClient;

public partial class Adminemployee : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        EnsureEmployeeTableAndSeedData();

        if (!IsPostBack)
        {
            BindEmployees();
            BindSummary();
        }
    }

    private void EnsureEmployeeTableAndSeedData()
    {
        using (SqlConnection con = new Class1().connect())
        {
            string createTableSql = @"
IF NOT EXISTS (SELECT 1 FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[mrm_employee]') AND type in (N'U'))
BEGIN
    CREATE TABLE [dbo].[mrm_employee](
        [EmployeeId] [int] IDENTITY(1,1) NOT NULL PRIMARY KEY,
        [EmployeeCode] [nvarchar](20) NOT NULL UNIQUE,
        [FullName] [nvarchar](100) NOT NULL,
        [Department] [nvarchar](50) NOT NULL,
        [Designation] [nvarchar](80) NOT NULL,
        [Phone] [nvarchar](20) NULL,
        [Email] [nvarchar](120) NULL,
        [Branch] [nvarchar](80) NULL,
        [JoinDate] [date] NULL,
        [Status] [nvarchar](20) NOT NULL,
        [Address] [nvarchar](250) NULL,
        [UpdatedOn] [datetime] NOT NULL DEFAULT(GETDATE())
    )
END";

            using (SqlCommand cmdCreate = new SqlCommand(createTableSql, con))
            {
                cmdCreate.ExecuteNonQuery();
            }

            string seedSql = @"
IF NOT EXISTS (SELECT 1 FROM dbo.mrm_employee)
BEGIN
    INSERT INTO dbo.mrm_employee (EmployeeCode, FullName, Department, Designation, Phone, Email, Branch, JoinDate, Status, Address, UpdatedOn)
    VALUES
    ('EMP001', 'Arun Kumar', 'Sales', 'Sales Executive', '9876543210', 'arun.kumar@mrm.com', 'Chennai', '2023-01-10', 'Active', 'Anna Nagar, Chennai', GETDATE()),
    ('EMP002', 'Priya Nair', 'Design', 'Senior Designer', '9876543211', 'priya.nair@mrm.com', 'Madurai', '2022-11-22', 'Active', 'KK Nagar, Madurai', GETDATE()),
    ('EMP003', 'Ravi Shankar', 'Operations', 'Branch Coordinator', '9876543212', 'ravi.shankar@mrm.com', 'Coimbatore', '2021-09-03', 'On Leave', 'RS Puram, Coimbatore', GETDATE()),
    ('EMP004', 'Meena Joseph', 'Finance', 'Accounts Officer', '9876543213', 'meena.joseph@mrm.com', 'Salem', '2020-05-17', 'Inactive', 'Five Roads, Salem', GETDATE()),
    ('EMP005', 'Dinesh Raj', 'Support', 'Customer Support Lead', '9876543214', 'dinesh.raj@mrm.com', 'Trichy', '2024-02-05', 'Active', 'Srirangam, Trichy', GETDATE())
END";

            using (SqlCommand cmdSeed = new SqlCommand(seedSql, con))
            {
                cmdSeed.ExecuteNonQuery();
            }
        }
    }

    private void BindEmployees()
    {
        using (SqlConnection con = new Class1().connect())
        {
            string sql = @"SELECT EmployeeId, EmployeeCode, FullName, Department, Designation, Status
                           FROM dbo.mrm_employee
                           WHERE 1 = 1";

            SqlCommand cmd = new SqlCommand();
            cmd.Connection = con;

            if (!string.IsNullOrWhiteSpace(txtSearch.Text))
            {
                sql += " AND (FullName LIKE @Search OR EmployeeCode LIKE @Search)";
                cmd.Parameters.AddWithValue("@Search", "%" + txtSearch.Text.Trim() + "%");
            }

            if (!string.IsNullOrWhiteSpace(ddlDepartmentFilter.SelectedValue))
            {
                sql += " AND Department = @Department";
                cmd.Parameters.AddWithValue("@Department", ddlDepartmentFilter.SelectedValue);
            }

            if (!string.IsNullOrWhiteSpace(ddlStatusFilter.SelectedValue))
            {
                sql += " AND Status = @Status";
                cmd.Parameters.AddWithValue("@Status", ddlStatusFilter.SelectedValue);
            }

            sql += " ORDER BY EmployeeId DESC";
            cmd.CommandText = sql;

            DataTable dt = new DataTable();
            SqlDataAdapter da = new SqlDataAdapter(cmd);
            da.Fill(dt);

            gvEmployees.DataSource = dt;
            gvEmployees.DataBind();
        }
    }

    private void BindSummary()
    {
        using (SqlConnection con = new Class1().connect())
        {
            litTotal.Text = ExecuteScalarCount(con, "SELECT COUNT(*) FROM dbo.mrm_employee").ToString();
            litActive.Text = ExecuteScalarCount(con, "SELECT COUNT(*) FROM dbo.mrm_employee WHERE Status='Active'").ToString();
            litOnLeave.Text = ExecuteScalarCount(con, "SELECT COUNT(*) FROM dbo.mrm_employee WHERE Status='On Leave'").ToString();
            litInactive.Text = ExecuteScalarCount(con, "SELECT COUNT(*) FROM dbo.mrm_employee WHERE Status='Inactive'").ToString();
        }
    }

    private int ExecuteScalarCount(SqlConnection con, string sql)
    {
        using (SqlCommand cmd = new SqlCommand(sql, con))
        {
            object value = cmd.ExecuteScalar();
            return value == null ? 0 : Convert.ToInt32(value);
        }
    }

    protected void btnSearch_Click(object sender, EventArgs e)
    {
        BindEmployees();
        BindSummary();
    }

    protected void btnReset_Click(object sender, EventArgs e)
    {
        txtSearch.Text = string.Empty;
        ddlDepartmentFilter.SelectedIndex = 0;
        ddlStatusFilter.SelectedIndex = 0;
        pnlEmployeeForm.Visible = false;
        lblEmployeeMsg.Text = string.Empty;

        BindEmployees();
        BindSummary();
    }

    protected void btnAddNew_Click(object sender, EventArgs e)
    {
        ClearEmployeeForm();
        litFormTitle.Text = "Add Employee";
        pnlEmployeeForm.Visible = true;
    }

    protected void btnCancel_Click(object sender, EventArgs e)
    {
        ClearEmployeeForm();
        pnlEmployeeForm.Visible = false;
    }

    protected void btnSave_Click(object sender, EventArgs e)
    {
        lblEmployeeMsg.ForeColor = System.Drawing.Color.Red;

        if (string.IsNullOrWhiteSpace(txtEmpCode.Text) ||
            string.IsNullOrWhiteSpace(txtEmpName.Text) ||
            string.IsNullOrWhiteSpace(ddlDepartment.SelectedValue) ||
            string.IsNullOrWhiteSpace(txtDesignation.Text))
        {
            lblEmployeeMsg.Text = "Employee Code, Name, Department and Designation are required.";
            pnlEmployeeForm.Visible = true;
            return;
        }

        using (SqlConnection con = new Class1().connect())
        {
            DateTime joinDate;
            object joinDateValue = DBNull.Value;
            if (DateTime.TryParse(txtJoinDate.Text, out joinDate))
            {
                joinDateValue = joinDate;
            }

            if (string.IsNullOrWhiteSpace(hfEmployeeId.Value))
            {
                string insertSql = @"INSERT INTO dbo.mrm_employee
                    (EmployeeCode, FullName, Department, Designation, Phone, Email, Branch, JoinDate, Status, Address, UpdatedOn)
                    VALUES
                    (@EmployeeCode, @FullName, @Department, @Designation, @Phone, @Email, @Branch, @JoinDate, @Status, @Address, GETDATE())";

                using (SqlCommand cmd = new SqlCommand(insertSql, con))
                {
                    FillEmployeeCommandParameters(cmd, joinDateValue);
                    try
                    {
                        cmd.ExecuteNonQuery();
                        lblEmployeeMsg.ForeColor = System.Drawing.Color.Green;
                        lblEmployeeMsg.Text = "Employee added successfully.";
                    }
                    catch
                    {
                        lblEmployeeMsg.Text = "Employee code already exists or data is invalid.";
                        pnlEmployeeForm.Visible = true;
                        return;
                    }
                }
            }
            else
            {
                string updateSql = @"UPDATE dbo.mrm_employee SET
                    EmployeeCode=@EmployeeCode,
                    FullName=@FullName,
                    Department=@Department,
                    Designation=@Designation,
                    Phone=@Phone,
                    Email=@Email,
                    Branch=@Branch,
                    JoinDate=@JoinDate,
                    Status=@Status,
                    Address=@Address,
                    UpdatedOn=GETDATE()
                    WHERE EmployeeId=@EmployeeId";

                using (SqlCommand cmd = new SqlCommand(updateSql, con))
                {
                    FillEmployeeCommandParameters(cmd, joinDateValue);
                    cmd.Parameters.AddWithValue("@EmployeeId", Convert.ToInt32(hfEmployeeId.Value));

                    try
                    {
                        cmd.ExecuteNonQuery();
                        lblEmployeeMsg.ForeColor = System.Drawing.Color.Green;
                        lblEmployeeMsg.Text = "Employee updated successfully.";
                    }
                    catch
                    {
                        lblEmployeeMsg.Text = "Unable to update employee. Check the employee code.";
                        pnlEmployeeForm.Visible = true;
                        return;
                    }
                }
            }
        }

        BindEmployees();
        BindSummary();
        pnlEmployeeForm.Visible = true;
    }

    private void FillEmployeeCommandParameters(SqlCommand cmd, object joinDateValue)
    {
        cmd.Parameters.AddWithValue("@EmployeeCode", txtEmpCode.Text.Trim());
        cmd.Parameters.AddWithValue("@FullName", txtEmpName.Text.Trim());
        cmd.Parameters.AddWithValue("@Department", ddlDepartment.SelectedValue);
        cmd.Parameters.AddWithValue("@Designation", txtDesignation.Text.Trim());
        cmd.Parameters.AddWithValue("@Phone", txtPhone.Text.Trim());
        cmd.Parameters.AddWithValue("@Email", txtEmail.Text.Trim());
        cmd.Parameters.AddWithValue("@Branch", txtBranch.Text.Trim());
        cmd.Parameters.AddWithValue("@JoinDate", joinDateValue);
        cmd.Parameters.AddWithValue("@Status", ddlEmpStatus.SelectedValue);
        cmd.Parameters.AddWithValue("@Address", txtAddress.Text.Trim());
    }

    protected void gvEmployees_RowCommand(object sender, GridViewCommandEventArgs e)
    {
        int employeeId;
        if (!int.TryParse(e.CommandArgument.ToString(), out employeeId))
        {
            return;
        }

        if (e.CommandName == "ViewEmployee")
        {
            LoadEmployeeForEdit(employeeId);
        }
        else if (e.CommandName == "DeleteEmployee")
        {
            using (SqlConnection con = new Class1().connect())
            {
                using (SqlCommand cmd = new SqlCommand("DELETE FROM dbo.mrm_employee WHERE EmployeeId=@EmployeeId", con))
                {
                    cmd.Parameters.AddWithValue("@EmployeeId", employeeId);
                    cmd.ExecuteNonQuery();
                }
            }

            lblEmployeeMsg.ForeColor = System.Drawing.Color.Green;
            lblEmployeeMsg.Text = "Employee deleted successfully.";
            pnlEmployeeForm.Visible = false;
            BindEmployees();
            BindSummary();
        }
    }

    private void LoadEmployeeForEdit(int employeeId)
    {
        using (SqlConnection con = new Class1().connect())
        {
            string sql = "SELECT * FROM dbo.mrm_employee WHERE EmployeeId=@EmployeeId";
            using (SqlCommand cmd = new SqlCommand(sql, con))
            {
                cmd.Parameters.AddWithValue("@EmployeeId", employeeId);
                using (SqlDataReader dr = cmd.ExecuteReader())
                {
                    if (dr.Read())
                    {
                        hfEmployeeId.Value = dr["EmployeeId"].ToString();
                        txtEmpCode.Text = dr["EmployeeCode"].ToString();
                        txtEmpName.Text = dr["FullName"].ToString();
                        ddlDepartment.SelectedValue = dr["Department"].ToString();
                        txtDesignation.Text = dr["Designation"].ToString();
                        txtPhone.Text = dr["Phone"].ToString();
                        txtEmail.Text = dr["Email"].ToString();
                        txtBranch.Text = dr["Branch"].ToString();

                        if (dr["JoinDate"] != DBNull.Value)
                        {
                            txtJoinDate.Text = Convert.ToDateTime(dr["JoinDate"]).ToString("yyyy-MM-dd");
                        }
                        else
                        {
                            txtJoinDate.Text = string.Empty;
                        }

                        ddlEmpStatus.SelectedValue = dr["Status"].ToString();
                        txtAddress.Text = dr["Address"].ToString();
                        litFormTitle.Text = "View / Edit Employee";
                        pnlEmployeeForm.Visible = true;
                        lblEmployeeMsg.Text = string.Empty;
                    }
                }
            }
        }
    }

    private void ClearEmployeeForm()
    {
        hfEmployeeId.Value = string.Empty;
        txtEmpCode.Text = string.Empty;
        txtEmpName.Text = string.Empty;
        ddlDepartment.SelectedIndex = 0;
        txtDesignation.Text = string.Empty;
        txtPhone.Text = string.Empty;
        txtEmail.Text = string.Empty;
        txtBranch.Text = string.Empty;
        txtJoinDate.Text = string.Empty;
        ddlEmpStatus.SelectedValue = "Active";
        txtAddress.Text = string.Empty;
        lblEmployeeMsg.Text = string.Empty;
    }

    public string GetStatusCss(string status)
    {
        if (status == "Active")
        {
            return "status-active";
        }
        if (status == "On Leave")
        {
            return "status-onleave";
        }
        return "status-inactive";
    }
}
