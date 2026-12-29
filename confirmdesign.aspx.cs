using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Net.Mail;
using rumor;
public partial class confirmdesign : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            if (Request.QueryString["id"] == null)
            {
                Response.Write("<script>alert('Invalid request id');window.location='Adminviewnewrequest.aspx';</script>");
                return;
            }
            LoadRequestDetails();
        }
    }

    private void LoadRequestDetails()
    {
        Class1 getcon1 = new Class1();
        SqlConnection con1 = getcon1.connect();
        SqlCommand cmd1 = new SqlCommand("select * from mrm_newrequest where id='" + Request.QueryString["id"].ToString() + "'", con1);
        SqlDataReader dr = cmd1.ExecuteReader();
        if (dr.Read())
        {
            Label3.Text = dr["username"].ToString();
            Label4.Text = dr["designtype"].ToString() + " With " + dr["designcolor"].ToString();
            Image1.ImageUrl = dr["imagepath"].ToString();
            Session["mail"] = dr["emailid"].ToString();
        }
    }
    protected void Button1_Click(object sender, EventArgs e)
    {
        Class1 getcon1 = new Class1();
        SqlConnection con1 = getcon1.connect();
        SqlCommand cmd1 = new SqlCommand("update mrm_newrequest set status='Accepted' where id='" + Request.QueryString["id"].ToString() + "'", con1);
        cmd1.ExecuteNonQuery();
        MailMessage msg = new MailMessage(new MailAddress("noreplymailing22@gmail.com"), new MailAddress(Session["mail"].ToString()));
        msg.Subject = "New Design Request Status";
        msg.IsBodyHtml = true;
        msg.Body = " Hai " + Label3.Text+ "<br/>" + "  Your Catagory  " + Label4.Text+" And Your Request Status Is Accepted. We Will  Add Your Design From Our Catalog Go And Check ";
        //msg.Attachments.Add(new Attachment(Image1.ImageUrl));

        System.Net.NetworkCredential nwcred = new System.Net.NetworkCredential("noreplymailing22@gmail.com", "ipudbyifzmcsjyhk");
        SmtpClient smclient = new SmtpClient();
        smclient.EnableSsl = true;
        smclient.UseDefaultCredentials = false;
        smclient.Credentials = nwcred;
        smclient.Host = "smtp.gmail.com";
        smclient.Port = 587;
        smclient.Send(msg);
        Response.Write("<script>alert('Customer Request Status Confirmed')</script>");


       
    }
    protected void Button2_Click(object sender, EventArgs e)
    {
        Class1 getcon1 = new Class1();
        SqlConnection con1 = getcon1.connect();
        SqlCommand cmd1 = new SqlCommand("update mrm_newrequest set status='Rejected' where id='" + Request.QueryString["id"].ToString() + "'", con1);
        cmd1.ExecuteNonQuery();
        MailMessage msg = new MailMessage(new MailAddress("noreplymailing22@gmail.com"), new MailAddress(Session["mail"].ToString()));
        msg.Subject = "New Design Request Status";
        msg.IsBodyHtml = true;
        msg.Body = " Hai " + Label3.Text + "<br/>" + "  Your Catagory  " + Label4.Text + " And Your Request Status Is Rejected.Try Oter Option";
        //msg.Attachments.Add(new Attachment(Image1.ImageUrl));

        System.Net.NetworkCredential nwcred = new System.Net.NetworkCredential("noreplymailing22@gmail.com", "ipudbyifzmcsjyhk");
        SmtpClient smclient = new SmtpClient();
        smclient.EnableSsl = true;
        smclient.UseDefaultCredentials = false;
        smclient.Credentials = nwcred;
        smclient.Host = "smtp.gmail.com";
        smclient.Port = 587;
        smclient.Send(msg);
        Response.Write("<script>alert('Customer Request Status Confirmed')</script>");

    }
}
