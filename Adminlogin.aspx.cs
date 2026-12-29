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
using System.Net;
using System.Net.Mail;

public partial class Adminlogin : System.Web.UI.Page
{
    private const string SeedAdminUserName = "Kamal";
    private const string SeedAdminPassword = "Kamal123";
    private const string SeedAdminEmail = "indian.kamalraj11@gmail.com";

    protected void Page_Load(object sender, EventArgs e)
    {
        EnsureAdminTableAndSeed();

        if (!IsPostBack)
        {
            ShowLoginPanel();
        }
    }

    protected void Button1_Click(object sender, EventArgs e)
    {
        string username = (TextBox1.Text ?? string.Empty).Trim();
        string password = (TextBox2.Text ?? string.Empty).Trim();

        if (string.IsNullOrWhiteSpace(username) || string.IsNullOrWhiteSpace(password))
        {
            Response.Write("<script>alert('Enter username and password')</script>");
            return;
        }

        bool isValidLogin = false;

        using (SqlConnection con = new Class1().connect())
        {
            SqlCommand cmd = new SqlCommand("select top 1 Id from mrm_adminlogin where AdminUserName=@u and AdminPassword=@p and IsActive=1", con);
            cmd.Parameters.AddWithValue("@u", username);
            cmd.Parameters.AddWithValue("@p", password);

            object adminId = cmd.ExecuteScalar();
            isValidLogin = adminId != null;
        }

        if (isValidLogin)
        {
            Session["admin_username"] = username;
            Response.Redirect("Adminhome.aspx");
        }
        else
        {
            Response.Write("<script>alert('InValid user')</script>");
        }
    }
    protected void Button2_Click(object sender, EventArgs e)
    {
        TextBox1.Text = "";
        TextBox2.Text = "";
    }

    protected void LnkForgotPassword_Click(object sender, EventArgs e)
    {
        ShowForgotPanel();
        TxtAdminEmail.Text = string.Empty;
        TxtOtp.Text = string.Empty;
        TxtNewPassword.Text = string.Empty;
        TxtConfirmPassword.Text = string.Empty;
    }

    protected void LnkBackToLogin_Click(object sender, EventArgs e)
    {
        ShowLoginPanel();
    }

    protected void BtnSendOtp_Click(object sender, EventArgs e)
    {
        string email = (TxtAdminEmail.Text ?? string.Empty).Trim();

        if (string.IsNullOrWhiteSpace(email))
        {
            Response.Write("<script>alert('Enter admin email')</script>");
            return;
        }

        bool emailExists = false;
        using (SqlConnection con = new Class1().connect())
        {
            SqlCommand cmd = new SqlCommand("select top 1 Id from mrm_adminlogin where lower(ltrim(rtrim(AdminEmail)))=lower(@e) and IsActive=1", con);
            cmd.Parameters.AddWithValue("@e", email);
            emailExists = cmd.ExecuteScalar() != null;
        }

        if (!emailExists)
        {
            Response.Write("<script>alert('Admin email not found')</script>");
            return;
        }

        string otp = new Random().Next(100000, 999999).ToString();
        Session["admin_reset_otp"] = otp;
        Session["admin_reset_email"] = email;
        Session["admin_reset_expiry"] = DateTime.UtcNow.AddMinutes(10);

        try
        {
            SendAdminResetOtp(email, otp);
            Response.Write("<script>alert('OTP sent to admin email')</script>");
        }
        catch
        {
            Response.Write("<script>alert('Unable to send OTP email now. Try again later.')</script>");
        }
    }

    protected void BtnResetPassword_Click(object sender, EventArgs e)
    {
        string inputOtp = (TxtOtp.Text ?? string.Empty).Trim();
        string newPassword = (TxtNewPassword.Text ?? string.Empty).Trim();
        string confirmPassword = (TxtConfirmPassword.Text ?? string.Empty).Trim();

        if (string.IsNullOrWhiteSpace(inputOtp) || string.IsNullOrWhiteSpace(newPassword) || string.IsNullOrWhiteSpace(confirmPassword))
        {
            Response.Write("<script>alert('Fill OTP and both password fields')</script>");
            return;
        }

        if (!string.Equals(newPassword, confirmPassword, StringComparison.Ordinal))
        {
            Response.Write("<script>alert('New password and confirm password do not match')</script>");
            return;
        }

        if (newPassword.Length < 6)
        {
            Response.Write("<script>alert('Password must be at least 6 characters')</script>");
            return;
        }

        string sessionOtp = Convert.ToString(Session["admin_reset_otp"]);
        string sessionEmail = Convert.ToString(Session["admin_reset_email"]);
        object expiryObject = Session["admin_reset_expiry"];

        if (string.IsNullOrWhiteSpace(sessionOtp) || string.IsNullOrWhiteSpace(sessionEmail) || expiryObject == null)
        {
            Response.Write("<script>alert('OTP session expired. Please request OTP again')</script>");
            return;
        }

        DateTime expiryUtc = Convert.ToDateTime(expiryObject);
        if (DateTime.UtcNow > expiryUtc)
        {
            Session.Remove("admin_reset_otp");
            Session.Remove("admin_reset_email");
            Session.Remove("admin_reset_expiry");
            Response.Write("<script>alert('OTP expired. Please request a new OTP')</script>");
            return;
        }

        if (!string.Equals(sessionOtp, inputOtp, StringComparison.Ordinal))
        {
            Response.Write("<script>alert('Invalid OTP')</script>");
            return;
        }

        using (SqlConnection con = new Class1().connect())
        {
            SqlCommand cmd = new SqlCommand("update mrm_adminlogin set AdminPassword=@p where lower(ltrim(rtrim(AdminEmail)))=lower(@e)", con);
            cmd.Parameters.AddWithValue("@p", newPassword);
            cmd.Parameters.AddWithValue("@e", sessionEmail);
            cmd.ExecuteNonQuery();
        }

        Session.Remove("admin_reset_otp");
        Session.Remove("admin_reset_email");
        Session.Remove("admin_reset_expiry");

        ShowLoginPanel();
        TextBox2.Text = string.Empty;
        Response.Write("<script>alert('Admin password reset successful')</script>");
    }

    private void EnsureAdminTableAndSeed()
    {
        using (SqlConnection con = new Class1().connect())
        {
            string ddl = @"
if object_id('dbo.mrm_adminlogin','U') is null
begin
    create table dbo.mrm_adminlogin
    (
        Id int identity(1,1) primary key,
        AdminUserName nvarchar(100) not null unique,
        AdminPassword nvarchar(200) not null,
        AdminEmail nvarchar(200) not null,
        IsActive bit not null default(1),
        CreatedOn datetime not null default(getdate())
    )
end";
            new SqlCommand(ddl, con).ExecuteNonQuery();

            SqlCommand checkSeed = new SqlCommand("select top 1 Id from mrm_adminlogin where lower(ltrim(rtrim(AdminUserName)))=lower(@u)", con);
            checkSeed.Parameters.AddWithValue("@u", SeedAdminUserName);
            object adminId = checkSeed.ExecuteScalar();

            if (adminId == null)
            {
                SqlCommand insertSeed = new SqlCommand("insert into mrm_adminlogin (AdminUserName, AdminPassword, AdminEmail, IsActive) values (@u, @p, @e, 1)", con);
                insertSeed.Parameters.AddWithValue("@u", SeedAdminUserName);
                insertSeed.Parameters.AddWithValue("@p", SeedAdminPassword);
                insertSeed.Parameters.AddWithValue("@e", SeedAdminEmail);
                insertSeed.ExecuteNonQuery();
            }
        }
    }

    private void ShowLoginPanel()
    {
        PnlLogin.Visible = true;
        PnlForgot.Visible = false;
    }

    private void ShowForgotPanel()
    {
        PnlLogin.Visible = false;
        PnlForgot.Visible = true;
    }

    private void SendAdminResetOtp(string toEmail, string otp)
    {
        MailMessage mailMessage = new MailMessage(new MailAddress("noreplymailing22@gmail.com"), new MailAddress(toEmail));
        mailMessage.Subject = "Admin Password Reset OTP - MRM PAINT APP";
        mailMessage.IsBodyHtml = true;
        mailMessage.Body = "Hello Admin,<br/><br/>Your OTP for admin password reset is: <b>" + otp + "</b>.<br/>This OTP is valid for 10 minutes.<br/><br/>Regards,<br/>MRM PAINT APP";

        NetworkCredential networkCredentials = new NetworkCredential("noreplymailing22@gmail.com", "ipudbyifzmcsjyhk");
        SmtpClient smtpClient = new SmtpClient();
        smtpClient.EnableSsl = true;
        smtpClient.UseDefaultCredentials = false;
        smtpClient.Credentials = networkCredentials;
        smtpClient.Host = "smtp.gmail.com";
        smtpClient.Port = 587;
        smtpClient.Send(mailMessage);
    }
}
