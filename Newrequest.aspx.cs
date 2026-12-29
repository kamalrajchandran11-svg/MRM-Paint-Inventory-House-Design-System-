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
using System.Globalization;
using System.IO;
using rumor;
public partial class Newrequest : System.Web.UI.Page
{
    private int AiVariationIndex
    {
        get
        {
            object obj = ViewState["AiVariationIndex"];
            return obj == null ? 0 : Convert.ToInt32(obj, CultureInfo.InvariantCulture);
        }
        set
        {
            ViewState["AiVariationIndex"] = value;
        }
    }

    private string AiBaseColorSeed
    {
        get
        {
            object obj = ViewState["AiBaseColorSeed"];
            return obj == null ? string.Empty : obj.ToString();
        }
        set
        {
            ViewState["AiBaseColorSeed"] = value;
        }
    }

    protected void Page_Load(object sender, EventArgs e)
    {
       
    }
    protected void Button1_Click(object sender, EventArgs e)
    {
       
        
    }
    protected void Button2_Click(object sender, EventArgs e)
    {
        //Class1 getcon = new Class1();
        //SqlConnection con = getcon.connect();
        //SqlCommand cmd = new SqlCommand("Insert into newrequest values('" + Session["username"].ToString() + "','" + RadioButtonList1.SelectedItem.Text + "','" + RadioButtonList2.SelectedItem.Text + "','" + Session["url"].ToString() + "','" + DateTime.Now.ToString() + "','waiting','"+Session["emailid"].ToString()+"')", con);
        //cmd.ExecuteNonQuery();
        //Response.Write("<script>alert('Your Design Request Sent Successfully')</script>");

    }
    protected void View_Click(object sender, EventArgs e)
    {
        if (!FileUpload1.HasFile)
        {
            Response.Write("<script>alert('Please choose an image first.');</script>");
            return;
        }

        string savedName = SaveSampleImage(FileUpload1);
        if (string.IsNullOrWhiteSpace(savedName))
        {
            Response.Write("<script>alert('Only image files are allowed (jpg, jpeg, png, bmp).');</script>");
            return;
        }

        Image1.ImageUrl = "./sampledesign/" + savedName;
        Session["filename"] = savedName;

    }
    protected void Button1_Click1(object sender, EventArgs e)
    {
        string userName = Session["username"] != null ? Session["username"].ToString() : string.Empty;
        string emailId = Session["emailid"] != null ? Session["emailid"].ToString() : string.Empty;

        if (string.IsNullOrWhiteSpace(userName) || string.IsNullOrWhiteSpace(emailId))
        {
            Response.Write("<script>alert('Session expired. Please login again.');window.location='Userlogin.aspx';</script>");
            return;
        }

        if (RadioButtonList1.SelectedItem == null)
        {
            Response.Write("<script>alert('Please select color count before sending request.');</script>");
            return;
        }

        string selectedCount = RadioButtonList1.SelectedItem.Text;
        string fileName = Session["filename"] != null ? Session["filename"].ToString() : string.Empty;

        if (string.IsNullOrWhiteSpace(fileName) && FileUpload1.HasFile)
        {
            fileName = SaveSampleImage(FileUpload1);
            Session["filename"] = fileName;
        }

        string savedFilePath = string.IsNullOrWhiteSpace(fileName)
            ? string.Empty
            : Path.Combine(Server.MapPath("sampledesign"), fileName);

        if ((!string.IsNullOrWhiteSpace(fileName) && !File.Exists(savedFilePath)) && FileUpload1.HasFile)
        {
            fileName = SaveSampleImage(FileUpload1);
            Session["filename"] = fileName;
            savedFilePath = string.IsNullOrWhiteSpace(fileName)
                ? string.Empty
                : Path.Combine(Server.MapPath("sampledesign"), fileName);
        }

        if (string.IsNullOrWhiteSpace(fileName) || !File.Exists(savedFilePath))
        {
            Response.Write("<script>alert('Please upload image and click View before sending request.');</script>");
            return;
        }

        Class1 getcon = new Class1();
        SqlConnection con = getcon.connect();
        SqlCommand cmd = new SqlCommand("Insert into mrm_newrequest values('" + userName + "','" + fileName + "','" + selectedCount + "','" + TextBox1.Text + "','" + TextBox2.Text + "','" + TextBox3.Text + "','" + TextBox4.Text + "','" + DateTime.Now.ToString() + "','waiting','null','null','" + emailId + "')", con);
        cmd.ExecuteNonQuery();
        Response.Write("<script>alert('Your Design Request Sent Successfully')</script>");

    }

    private string SaveSampleImage(FileUpload upload)
    {
        if (upload == null || !upload.HasFile)
        {
            return string.Empty;
        }

        string ext = Path.GetExtension(upload.FileName);
        if (string.IsNullOrWhiteSpace(ext))
        {
            return string.Empty;
        }

        string lowerExt = ext.ToLowerInvariant();
        if (lowerExt != ".jpg" && lowerExt != ".jpeg" && lowerExt != ".png" && lowerExt != ".bmp")
        {
            return string.Empty;
        }

        string uniqueName = string.Format(
            CultureInfo.InvariantCulture,
            "REQ_{0}_{1}{2}",
            DateTime.Now.ToString("yyyyMMddHHmmss", CultureInfo.InvariantCulture),
            Guid.NewGuid().ToString("N").Substring(0, 8),
            lowerExt);

        string folder = Server.MapPath("sampledesign");
        if (!Directory.Exists(folder))
        {
            Directory.CreateDirectory(folder);
        }

        string fullPath = Path.Combine(folder, uniqueName);
        upload.SaveAs(fullPath);
        return uniqueName;
    }
    protected void RadioButtonList1_SelectedIndexChanged(object sender, EventArgs e)
    {
        if (RadioButtonList1.SelectedItem.Text == "1")
        {
            TextBox2.Enabled = false;
            TextBox3.Enabled = false;
            TextBox4.Enabled = false;
           
        }

        if (RadioButtonList1.SelectedItem.Text == "2")
        {
            TextBox1.Enabled = true;
            TextBox2.Enabled = true;
            TextBox3.Enabled = false;
            TextBox4.Enabled = false;
           

        }
        if (RadioButtonList1.SelectedItem.Text == "3")
        {
            TextBox1.Enabled = true;
            TextBox2.Enabled = true;
            TextBox3.Enabled = true;
            TextBox4.Enabled = false;
          

        }
        if (RadioButtonList1.SelectedItem.Text == "4")
        {
            TextBox1.Enabled = true;
            TextBox2.Enabled = true;
            TextBox3.Enabled = true;
            TextBox4.Enabled = true;

        }

    }
    protected void Button2_Click1(object sender, EventArgs e)
    {
        Response.Redirect("Default7.aspx");

    }

    protected void ButtonAIRecommend_Click(object sender, EventArgs e)
    {
        AiVariationIndex = 0;
        string userBase = TextBox1.Text.Trim();
        AiBaseColorSeed = string.IsNullOrWhiteSpace(userBase) ? "Warm White" : userBase;
        ApplySmartRecommendation(AiVariationIndex, AiBaseColorSeed);
    }

    protected void ButtonAINext_Click(object sender, EventArgs e)
    {
        AiVariationIndex = AiVariationIndex + 1;
        string forcedBase = GetForcedNextBaseColor(AiVariationIndex);
        ApplySmartRecommendation(AiVariationIndex, forcedBase);
    }

    private void ApplySmartRecommendation(int variationIndex, string requestedBaseColor)
    {
        string baseColor = string.IsNullOrWhiteSpace(requestedBaseColor) ? TextBox1.Text.Trim() : requestedBaseColor;
        if (string.IsNullOrWhiteSpace(baseColor))
        {
            baseColor = "Warm White";
        }

        string colorCountRaw = RadioButtonList1.SelectedValue;
        int colorCount = 3;
        int.TryParse(colorCountRaw, NumberStyles.Integer, CultureInfo.InvariantCulture, out colorCount);
        if (colorCount < 1 || colorCount > 4)
        {
            colorCount = 3;
        }

        string imageName = Session["filename"] != null ? Session["filename"].ToString() : string.Empty;
        SmartColorRecommendationService service = new SmartColorRecommendationService();
        string imageToneHex = string.Empty;
        if (!string.IsNullOrWhiteSpace(imageName))
        {
            string path = Server.MapPath("sampledesign") + "\\" + imageName;
            imageToneHex = service.TryGetImageToneHex(path);
        }

        SmartColorRecommendationResult result = service.GetRecommendation(baseColor, colorCount, imageName, imageToneHex, variationIndex);

        LabelAIPrimary.Text = result.PrimaryColor + " (" + result.PrimaryHex + ")";
        LabelAISecondary.Text = result.SecondaryColor + " (" + result.SecondaryHex + ")";
        LabelAIAccent.Text = result.AccentColor + " (" + result.AccentHex + ")";
        LabelAIFourth.Text = result.FourthColor + " (" + result.FourthHex + ")";
        LabelAIReason.Text = result.Reason;

        ApplyColorToPicker(TextBox1, result.PrimaryHex);
        ApplyColorToPicker(TextBox2, result.SecondaryHex);
        ApplyColorToPicker(TextBox3, result.AccentHex);
        ApplyColorToPicker(TextBox4, result.FourthHex);

        ApplyColorToSwatch(PanelAISwatch1, LabelAISwatch1, "PRIMARY", result.PrimaryHex);
        ApplyColorToSwatch(PanelAISwatch2, LabelAISwatch2, "SECONDARY", result.SecondaryHex);
        ApplyColorToSwatch(PanelAISwatch3, LabelAISwatch3, "ACCENT", result.AccentHex);
        ApplyColorToSwatch(PanelAISwatch4, LabelAISwatch4, "FOURTH", result.FourthHex);

        bool usedFallback = result.UsedFallback;
        string statusText;
        if (usedFallback)
        {
            if (result.MissingApiKey)
            {
                statusText = "API key is missing. Set GEMINI_API_KEY or add App_Data/gemini_api_key.txt. Showing built-in smart recommendation.";
            }
            else
            {
                statusText = "Live AI could not be reached right now. Showing built-in smart recommendation.";
            }
        }
        else
        {
            string provider = string.IsNullOrWhiteSpace(result.ProviderUsed) ? "AI" : result.ProviderUsed;
            statusText = provider + " recommendation generated successfully. Click Change Recommendation for another palette.";
        }

        LabelAIStatus.Text = statusText;

        if (IsDebugMode())
        {
            string provider = string.IsNullOrWhiteSpace(result.ProviderUsed) ? "-" : result.ProviderUsed;
            string reason = string.IsNullOrWhiteSpace(result.FailureReason) ? "-" : MakeSafeStatusText(result.FailureReason);
            lblDebug.Visible = true;
            lblDebug.Text = "Fallback: " + result.UsedFallback
                + " | MissingKey: " + result.MissingApiKey
                + " | Reason: " + reason
                + " | Provider: " + provider;
        }
        else
        {
            lblDebug.Visible = false;
            lblDebug.Text = string.Empty;
        }
    }

    private bool IsDebugMode()
    {
        string query = Request.QueryString["debug"];
        return string.Equals(query, "1", StringComparison.OrdinalIgnoreCase)
            || string.Equals(query, "true", StringComparison.OrdinalIgnoreCase);
    }

    private string MakeSafeStatusText(string text)
    {
        if (string.IsNullOrWhiteSpace(text))
        {
            return string.Empty;
        }

        string compact = text.Replace("\r", " ").Replace("\n", " ").Trim();
        if (compact.Length > 180)
        {
            compact = compact.Substring(0, 180);
        }

        return compact.Replace("<", "[").Replace(">", "]");
    }

    private string GetForcedNextBaseColor(int variationIndex)
    {
        string[] baseCycle = new string[]
        {
            "Green",
            "Pink",
            "Blue",
            "Beige",
            "Purple",
            "Terracotta"
        };

        int index = Math.Abs(variationIndex) % baseCycle.Length;
        string forced = baseCycle[index];

        if (!string.IsNullOrWhiteSpace(AiBaseColorSeed)
            && forced.Equals(AiBaseColorSeed, StringComparison.OrdinalIgnoreCase))
        {
            index = (index + 1) % baseCycle.Length;
            forced = baseCycle[index];
        }

        return forced;
    }

    private void ApplyColorToPicker(TextBox textBox, string hex)
    {
        string normalized = NormalizeHex(hex);
        if (string.IsNullOrEmpty(normalized))
        {
            return;
        }

        textBox.Text = normalized.Substring(1);
        textBox.Style["background-color"] = normalized;
        textBox.Style["color"] = GetReadableTextColor(normalized);
        textBox.Style["font-weight"] = "700";
        textBox.Style["border"] = "2px solid " + normalized;
        textBox.Style["box-shadow"] = "0 0 0 2px rgba(0,0,0,0.04) inset";
    }

    private void ApplyColorToSwatch(Panel panel, Label label, string name, string hex)
    {
        string normalized = NormalizeHex(hex);
        if (string.IsNullOrEmpty(normalized))
        {
            panel.Style["background-color"] = "#f2f2f2";
            panel.Style["color"] = "#444444";
            label.Text = name;
            return;
        }

        panel.Style["background-color"] = normalized;
        panel.Style["color"] = GetReadableTextColor(normalized);
        panel.Style["border-color"] = normalized;
        label.Text = name + " " + normalized;
    }

    private string NormalizeHex(string hex)
    {
        if (string.IsNullOrWhiteSpace(hex))
        {
            return string.Empty;
        }

        string value = hex.Trim();
        if (!value.StartsWith("#"))
        {
            value = "#" + value;
        }

        if (value.Length != 7)
        {
            return string.Empty;
        }

        for (int i = 1; i < value.Length; i++)
        {
            if (!Uri.IsHexDigit(value[i]))
            {
                return string.Empty;
            }
        }

        return value;
    }

    private string GetReadableTextColor(string normalizedHex)
    {
        if (string.IsNullOrEmpty(normalizedHex) || normalizedHex.Length != 7)
        {
            return "#222222";
        }

        int red = int.Parse(normalizedHex.Substring(1, 2), NumberStyles.HexNumber, CultureInfo.InvariantCulture);
        int green = int.Parse(normalizedHex.Substring(3, 2), NumberStyles.HexNumber, CultureInfo.InvariantCulture);
        int blue = int.Parse(normalizedHex.Substring(5, 2), NumberStyles.HexNumber, CultureInfo.InvariantCulture);

        double luminance = (0.299 * red) + (0.587 * green) + (0.114 * blue);
        return luminance > 160 ? "#222222" : "#ffffff";
    }
}
