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
using System.Globalization;
using System.Data;
using System.Threading;
using rumor;
public partial class adminviewreq1 : System.Web.UI.Page
{
    private int CurrentRequestId
    {
        get
        {
            object value = ViewState["CurrentRequestId"];
            return value == null ? 0 : Convert.ToInt32(value);
        }
        set
        {
            ViewState["CurrentRequestId"] = value;
        }
    }

    protected void Page_Load(object sender, EventArgs e)
    {
        if(!IsPostBack)
        {

            accept();
        }
    }

    public void accept()
    {
        int requestId;
        if (!int.TryParse(Convert.ToString(Request.QueryString["id"]), out requestId))
        {
            Response.Write("<script>alert('Invalid request id.');window.location='Adminviewnewrequest.aspx';</script>");
            return;
        }

        using (SqlConnection con1 = new Class1().connect())
        using (SqlCommand cmd11 = new SqlCommand("select * from mrm_newrequest where id=@id", con1))
        {
            cmd11.Parameters.AddWithValue("@id", requestId);
            using (SqlDataReader dr = cmd11.ExecuteReader())
            {
                if (!dr.Read())
                {
                    Response.Write("<script>alert('Request not found.');window.location='Adminviewnewrequest.aspx';</script>");
                    return;
                }

                Image1.ImageUrl = "./sampledesign/" + dr["sampleimage"].ToString();

                Label3.Text = dr["countingcolors"].ToString();
                //Panel1.BackColor= Color   dr["firstcolor"].ToString();

                ApplyRequestedColor(TextBox2, dr["firstcolor"].ToString());
                ApplyRequestedColor(TextBox3, dr["secondcolor"].ToString());
                ApplyRequestedColor(TextBox4, dr["thirdcolor"].ToString());
                ApplyRequestedColor(TextBox5, dr["fourthcolor"].ToString());

                ApplyRequestedSwatch(PanelReqColor1, LabelReqColor1, "COLOR 1", dr["firstcolor"].ToString());
                ApplyRequestedSwatch(PanelReqColor2, LabelReqColor2, "COLOR 2", dr["secondcolor"].ToString());
                ApplyRequestedSwatch(PanelReqColor3, LabelReqColor3, "COLOR 3", dr["thirdcolor"].ToString());
                ApplyRequestedSwatch(PanelReqColor4, LabelReqColor4, "COLOR 4", dr["fourthcolor"].ToString());
                Label4.Text= dr["dateofrequest"].ToString();

                Session["EmailId"] = dr["emailid"].ToString();
                Session["ReqUserName"] = dr["username"].ToString();
                //Session["EmailId"] = dr["thirdcolor"].ToString();
                //Session["EmailId"] = dr["fourthcolor"].ToString();
                //Session["EmailId"] = dr["dateofrequest"].ToString();
                CurrentRequestId = requestId;

            }
        }
    }

    protected void Button1_Click1(object sender, EventArgs e)
    {
        try
        {
            string logFilePath = ResolveLogPath();
            int requestId;
            if (!TryResolveRequestId(out requestId))
            {
                Response.Write("<script>alert('Invalid request id.');window.location='Adminviewnewrequest.aspx';</script>");
                return;
            }

            if (!FileUpload1.HasFile)
            {
                Response.Write("<script>alert('Please choose an image before updating.');</script>");
                return;
            }

            string extension = Path.GetExtension(FileUpload1.FileName).ToLowerInvariant();
            string[] allowedExtensions = new string[] { ".jpg", ".jpeg", ".png", ".gif", ".bmp", ".webp", ".jfif" };
            if (!allowedExtensions.Contains(extension))
            {
                Response.Write("<script>alert('Only image files are allowed (jpg, jpeg, png, gif, bmp, webp, jfif).');</script>");
                return;
            }

            const int maxUploadBytes = 10 * 1024 * 1024;
            if (FileUpload1.PostedFile.ContentLength > maxUploadBytes)
            {
                Response.Write("<script>alert('Image is too large. Please upload up to 10 MB.');</script>");
                return;
            }

            decimal parsedRate;
            string rateText = TextBox1.Text == null ? string.Empty : TextBox1.Text.Trim();
            if (!decimal.TryParse(rateText, NumberStyles.Any, CultureInfo.InvariantCulture, out parsedRate)
                && !decimal.TryParse(rateText, NumberStyles.Any, CultureInfo.CurrentCulture, out parsedRate))
            {
                Response.Write("<script>alert('Please enter valid painting rate.');</script>");
                return;
            }

            string fileName = Guid.NewGuid().ToString("N") + extension;
            string uploadFolder = Server.MapPath("~/acceptfiles");
            if (!Directory.Exists(uploadFolder))
            {
                Directory.CreateDirectory(uploadFolder);
            }

            AppendErrorLine(logFilePath,
                DateTime.Now.ToString("yyyy-MM-dd HH:mm:ss", CultureInfo.InvariantCulture)
                + " | FILE | uploadFolder=" + uploadFolder);

            string savedFilePath = Path.Combine(uploadFolder, fileName);
            FileUpload1.SaveAs(savedFilePath);

            if (!File.Exists(savedFilePath))
            {
                Response.Write("<script>alert('File save failed. Check server folder permission.');</script>");
                return;
            }

            int rowsAffected;
            using (SqlConnection con = new Class1().connect())
            using (SqlCommand cmd = new SqlCommand("update mrm_newrequest set status=@status, replyimage=@replyimage, paintingrate=@paintingrate where id=@id", con))
            {
                cmd.Parameters.Add("@status", SqlDbType.VarChar).Value = "accept";
                cmd.Parameters.Add("@replyimage", SqlDbType.VarChar).Value = fileName;
                cmd.Parameters.Add("@paintingrate", SqlDbType.VarChar).Value = parsedRate.ToString(CultureInfo.InvariantCulture);
                cmd.Parameters.Add("@id", SqlDbType.Int).Value = requestId;
                cmd.CommandTimeout = 60;

                AppendErrorLine(logFilePath,
                    DateTime.Now.ToString("yyyy-MM-dd HH:mm:ss", CultureInfo.InvariantCulture)
                    + " | DB | About to update requestId=" + requestId.ToString(CultureInfo.InvariantCulture));

                rowsAffected = cmd.ExecuteNonQuery();

                AppendErrorLine(logFilePath,
                    DateTime.Now.ToString("yyyy-MM-dd HH:mm:ss", CultureInfo.InvariantCulture)
                    + " | DB | Rows affected=" + rowsAffected.ToString(CultureInfo.InvariantCulture));
            }

            if (rowsAffected <= 0)
            {
                Response.Write("<script>alert('Update failed. Request id not found.');</script>");
                return;
            }

            string toEmailAddress = Convert.ToString(Session["EmailId"]);
            string userNameForMail = Session["ReqUserName"] != null ? Session["ReqUserName"].ToString() : "User";

            if (!string.IsNullOrWhiteSpace(toEmailAddress))
            {
                QueueAcceptanceMail(requestId, parsedRate, userNameForMail, toEmailAddress, savedFilePath, fileName, logFilePath);
            }

            Response.Redirect("Adminviewnewrequest.aspx", false);
            Context.ApplicationInstance.CompleteRequest();
            return;
        }
        catch (Exception ex)
        {
            LogAdminRequestError(ex);
            Response.Write("<script>alert('Update failed: " + EscapeForAlert(ex.Message) + "');</script>");
        }
    }

    private void QueueAcceptanceMail(int requestId, decimal parsedRate, string userName, string toEmail, string savedFilePath, string replyImageFileName, string logFilePath)
    {
        Thread mailThread = new Thread(() =>
        {
            try
            {
                SendAcceptanceMail(requestId, parsedRate, userName, toEmail, savedFilePath, replyImageFileName, logFilePath);
            }
            catch (Exception ex)
            {
                AppendErrorLine(logFilePath,
                    DateTime.Now.ToString("yyyy-MM-dd HH:mm:ss", CultureInfo.InvariantCulture)
                    + " | MAIL-BG | " + ex.GetType().FullName + " | " + ex.Message);
            }
        });

        mailThread.IsBackground = true;
        mailThread.Start();
    }

    private bool SendAcceptanceMail(int requestId, decimal parsedRate, string userName, string toEmail, string savedFilePath, string replyImageFileName, string logFilePath)
    {
        try
        {
            using (MailMessage mailMessage = new MailMessage(new MailAddress("noreplymailing22@gmail.com"), new MailAddress(toEmail)))
            {
                mailMessage.Subject = "Your Design Request Has Been Accepted - MRM PAINT APP";
                mailMessage.IsBodyHtml = true;
                mailMessage.Body = "Hello " + userName + ",<br/><br/>"
                    + "Your new design request has been accepted by our admin team.<br/><br/>"
                    + "<b>Request ID:</b> " + requestId.ToString() + "<br/>"
                    + "<b>Status:</b> Accepted<br/>"
                    + "<b>Price Details:</b> Rs. " + parsedRate.ToString(CultureInfo.InvariantCulture) + "<br/><br/>"
                    + "Updated design image file: <b>" + replyImageFileName + "</b><br/>"
                    + "You can also check the same from your user account in <b>View Status</b> page.<br/><br/>"
                    + "Thank you,<br/>MRM PAINT APP Team";

                bool attachFileToMail = false;
                if (File.Exists(savedFilePath))
                {
                    FileInfo fileInfo = new FileInfo(savedFilePath);
                    attachFileToMail = fileInfo.Length <= (2 * 1024 * 1024);
                }

                if (attachFileToMail)
                {
                    mailMessage.Attachments.Add(new Attachment(savedFilePath));
                }

                System.Net.NetworkCredential networkCredentials = new System.Net.NetworkCredential("noreplymailing22@gmail.com", "ipudbyifzmcsjyhk");
                using (SmtpClient smtpClient = new SmtpClient())
                {
                    smtpClient.EnableSsl = true;
                    smtpClient.UseDefaultCredentials = false;
                    smtpClient.Credentials = networkCredentials;
                    smtpClient.Host = "smtp.gmail.com";
                    smtpClient.Port = 587;
                    smtpClient.DeliveryMethod = SmtpDeliveryMethod.Network;
                    smtpClient.Timeout = 20000;
                    smtpClient.Send(mailMessage);
                }
            }

            return true;
        }
        catch (Exception mailEx)
        {
            AppendErrorLine(logFilePath,
                DateTime.Now.ToString("yyyy-MM-dd HH:mm:ss", CultureInfo.InvariantCulture)
                + " | MAIL | " + mailEx.GetType().FullName + " | " + mailEx.Message);

            return false;
        }
    }

    private void AppendErrorLine(string logFilePath, string line)
    {
        try
        {
            if (string.IsNullOrWhiteSpace(logFilePath))
            {
                return;
            }

            string folder = Path.GetDirectoryName(logFilePath);
            if (!string.IsNullOrWhiteSpace(folder))
            {
                Directory.CreateDirectory(folder);
            }

            File.AppendAllText(logFilePath, line + Environment.NewLine);
        }
        catch
        {
        }
    }

    private void LogAdminRequestError(Exception ex)
    {
        try
        {
            string logFile = ResolveLogPath();
            string line = DateTime.Now.ToString("yyyy-MM-dd HH:mm:ss", CultureInfo.InvariantCulture)
                + " | " + ex.GetType().FullName + " | " + ex.Message
                + " | requestId=" + Convert.ToString(Request.QueryString["id"], CultureInfo.InvariantCulture)
                + " | hasFile=" + FileUpload1.HasFile.ToString()
                + " | contentLength=" + (FileUpload1.PostedFile != null ? FileUpload1.PostedFile.ContentLength.ToString(CultureInfo.InvariantCulture) : "0")
                + Environment.NewLine;
            File.AppendAllText(logFile, line);
        }
        catch
        {
        }
    }

    private string ResolveLogPath()
    {
        try
        {
            string appDataPath = Server.MapPath("~/App_Data/adminviewreq1_error.log");
            string appDataFolder = Path.GetDirectoryName(appDataPath);
            if (!string.IsNullOrWhiteSpace(appDataFolder))
            {
                Directory.CreateDirectory(appDataFolder);
            }

            return appDataPath;
        }
        catch
        {
            string fallbackFolder = Server.MapPath("~/acceptfiles");
            Directory.CreateDirectory(fallbackFolder);
            return Path.Combine(fallbackFolder, "adminviewreq1_error.log");
        }
    }

    private bool TryResolveRequestId(out int requestId)
    {
        if (int.TryParse(Convert.ToString(Request.QueryString["id"]), out requestId))
        {
            CurrentRequestId = requestId;
            return true;
        }

        if (CurrentRequestId > 0)
        {
            requestId = CurrentRequestId;
            return true;
        }

        requestId = 0;
        return false;
    }

    private string EscapeForAlert(string value)
    {
        if (string.IsNullOrEmpty(value))
        {
            return string.Empty;
        }

        return value.Replace("\\", "\\\\").Replace("'", "\\'").Replace("\r", string.Empty).Replace("\n", "\\n");
    }

    private void ApplyRequestedColor(TextBox box, string rawValue)
    {
        string normalized = NormalizeHex(rawValue);
        if (string.IsNullOrEmpty(normalized))
        {
            box.Text = rawValue;
            box.Style["background-color"] = "#f5f5f5";
            box.Style["color"] = "#333333";
            return;
        }

        box.Text = normalized;
        box.Style["background-color"] = normalized;
        box.Style["color"] = GetReadableTextColor(normalized);
        box.Style["font-weight"] = "700";
        box.Style["border"] = "2px solid #2e2e2e";
        box.Style["box-shadow"] = "inset 0 0 0 1px rgba(255,255,255,0.45)";
    }

    private void ApplyRequestedSwatch(Panel panel, Label label, string caption, string rawValue)
    {
        string normalized = NormalizeHex(rawValue);
        if (string.IsNullOrEmpty(normalized))
        {
            panel.Style["background-color"] = "#f2f2f2";
            panel.Style["color"] = "#333333";
            panel.Style["border-color"] = "#333333";
            label.Text = caption + " N/A";
            return;
        }

        panel.Style["background-color"] = normalized;
        panel.Style["color"] = GetReadableTextColor(normalized);
        panel.Style["border-color"] = "#2e2e2e";
        label.Text = caption + " " + normalized;
    }

    private string NormalizeHex(string value)
    {
        if (string.IsNullOrWhiteSpace(value))
        {
            return string.Empty;
        }

        string hex = value.Trim();
        if (!hex.StartsWith("#"))
        {
            hex = "#" + hex;
        }

        if (hex.Length != 7)
        {
            return string.Empty;
        }

        for (int i = 1; i < hex.Length; i++)
        {
            if (!Uri.IsHexDigit(hex[i]))
            {
                return string.Empty;
            }
        }

        return hex.ToUpperInvariant();
    }

    private string GetReadableTextColor(string normalizedHex)
    {
        int red;
        int green;
        int blue;

        if (!int.TryParse(normalizedHex.Substring(1, 2), NumberStyles.HexNumber, CultureInfo.InvariantCulture, out red)
            || !int.TryParse(normalizedHex.Substring(3, 2), NumberStyles.HexNumber, CultureInfo.InvariantCulture, out green)
            || !int.TryParse(normalizedHex.Substring(5, 2), NumberStyles.HexNumber, CultureInfo.InvariantCulture, out blue))
        {
            return "#222222";
        }

        double luminance = (0.299 * red) + (0.587 * green) + (0.114 * blue);
        return luminance > 160 ? "#222222" : "#ffffff";
    }
}