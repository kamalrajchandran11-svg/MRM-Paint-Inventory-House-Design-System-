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
using System.IO;
using System.Net.Mail;
using System.Globalization;
using rumor;
public partial class Addtocart : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        EnsureCustomColorRequestTable();

        if (IsPostBack)
        {
            string postedRequestedColor = (TxtRequestedColor.Text ?? string.Empty).Trim();
            string postedPickerColor = (HiddenSelectedColor.Value ?? string.Empty).Trim();
            if (string.IsNullOrWhiteSpace(postedRequestedColor)
                && !string.IsNullOrWhiteSpace(postedPickerColor))
            {
                TxtRequestedColor.Text = postedPickerColor;
            }
        }

        if (!IsPostBack)
        {
            bin();
            view();
        }
    }


    public void bin()
    {
        int productId = GetProductIdForDisplay();
        if (productId <= 0)
        {
            return;
        }

        using (SqlConnection con1 = new Class1().connect())
        {
            SqlCommand cmd2 = new SqlCommand("select * from mrm_design1 where id=@id", con1);
            cmd2.Parameters.AddWithValue("@id", productId);
            SqlDataAdapter da = new SqlDataAdapter(cmd2);
            DataSet ds = new DataSet();
            da.Fill(ds);
            if (ds.Tables[0].Rows.Count > 0)
            {
                GridView1.DataSource = ds;
                GridView1.DataBind();
            }
            else
            {
                ClientScript.RegisterStartupScript(this.GetType(), "ele", "<script>alert('Not found');</script>");
            }
        }
    }
    protected void GridView1_PageIndexChanging(object sender, GridViewPageEventArgs e)
    {
        GridView1.PageIndex = e.NewPageIndex;
        bin();
    }

    public void view()
    {
        if (TryLoadApprovedCustomRequest())
        {
            return;
        }

        int productId = GetProductIdForDisplay();
        if (productId <= 0)
        {
            return;
        }

        using (SqlConnection con = new Class1().connect())
        {
            SqlCommand cmd = new SqlCommand("select * from mrm_design1 where id=@id", con);
            cmd.Parameters.AddWithValue("@id", productId);
            SqlDataReader dr = cmd.ExecuteReader();
            if (dr.Read())
            {
                DropDownList1.Text = dr["Categoryname"].ToString();

                TextBox1.Text = dr["subcategory"].ToString();
                TextBox2.Text = dr["design"].ToString();
                TextBox11.Text = dr["Amount"].ToString();
            }
        }
    }


    protected void Button1_Click(object sender, EventArgs e)
    {
        int customRequestId;
        if (int.TryParse(HiddenCustomRequestId.Value, out customRequestId) && customRequestId > 0)
        {
            CompleteApprovedColorRequestPayment(customRequestId);
            return;
        }

        string requestedColor = (TxtRequestedColor.Text ?? string.Empty).Trim();
        if (!string.IsNullOrWhiteSpace(requestedColor))
        {
            SubmitCustomColorRequest(requestedColor);
            return;
        }

        string userName = Session["username"] != null ? Session["username"].ToString() : string.Empty;
        if (string.IsNullOrWhiteSpace(userName))
        {
            Response.Write("<script>alert('Session expired. Please login again.');window.location='Userlogin.aspx';</script>");
            return;
        }

        using (SqlConnection con = new Class1().connect())
        {
            SqlCommand cmd = new SqlCommand("insert into mrm_Purchasedetails2 values(@item,@category,@qty,@cost,@total,@payment,@date,@status,@user)", con);
            cmd.Parameters.AddWithValue("@item", TextBox1.Text);
            cmd.Parameters.AddWithValue("@category", TextBox2.Text);
            cmd.Parameters.AddWithValue("@qty", TextBox3.Text);
            cmd.Parameters.AddWithValue("@cost", TextBox11.Text);
            cmd.Parameters.AddWithValue("@total", TextBox6.Text);
            cmd.Parameters.AddWithValue("@payment", "UPI via QR Code");
            cmd.Parameters.AddWithValue("@date", DateTime.Now.ToShortDateString());
            cmd.Parameters.AddWithValue("@status", "Request");
            cmd.Parameters.AddWithValue("@user", userName);
            cmd.ExecuteNonQuery();
        }

        Response.Write("<script>alert('Purchase Details Saved Successfully')</script>");
    }
    protected void TextBox11_TextChanged(object sender, EventArgs e)
    {
      
    }
    protected void GridView1_SelectedIndexChanged(object sender, EventArgs e)
    {

    }
   
    protected void TextBox3_TextChanged(object sender, EventArgs e)
    {
        int a = Convert.ToInt32(TextBox3.Text);
        int b = Convert.ToInt32(TextBox11.Text);
        int c = a * b;
        TextBox6.Text = c.ToString();
    }
    protected void DropDownList2_SelectedIndexChanged(object sender, EventArgs e)
    {
        Image2.Visible = true;
    }

    private int GetProductIdForDisplay()
    {
        int id;
        if (int.TryParse(Convert.ToString(Request.QueryString["id"]), out id) && id > 0)
        {
            return id;
        }

        int requestId;
        if (!int.TryParse(Convert.ToString(Request.QueryString["colorReqId"]), out requestId) || requestId <= 0)
        {
            return 0;
        }

        using (SqlConnection con = new Class1().connect())
        {
            SqlCommand cmd = new SqlCommand("select top 1 ProductId from mrm_customcolorrequest where Id=@id", con);
            cmd.Parameters.AddWithValue("@id", requestId);
            object obj = cmd.ExecuteScalar();
            if (obj == null)
            {
                return 0;
            }

            int parsed;
            if (int.TryParse(Convert.ToString(obj), out parsed))
            {
                return parsed;
            }
        }

        return 0;
    }

    private bool TryLoadApprovedCustomRequest()
    {
        int requestId;
        if (!int.TryParse(Convert.ToString(Request.QueryString["colorReqId"]), out requestId) || requestId <= 0)
        {
            return false;
        }

        string userName = Session["username"] != null ? Session["username"].ToString() : string.Empty;
        if (string.IsNullOrWhiteSpace(userName))
        {
            return false;
        }

        using (SqlConnection con = new Class1().connect())
        {
            SqlCommand cmd = new SqlCommand("select top 1 * from mrm_customcolorrequest where Id=@id and lower(ltrim(rtrim(UserName)))=lower(@u) and Status='Approved - Awaiting Payment'", con);
            cmd.Parameters.AddWithValue("@id", requestId);
            cmd.Parameters.AddWithValue("@u", userName);
            SqlDataReader dr = cmd.ExecuteReader();
            if (!dr.Read())
            {
                return false;
            }

            DropDownList1.Text = Convert.ToString(dr["CategoryName"]);
            TextBox1.Text = Convert.ToString(dr["SubCategory"]);
            TextBox2.Text = Convert.ToString(dr["DesignName"]);
            TextBox3.Text = Convert.ToString(dr["Quantity"]);
            TextBox11.Text = Convert.ToDecimal(dr["UnitPrice"], CultureInfo.InvariantCulture).ToString("0.##", CultureInfo.InvariantCulture);
            TextBox6.Text = Convert.ToDecimal(dr["TotalCost"], CultureInfo.InvariantCulture).ToString("0.##", CultureInfo.InvariantCulture);
            TxtRequestedColor.Text = Convert.ToString(dr["RequestedColor"]);

            HiddenCustomRequestId.Value = requestId.ToString(CultureInfo.InvariantCulture);
            LblFlowInfo.Text = "Approved custom color request. Complete payment to place order.";
            return true;
        }
    }

    private void SubmitCustomColorRequest(string requestedColor)
    {
        int productId;
        if (!int.TryParse(Convert.ToString(Request.QueryString["id"]), out productId) || productId <= 0)
        {
            Response.Write("<script>alert('Invalid product id for custom color request')</script>");
            return;
        }

        string userName = Session["username"] != null ? Session["username"].ToString() : string.Empty;
        string emailId = Session["emailid"] != null ? Session["emailid"].ToString() : string.Empty;
        if (string.IsNullOrWhiteSpace(userName) || string.IsNullOrWhiteSpace(emailId))
        {
            Response.Write("<script>alert('Session expired. Please login again.');window.location='Userlogin.aspx';</script>");
            return;
        }

        int quantity;
        decimal unitPrice;
        decimal totalCost;
        if (!int.TryParse((TextBox3.Text ?? string.Empty).Trim(), out quantity) || quantity <= 0)
        {
            Response.Write("<script>alert('Enter valid quantity')</script>");
            return;
        }

        if (!decimal.TryParse((TextBox11.Text ?? string.Empty).Trim(), NumberStyles.Number, CultureInfo.InvariantCulture, out unitPrice) &&
            !decimal.TryParse((TextBox11.Text ?? string.Empty).Trim(), NumberStyles.Number, CultureInfo.CurrentCulture, out unitPrice))
        {
            Response.Write("<script>alert('Invalid price value')</script>");
            return;
        }

        if (!decimal.TryParse((TextBox6.Text ?? string.Empty).Trim(), NumberStyles.Number, CultureInfo.InvariantCulture, out totalCost) &&
            !decimal.TryParse((TextBox6.Text ?? string.Empty).Trim(), NumberStyles.Number, CultureInfo.CurrentCulture, out totalCost))
        {
            totalCost = unitPrice * quantity;
        }

        bool knownAvailable = IsColorAvailableInDesignCatalog(requestedColor);

        using (SqlConnection con = new Class1().connect())
        {
            SqlCommand cmd = new SqlCommand(
                "insert into mrm_customcolorrequest(ProductId,UserName,EmailId,CategoryName,SubCategory,DesignName,RequestedColor,Quantity,UnitPrice,TotalCost,Status,KnownAvailable) values(@pid,@u,@e,@cat,@sub,@design,@color,@qty,@price,@total,@status,@known)",
                con);
            cmd.Parameters.AddWithValue("@pid", productId);
            cmd.Parameters.AddWithValue("@u", userName);
            cmd.Parameters.AddWithValue("@e", emailId);
            cmd.Parameters.AddWithValue("@cat", DropDownList1.Text);
            cmd.Parameters.AddWithValue("@sub", TextBox1.Text);
            cmd.Parameters.AddWithValue("@design", TextBox2.Text);
            cmd.Parameters.AddWithValue("@color", requestedColor);
            cmd.Parameters.AddWithValue("@qty", quantity);
            cmd.Parameters.AddWithValue("@price", unitPrice);
            cmd.Parameters.AddWithValue("@total", totalCost);
            cmd.Parameters.AddWithValue("@status", "Pending Review");
            cmd.Parameters.AddWithValue("@known", knownAvailable ? 1 : 0);
            cmd.ExecuteNonQuery();
        }

        Response.Write("<script>alert('Custom color request sent to admin. Payment is locked until admin approval.')</script>");
    }

    private void CompleteApprovedColorRequestPayment(int requestId)
    {
        string userName = Session["username"] != null ? Session["username"].ToString() : string.Empty;
        if (string.IsNullOrWhiteSpace(userName))
        {
            Response.Write("<script>alert('Session expired. Please login again.');window.location='Userlogin.aspx';</script>");
            return;
        }

        using (SqlConnection con = new Class1().connect())
        {
            SqlCommand getReq = new SqlCommand("select top 1 * from mrm_customcolorrequest where Id=@id and lower(ltrim(rtrim(UserName)))=lower(@u) and Status='Approved - Awaiting Payment'", con);
            getReq.Parameters.AddWithValue("@id", requestId);
            getReq.Parameters.AddWithValue("@u", userName);
            SqlDataReader dr = getReq.ExecuteReader();
            if (!dr.Read())
            {
                dr.Close();
                Response.Write("<script>alert('Request is not ready for payment.')</script>");
                return;
            }

            string itemName = Convert.ToString(dr["SubCategory"]);
            string category = Convert.ToString(dr["DesignName"]);
            string color = Convert.ToString(dr["RequestedColor"]);
            string quantity = Convert.ToString(dr["Quantity"]);
            string unitPrice = Convert.ToDecimal(dr["UnitPrice"], CultureInfo.InvariantCulture).ToString("0.##", CultureInfo.InvariantCulture);
            string totalCost = Convert.ToDecimal(dr["TotalCost"], CultureInfo.InvariantCulture).ToString("0.##", CultureInfo.InvariantCulture);
            dr.Close();

            SqlCommand saveOrder = new SqlCommand("insert into mrm_Purchasedetails2 values(@item,@cat,@qty,@cost,@total,@pay,@date,@status,@user)", con);
            saveOrder.Parameters.AddWithValue("@item", itemName + " [" + color + "]");
            saveOrder.Parameters.AddWithValue("@cat", category);
            saveOrder.Parameters.AddWithValue("@qty", quantity);
            saveOrder.Parameters.AddWithValue("@cost", unitPrice);
            saveOrder.Parameters.AddWithValue("@total", totalCost);
            saveOrder.Parameters.AddWithValue("@pay", "UPI via QR Code");
            saveOrder.Parameters.AddWithValue("@date", DateTime.Now.ToShortDateString());
            saveOrder.Parameters.AddWithValue("@status", "Hold");
            saveOrder.Parameters.AddWithValue("@user", userName);
            saveOrder.ExecuteNonQuery();

            SqlCommand updateReq = new SqlCommand("update mrm_customcolorrequest set Status='Paid - Hold', PaidOn=getdate() where Id=@id", con);
            updateReq.Parameters.AddWithValue("@id", requestId);
            updateReq.ExecuteNonQuery();
        }

        Response.Write("<script>alert('Payment completed. Your custom color order is now on hold for processing.');window.location='Uservieworder.aspx';</script>");
    }

    private bool IsColorAvailableInDesignCatalog(string requestedColor)
    {
        if (string.IsNullOrWhiteSpace(requestedColor))
        {
            return false;
        }

        using (SqlConnection con = new Class1().connect())
        {
            SqlCommand cmd = new SqlCommand("select top 1 Id from mrm_design1 where lower(ltrim(rtrim(design)))=lower(@d)", con);
            cmd.Parameters.AddWithValue("@d", requestedColor.Trim());
            object obj = cmd.ExecuteScalar();
            return obj != null;
        }
    }

    private void EnsureCustomColorRequestTable()
    {
        using (SqlConnection con = new Class1().connect())
        {
            string ddl = @"
if object_id('dbo.mrm_customcolorrequest','U') is null
begin
    create table dbo.mrm_customcolorrequest
    (
        Id int identity(1,1) primary key,
        ProductId int null,
        UserName nvarchar(100) not null,
        EmailId nvarchar(200) not null,
        CategoryName nvarchar(100) null,
        SubCategory nvarchar(100) null,
        DesignName nvarchar(150) null,
        RequestedColor nvarchar(50) not null,
        Quantity int not null,
        UnitPrice decimal(18,2) not null,
        TotalCost decimal(18,2) not null,
        Status nvarchar(80) not null,
        KnownAvailable bit not null default(0),
        AdminRemark nvarchar(300) null,
        CreatedOn datetime not null default(getdate()),
        ReviewedOn datetime null,
        PaidOn datetime null
    )
end";

            SqlCommand cmd = new SqlCommand(ddl, con);
            cmd.ExecuteNonQuery();
        }
    }

    public static string CreateRandomPassword(int PasswordLength)
    {
        string _allowedChars = "0123456789";
        Random randNum = new Random();
        char[] chars = new char[PasswordLength];
        int allowedCharCount = _allowedChars.Length;
        for (int i = 0; i < PasswordLength; i++)
        {
            chars[i] = _allowedChars[(int)((_allowedChars.Length) * randNum.NextDouble())];
        }
        return new string(chars);
    }
    protected void Button3_Click(object sender, EventArgs e)
    {
        Session["kk"] = CreateRandomPassword(5);
        MailMessage mailMessage = new MailMessage(new MailAddress("noreplymailing22@gmail.com"), new MailAddress(Session["emailid"].ToString()));//Toaddress
        mailMessage.Subject = "Check Your Otp For Ur Purchasing Item"+TextBox2.Text;
        mailMessage.IsBodyHtml = true;
        mailMessage.Body = "Otp Is:" + Session["kk"].ToString();
          System.Net.NetworkCredential networkCredentials = new System.Net.NetworkCredential("noreplymailing22@gmail.com", "ipudbyifzmcsjyhk");

        SmtpClient smtpClient = new SmtpClient();
        smtpClient.EnableSsl = true;
        smtpClient.UseDefaultCredentials = false;
        smtpClient.Credentials = networkCredentials;
        smtpClient.Host = "smtp.gmail.com";
        smtpClient.Port = 587;

        smtpClient.Send(mailMessage);
        Response.Write("<script>alert('Check Ur mail')</script>");


    }
}

