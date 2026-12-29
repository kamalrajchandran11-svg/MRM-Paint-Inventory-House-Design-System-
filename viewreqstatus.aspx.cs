using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Net.Mail;
using System.Net;
using System.IO;
using System.Data;
using rumor;
public partial class viewreqstatus : System.Web.UI.Page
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
        object sessionUserName = Session["username"];
        if (sessionUserName == null || string.IsNullOrWhiteSpace(sessionUserName.ToString()))
        {
            Response.Redirect("Userlogin.aspx");
            return;
        }

        Class1 getcon = new Class1();
        SqlConnection con = getcon.connect();
        SqlDataAdapter da = new SqlDataAdapter("select * from mrm_newrequest where username=@username order by id desc", con);
        da.SelectCommand.Parameters.AddWithValue("@username", sessionUserName.ToString());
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
}