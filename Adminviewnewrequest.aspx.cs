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
using System.Net;
using System.IO;
using rumor;
public partial class Adminviewnewrequest : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            getdata();
        }
    }
    public void getdata()
    {
        Class1 getcon = new Class1();
        SqlConnection con = getcon.connect();
        SqlDataAdapter da = new SqlDataAdapter("select * from mrm_newrequest", con);
        DataTable dt = new DataTable();
        da.Fill(dt);
        GridView1.DataSource = dt;
        GridView1.DataBind();

    }
    protected void GridView1_PageIndexChanging(object sender, GridViewPageEventArgs e)
    {
        GridView1.PageIndex = e.NewPageIndex;
        getdata();
    }
   


    protected void GridView1_SelectedIndexChanged(object sender, EventArgs e)
    {

    }

    public bool HasReplyImage(object replyImage)
    {
        return !string.IsNullOrWhiteSpace(Convert.ToString(replyImage));
    }

    public string GetReplyImageUrl(object replyImage)
    {
        string fileName = Convert.ToString(replyImage).Trim();
        if (string.IsNullOrWhiteSpace(fileName))
        {
            return string.Empty;
        }

        return "./acceptfiles/" + fileName;
    }

    public string GetRequestStatusText(object status)
    {
        string rawStatus = Convert.ToString(status).Trim().ToLowerInvariant();
        if (rawStatus == "accept" || rawStatus == "accepted" || rawStatus == "completed" || rawStatus == "done")
        {
            return "Completed";
        }

        return "Pending";
    }

    public string GetRequestStatusCss(object status)
    {
        string statusText = GetRequestStatusText(status);
        if (statusText == "Completed")
        {
            return "req-status-badge status-completed";
        }

        return "req-status-badge status-pending";
    }
}
