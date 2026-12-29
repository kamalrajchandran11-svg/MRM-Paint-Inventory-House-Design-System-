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
using rumor;
public partial class Userviewnewrequest : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        string userName = Session["username"] != null ? Session["username"].ToString() : string.Empty;
        if (string.IsNullOrWhiteSpace(userName))
        {
            Response.Redirect("Userlogin.aspx", true);
            return;
        }

        BindOrders(userName);
    }

    private void BindOrders(string userName)
    {
        using (SqlConnection conn = new Class1().connect())
        {
            SqlCommand cmd = new SqlCommand("select * from mrm_Purchasedetails2 where lower(ltrim(rtrim(username)))=lower(@u) order by id desc", conn);
            cmd.Parameters.AddWithValue("@u", userName.Trim());
            SqlDataAdapter da = new SqlDataAdapter(cmd);
            DataSet ds = new DataSet();
            da.Fill(ds);
            GridView1.DataSource = ds;
            GridView1.DataBind();
        }

    }
    protected void GridView1_SelectedIndexChanged(object sender, EventArgs e)
    {

    }
    protected void Button1_Click(object sender, EventArgs e)
    {
       
    }
    protected void DropDownList1_SelectedIndexChanged(object sender, EventArgs e)
    {

    }
}
