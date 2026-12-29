using System;
using System.Data;
using System.Data.SqlClient;
using System.Net;
using System.Net.Mail;
using System.Text;
using System.Web.UI;
using System.Web.UI.WebControls;
using rumor;
public partial class Adminvieworder : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        EnsureCustomColorRequestTable();

        if (Request.QueryString["id"] != null)
        {
            ProcessDeliveredAction(Request.QueryString["id"]);
            return;
        }

        if (Request.QueryString["crid"] != null && Request.QueryString["caction"] != null)
        {
            ProcessColorAvailabilityAction(Request.QueryString["crid"], Request.QueryString["caction"]);
            return;
        }

        if (!IsPostBack)
        {
            BindOrders();
            BindColorRequests();
        }
    }

    private void ProcessDeliveredAction(string rawId)
    {
        int orderId;
        if (!int.TryParse(rawId, out orderId))
        {
            Response.Write("<script>alert('Invalid order id');window.location='Adminvieworder.aspx';</script>");
            return;
        }

        bool updated;
        bool mailSent;
        string reason;
        MarkDeliveredAndNotify(orderId, out updated, out mailSent, out reason);

        if (!updated)
        {
            string msg = string.IsNullOrWhiteSpace(reason) ? "Order update failed" : reason;
            Response.Write("<script>alert('" + EscapeJs(msg) + "');window.location='Adminvieworder.aspx';</script>");
            return;
        }

        string okMsg = mailSent
            ? "Delivered status updated and email sent successfully"
            : "Delivered status updated, but email could not be sent";
        Response.Write("<script>alert('" + EscapeJs(okMsg) + "');window.location='Adminvieworder.aspx';</script>");
    }

    private void BindOrders()
    {
        using (SqlConnection conn = new Class1().connect())
        {
            string sql = "select * from mrm_Purchasedetails2 order by id desc";

            SqlCommand cmd = new SqlCommand(sql, conn);
            SqlDataAdapter da = new SqlDataAdapter(cmd);
            DataSet ds = new DataSet();
            da.Fill(ds);
            GridView1.DataSource = ds;
            GridView1.DataBind();
        }
    }

    private void BindColorRequests()
    {
        using (SqlConnection conn = new Class1().connect())
        {
            string sql = "select Id,UserName,CategoryName,SubCategory,RequestedColor,Quantity,TotalCost,case when KnownAvailable=1 then 'Yes' else 'No' end as KnownAvailable,Status from mrm_customcolorrequest order by Id desc";
            SqlCommand cmd = new SqlCommand(sql, conn);
            SqlDataAdapter da = new SqlDataAdapter(cmd);
            DataSet ds = new DataSet();
            da.Fill(ds);
            GridViewColorRequests.DataSource = ds;
            GridViewColorRequests.DataBind();
        }
    }

    private void ProcessColorAvailabilityAction(string rawId, string action)
    {
        int requestId;
        if (!int.TryParse(rawId, out requestId))
        {
            Response.Write("<script>alert('Invalid color request id');window.location='Adminvieworder.aspx';</script>");
            return;
        }

        bool isApprove = string.Equals(action, "approve", StringComparison.OrdinalIgnoreCase);
        bool isReject = string.Equals(action, "reject", StringComparison.OrdinalIgnoreCase);
        if (!isApprove && !isReject)
        {
            Response.Write("<script>alert('Invalid action');window.location='Adminvieworder.aspx';</script>");
            return;
        }

        bool updated;
        bool mailSent;
        string message;
        UpdateColorRequestAndNotify(requestId, isApprove, out updated, out mailSent, out message);

        if (!updated)
        {
            Response.Write("<script>alert('" + EscapeJs(message) + "');window.location='Adminvieworder.aspx';</script>");
            return;
        }

        string ok = isApprove
            ? "Custom color request marked Available"
            : "Custom color request marked Not Available";
        if (!mailSent)
        {
            ok += " (mail failed)";
        }

        Response.Write("<script>alert('" + EscapeJs(ok) + "');window.location='Adminvieworder.aspx';</script>");
    }

    private void UpdateColorRequestAndNotify(int requestId, bool isApprove, out bool updated, out bool mailSent, out string message)
    {
        updated = false;
        mailSent = false;
        message = string.Empty;

        string userName = string.Empty;
        string email = string.Empty;
        string color = string.Empty;
        string item = string.Empty;
        string status = string.Empty;

        using (SqlConnection con = new Class1().connect())
        {
            SqlCommand getReq = new SqlCommand("select top 1 * from mrm_customcolorrequest where Id=@id", con);
            getReq.Parameters.AddWithValue("@id", requestId);
            SqlDataReader dr = getReq.ExecuteReader();
            if (!dr.Read())
            {
                dr.Close();
                message = "Custom color request not found";
                return;
            }

            userName = Convert.ToString(dr["UserName"]);
            email = Convert.ToString(dr["EmailId"]);
            color = Convert.ToString(dr["RequestedColor"]);
            item = Convert.ToString(dr["SubCategory"]);
            status = Convert.ToString(dr["Status"]);
            dr.Close();

            if (string.Equals(status, "Paid - Hold", StringComparison.OrdinalIgnoreCase))
            {
                message = "This request is already paid";
                return;
            }

            string newStatus = isApprove ? "Approved - Awaiting Payment" : "Not Available";
            string adminRemark = isApprove ? "Available" : "Not Available";
            SqlCommand update = new SqlCommand("update mrm_customcolorrequest set Status=@s, AdminRemark=@r, ReviewedOn=getdate() where Id=@id", con);
            update.Parameters.AddWithValue("@s", newStatus);
            update.Parameters.AddWithValue("@r", adminRemark);
            update.Parameters.AddWithValue("@id", requestId);
            updated = update.ExecuteNonQuery() > 0;

            if (!updated)
            {
                message = "Unable to update custom color request";
                return;
            }
        }

        if (string.IsNullOrWhiteSpace(email))
        {
            message = "Email is missing for selected request";
            return;
        }

        try
        {
            if (isApprove)
            {
                SendColorAvailableEmail(email, userName, item, color, requestId);
            }
            else
            {
                SendColorNotAvailableEmail(email, userName, item, color);
            }

            mailSent = true;
        }
        catch (Exception ex)
        {
            message = "Mail send error: " + ex.Message;
        }
    }

    private void MarkDeliveredAndNotify(int orderId, out bool updated, out bool mailSent, out string reason)
    {
        updated = false;
        mailSent = false;
        reason = string.Empty;

        string userName = string.Empty;
        string itemName = string.Empty;
        string quantity = string.Empty;
        string price = string.Empty;
        string userMail = string.Empty;

        using (SqlConnection con = new Class1().connect())
        {
            SqlCommand getOrder = new SqlCommand("select top 1 * from mrm_Purchasedetails2 where id=@id", con);
            getOrder.Parameters.AddWithValue("@id", orderId);

            SqlDataReader orderReader = getOrder.ExecuteReader();
            if (!orderReader.Read())
            {
                reason = "Order not found";
                return;
            }

            userName = Convert.ToString(orderReader["username"]);
            itemName = Convert.ToString(orderReader["Itemname"]);
            quantity = Convert.ToString(orderReader["Quantity"]);
            price = Convert.ToString(orderReader["Totalcost"]);
            orderReader.Close();

            SqlCommand updateCmd = new SqlCommand("update mrm_Purchasedetails2 set status='Delivered' where id=@id", con);
            updateCmd.Parameters.AddWithValue("@id", orderId);
            updated = updateCmd.ExecuteNonQuery() > 0;

            if (!updated)
            {
                reason = "Unable to update delivery status";
                return;
            }

            SqlCommand getMail = new SqlCommand("select top 1 Emailid from mrm_userreg where lower(ltrim(rtrim(Username)))=lower(@u)", con);
            getMail.Parameters.AddWithValue("@u", (userName ?? string.Empty).Trim());
            object emailObj = getMail.ExecuteScalar();
            if (emailObj != null)
            {
                userMail = Convert.ToString(emailObj);
            }
        }

        if (string.IsNullOrWhiteSpace(userMail))
        {
            reason = "Registered email not found for this user";
            return;
        }

        try
        {
            SendDeliveredEmail(userMail, userName, itemName, quantity, price);
            mailSent = true;
        }
        catch (Exception ex)
        {
            reason = "Mail send error: " + ex.Message;
        }
    }

    private void SendDeliveredEmail(string toEmail, string userName, string itemName, string quantity, string price)
    {
        MailMessage mailMessage = new MailMessage(new MailAddress("noreplymailing22@gmail.com"), new MailAddress(toEmail));
        mailMessage.Subject = "Your Paint Order Delivered Successfully - MRM PAINT APP";
        mailMessage.IsBodyHtml = true;

        StringBuilder body = new StringBuilder();
        body.Append("Dear ").Append(string.IsNullOrWhiteSpace(userName) ? "User" : userName).Append(",<br/><br/>");
        body.Append("Your order has been delivered successfully.<br/><br/>");
        body.Append("<b>Paint Bottle:</b> ").Append(string.IsNullOrWhiteSpace(itemName) ? "N/A" : itemName).Append("<br/>");
        body.Append("<b>Price:</b> Rs. ").Append(string.IsNullOrWhiteSpace(price) ? "0" : price).Append("<br/>");
        body.Append("<b>Count:</b> ").Append(string.IsNullOrWhiteSpace(quantity) ? "0" : quantity).Append("<br/><br/>");
        body.Append("Thank you for shopping with MRM PAINT APP.<br/>");
        body.Append("Regards,<br/>MRM PAINT APP Team");
        mailMessage.Body = body.ToString();

        NetworkCredential networkCredentials = new NetworkCredential("noreplymailing22@gmail.com", "ipudbyifzmcsjyhk");
        SmtpClient smtpClient = new SmtpClient();
        smtpClient.EnableSsl = true;
        smtpClient.UseDefaultCredentials = false;
        smtpClient.Credentials = networkCredentials;
        smtpClient.Host = "smtp.gmail.com";
        smtpClient.Port = 587;
        smtpClient.Send(mailMessage);
    }

    private string EscapeJs(string input)
    {
        return (input ?? string.Empty).Replace("\\", "\\\\").Replace("'", "\\'");
    }

    private void SendColorAvailableEmail(string toEmail, string userName, string itemName, string color, int requestId)
    {
        string paymentLink = "http://localhost:54760/MRMPAINT/Add%20To%20Cart.aspx?colorReqId=" + requestId;

        MailMessage mailMessage = new MailMessage(new MailAddress("noreplymailing22@gmail.com"), new MailAddress(toEmail));
        mailMessage.Subject = "Custom Color Available - Complete Payment - MRM PAINT APP";
        mailMessage.IsBodyHtml = true;

        StringBuilder body = new StringBuilder();
        body.Append("Hello ").Append(string.IsNullOrWhiteSpace(userName) ? "User" : userName).Append(",<br/><br/>");
        body.Append("Your custom color request has been approved by admin.<br/>");
        body.Append("<b>Item:</b> ").Append(string.IsNullOrWhiteSpace(itemName) ? "N/A" : itemName).Append("<br/>");
        body.Append("<b>Requested Color:</b> ").Append(string.IsNullOrWhiteSpace(color) ? "N/A" : color).Append("<br/><br/>");
        body.Append("Please complete payment using this link:<br/>");
        body.Append("<a href='").Append(paymentLink).Append("'>Pay Custom Color Bill</a><br/><br/>");
        body.Append("After payment, order status will move to <b>Hold</b> for processing.<br/><br/>");
        body.Append("Regards,<br/>MRM PAINT APP Team");
        mailMessage.Body = body.ToString();

        NetworkCredential networkCredentials = new NetworkCredential("noreplymailing22@gmail.com", "ipudbyifzmcsjyhk");
        SmtpClient smtpClient = new SmtpClient();
        smtpClient.EnableSsl = true;
        smtpClient.UseDefaultCredentials = false;
        smtpClient.Credentials = networkCredentials;
        smtpClient.Host = "smtp.gmail.com";
        smtpClient.Port = 587;
        smtpClient.Send(mailMessage);
    }

    private void SendColorNotAvailableEmail(string toEmail, string userName, string itemName, string color)
    {
        MailMessage mailMessage = new MailMessage(new MailAddress("noreplymailing22@gmail.com"), new MailAddress(toEmail));
        mailMessage.Subject = "Custom Color Not Available - MRM PAINT APP";
        mailMessage.IsBodyHtml = true;

        StringBuilder body = new StringBuilder();
        body.Append("Hello ").Append(string.IsNullOrWhiteSpace(userName) ? "User" : userName).Append(",<br/><br/>");
        body.Append("Your custom color request is currently not available.<br/>");
        body.Append("<b>Item:</b> ").Append(string.IsNullOrWhiteSpace(itemName) ? "N/A" : itemName).Append("<br/>");
        body.Append("<b>Requested Color:</b> ").Append(string.IsNullOrWhiteSpace(color) ? "N/A" : color).Append("<br/><br/>");
        body.Append("Please try a different color or create a new request.<br/><br/>");
        body.Append("Regards,<br/>MRM PAINT APP Team");
        mailMessage.Body = body.ToString();

        NetworkCredential networkCredentials = new NetworkCredential("noreplymailing22@gmail.com", "ipudbyifzmcsjyhk");
        SmtpClient smtpClient = new SmtpClient();
        smtpClient.EnableSsl = true;
        smtpClient.UseDefaultCredentials = false;
        smtpClient.Credentials = networkCredentials;
        smtpClient.Host = "smtp.gmail.com";
        smtpClient.Port = 587;
        smtpClient.Send(mailMessage);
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

    protected void GridView1_PageIndexChanging(object sender, GridViewPageEventArgs e)
    {
        GridView1.PageIndex = e.NewPageIndex;
        BindOrders();
    }

    protected void GridView1_SelectedIndexChanged(object sender, EventArgs e)
    {

    }

    protected void GridViewColorRequests_PageIndexChanging(object sender, GridViewPageEventArgs e)
    {
        GridViewColorRequests.PageIndex = e.NewPageIndex;
        BindColorRequests();
    }
}
