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
using System.IO;
using System.Text;
using rumor;

public partial class Viewuser : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        get();
        if (!IsPostBack)
        {
            acc();
            rej();
            del();   // <-- added delete handler
        }
    }

    protected void GridView1_SelectedIndexChanged(object sender, EventArgs e)
    {
    }

    // ── Load all users ──────────────────────────────────────────────
    public void get()
    {
        Class1 jj = new Class1();
        SqlConnection conn = jj.connect();
        SqlCommand cmd = new SqlCommand("select * from mrm_userreg", conn);
        SqlDataAdapter da = new SqlDataAdapter(cmd);
        DataSet ds = new DataSet();
        da.Fill(ds);
        GridView1.DataSource = ds;
        GridView1.DataBind();
    }

    // ── Accept user & send email ─────────────────────────────────────
    public void acc()
    {
        if (Request.QueryString["id"] != null)
        {
            Class1 getcon = new Class1();
            SqlConnection con = getcon.connect();
            SqlCommand cmd = new SqlCommand("select * from mrm_userreg where id='" + Request.QueryString["id"].ToString() + "'", con);
            SqlDataReader dr = cmd.ExecuteReader();
            if (dr.Read())
            {
                Session["username"] = dr["Username"].ToString();
                Session["password"] = dr["Password"].ToString();
                Session["emailid"] = dr["Emailid"].ToString();
                Session["id"] = dr["id"].ToString();

                Class1 getcon1 = new Class1();
                SqlConnection con1 = getcon1.connect();
                SqlCommand cmd1 = new SqlCommand("update mrm_userreg set status='Accept' where id='" + Request.QueryString["id"].ToString() + "'", con1);
                cmd1.ExecuteNonQuery();
                get();

                MailMessage msg = new MailMessage(
                    new MailAddress("noreplymailing22@gmail.com"),
                    new MailAddress(Session["emailid"].ToString()));

                msg.Subject = "Your Registration Has Been Accepted - MRM PAINT APP";
                msg.IsBodyHtml = true;

                string loginUrl = Request.Url.GetLeftPart(UriPartial.Authority) + ResolveUrl("~/Userlogin.aspx");

                var body = new StringBuilder();
                body.AppendFormat("<b>Welcome to MRM PAINT APP!</b>");
                body.AppendLine("<br /><br />");
                body.AppendLine("This message confirms that your registration has been approved successfully.");
                body.AppendLine("<br />");
                body.AppendLine("Use the link below to log in and start purchasing your paint products.");
                body.AppendLine("<br />");
                body.AppendLine("<a href='" + loginUrl + "'>Click Here To Login</a>");
                body.AppendLine("<br /><br />Thank you,<br /><br />");
                body.AppendLine("<b>MRM PAINT APP Team</b>");
                msg.Body = body.ToString();

                System.Net.NetworkCredential nwcred = new System.Net.NetworkCredential("noreplymailing22@gmail.com", "ipudbyifzmcsjyhk");
                SmtpClient smclient = new SmtpClient();
                smclient.EnableSsl = true;
                smclient.UseDefaultCredentials = false;
                smclient.Credentials = nwcred;
                smclient.Host = "smtp.gmail.com";
                smclient.Port = 587;
                smclient.Send(msg);

                Response.Write("<script>alert('Accepted Successfully')</script>");
            }
        }
    }

    // ── Reject user ──────────────────────────────────────────────────
    public void rej()
    {
        if (Request.QueryString["id1"] != null)
        {
            Class1 getcon1 = new Class1();
            SqlConnection con1 = getcon1.connect();
            SqlCommand cmd1 = new SqlCommand("update mrm_userreg set status='Rejected' where id='" + Request.QueryString["id1"].ToString() + "'", con1);
            cmd1.ExecuteNonQuery();
            Response.Write("<script>alert('Rejected Successfully')</script>");
            get();
        }
    }

    // ── Delete user ──────────────────────────────────────────────────
    public void del()
    {
        if (Request.QueryString["id2"] != null)
        {
            Class1 getcon = new Class1();
            SqlConnection con = getcon.connect();
            SqlCommand cmd = new SqlCommand("delete from mrm_userreg where id='" + Request.QueryString["id2"].ToString() + "'", con);
            cmd.ExecuteNonQuery();
            Response.Write("<script>alert('User Deleted Successfully')</script>");
            get();
        }
    }

    // ── Paging ───────────────────────────────────────────────────────
    protected void GridView1_PageIndexChanging(object sender, GridViewPageEventArgs e)
    {
        GridView1.PageIndex = e.NewPageIndex;
        get();
    }
}
