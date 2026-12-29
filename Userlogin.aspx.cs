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
using System.Net.Mail;
using System.Text;
using rumor;
public partial class Userlogin : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {

    }
    protected void Button1_Click(object sender, EventArgs e)
    {
        string loginInput = TextBox1.Text.Trim();
        if (loginInput.Contains("@"))
        {
            VerifyEmailOtpLogin(loginInput);
            return;
        }

        HandleUsernamePasswordLogin(loginInput);
    }

    protected void ButtonGetOtp_Click(object sender, EventArgs e)
    {
        string loginInput = TextBox1.Text.Trim();
        if (loginInput == "" || !loginInput.Contains("@"))
        {
            Response.Write("<script>alert('Enter your registered email to get OTP')</script>");
            return;
        }

        Class1 getcon = new Class1();
        SqlConnection con = getcon.connect();
        SqlCommand cmd = new SqlCommand("select Username, Emailid from mrm_userreg where Emailid=@e and Status='Accept'", con);
        cmd.Parameters.AddWithValue("@e", loginInput);
        SqlDataReader dr = cmd.ExecuteReader();
        if (!dr.Read())
        {
            Response.Write("<script>alert('Email not found or account not accepted')</script>");
            return;
        }

        string username = dr["Username"].ToString();
        string emailId = dr["Emailid"].ToString();
        string otp = CreateRandomOtp(6);

        Session["login_otp"] = otp;
        Session["login_email"] = emailId;
        Session["login_username"] = username;
        Session["login_otp_time"] = DateTime.Now;

        SendLoginOtpEmail(emailId, username, otp);
        Response.Write("<script>alert('OTP sent to your email')</script>");
    }

    private void HandleUsernamePasswordLogin(string username)
    {
        if (username == "" || TextBox2.Text.Trim() == "")
        {
            Response.Write("<script>alert('Enter username and password')</script>");
            return;
        }

        Class1 getcon = new Class1();
        SqlConnection con = getcon.connect();
        SqlCommand cmd = new SqlCommand("select * from mrm_userreg where Username=@u and Password=@p and Status='Accept'", con);
        cmd.Parameters.AddWithValue("@u", username);
        cmd.Parameters.AddWithValue("@p", TextBox2.Text.Trim());
        SqlDataReader dr = cmd.ExecuteReader();
        if (dr.Read())
        {
            Session["username"] = dr["Username"].ToString();
            Session["emailid"] = dr["Emailid"].ToString();
            Response.Redirect("Userhome.aspx");
        }
        else
        {
            Response.Write("<script>alert('InValid user')</script>");
        }
    }

    private void VerifyEmailOtpLogin(string email)
    {
        if (TextBox3.Text.Trim() == "")
        {
            Response.Write("<script>alert('Enter OTP and click Sign In')</script>");
            return;
        }

        if (Session["login_otp"] == null || Session["login_email"] == null || Session["login_otp_time"] == null)
        {
            Response.Write("<script>alert('OTP session expired. Click Get OTP again.')</script>");
            return;
        }

        DateTime otpTime = Convert.ToDateTime(Session["login_otp_time"]);
        if ((DateTime.Now - otpTime).TotalMinutes > 10)
        {
            Session.Remove("login_otp");
            Session.Remove("login_email");
            Session.Remove("login_username");
            Session.Remove("login_otp_time");
            Response.Write("<script>alert('OTP expired. Click Get OTP again.')</script>");
            return;
        }

        if (Session["login_email"].ToString().ToLower() != email.ToLower())
        {
            Response.Write("<script>alert('Please use the same email used for OTP request.')</script>");
            return;
        }

        if (Session["login_otp"].ToString() != TextBox3.Text.Trim())
        {
            Response.Write("<script>alert('Invalid OTP')</script>");
            return;
        }

        Session["username"] = Session["login_username"].ToString();
        Session["emailid"] = Session["login_email"].ToString();
        Session.Remove("login_otp");
        Session.Remove("login_email");
        Session.Remove("login_username");
        Session.Remove("login_otp_time");
        Response.Redirect("Userhome.aspx");
    }

    private static string CreateRandomOtp(int length)
    {
        const string allowed = "0123456789";
        Random r = new Random();
        char[] chars = new char[length];
        for (int i = 0; i < length; i++)
        {
            chars[i] = allowed[r.Next(allowed.Length)];
        }
        return new string(chars);
    }

    private void SendLoginOtpEmail(string toEmail, string username, string otp)
    {
        MailMessage mailMessage = new MailMessage(new MailAddress("noreplymailing22@gmail.com"), new MailAddress(toEmail));
        mailMessage.Subject = "Your Login OTP - MRM PAINT APP";
        mailMessage.IsBodyHtml = true;

        StringBuilder body = new StringBuilder();
        body.Append("Hello " + username + ",<br/><br/>");
        body.Append("Use the OTP below to login to MRM PAINT APP.<br/><br/>");
        body.Append("<b>OTP:</b> " + otp + "<br/>");
        body.Append("This OTP is valid for 10 minutes.<br/><br/>");
        body.Append("Thank you,<br/>MRM PAINT APP Team");
        mailMessage.Body = body.ToString();

        System.Net.NetworkCredential networkCredentials = new System.Net.NetworkCredential("noreplymailing22@gmail.com", "ipudbyifzmcsjyhk");
        SmtpClient smtpClient = new SmtpClient();
        smtpClient.EnableSsl = true;
        smtpClient.UseDefaultCredentials = false;
        smtpClient.Credentials = networkCredentials;
        smtpClient.Host = "smtp.gmail.com";
        smtpClient.Port = 587;
        smtpClient.Send(mailMessage);
    }

    protected void Button2_Click(object sender, EventArgs e)
    {
        TextBox1.Text = "";
        TextBox2.Text = "";
        TextBox3.Text = "";
    }
    protected void LinkButton1_Click(object sender, EventArgs e)
    {
        Response.Redirect("Userreg.aspx");
    }
}
