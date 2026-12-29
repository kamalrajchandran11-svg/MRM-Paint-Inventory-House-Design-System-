using System;
using System.Collections;
using System.Configuration;
using System.Data;
using System.Collections.Generic;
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
using rumor;

public partial class Adddesign : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {

    }
    protected void Button1_Click(object sender, EventArgs e)
    {
        
    }
    protected void Button2_Click(object sender, EventArgs e)
    {
        DropDownList1.SelectedIndex = 0;
        DropDownList2.SelectedIndex = 0;
        TextBox1.Text = "";
        TextBox3.Text = "";

    }
    protected void Button1_Click1(object sender, EventArgs e)
    {
        string category = DropDownList1.SelectedValue != null ? DropDownList1.SelectedValue.Trim() : string.Empty;
        string subCategory = DropDownList2.SelectedValue != null ? DropDownList2.SelectedValue.Trim() : string.Empty;
        string paintName = TextBox1.Text != null ? TextBox1.Text.Trim() : string.Empty;
        string amountRaw = TextBox3.Text != null ? TextBox3.Text.Trim() : string.Empty;

        if (string.Equals(category, "Select", StringComparison.OrdinalIgnoreCase)
            || string.Equals(subCategory, "Select", StringComparison.OrdinalIgnoreCase)
            || string.IsNullOrWhiteSpace(paintName)
            || string.IsNullOrWhiteSpace(amountRaw))
        {
            Response.Write("<script>alert('Please fill all required fields.');</script>");
            return;
        }

        decimal amount;
        if (!decimal.TryParse(amountRaw, NumberStyles.Number, CultureInfo.InvariantCulture, out amount)
            && !decimal.TryParse(amountRaw, NumberStyles.Number, CultureInfo.CurrentCulture, out amount))
        {
            Response.Write("<script>alert('Please enter a valid amount.');</script>");
            return;
        }

        if (!FileUpload1.HasFile)
        {
            Response.Write("<script>alert('Please upload a product image.');</script>");
            return;
        }

        string originalName = System.IO.Path.GetFileName(FileUpload1.PostedFile.FileName);
        string extension = System.IO.Path.GetExtension(originalName);
        string[] allowed = new string[] { ".jpg", ".jpeg", ".png", ".webp" };
        bool isAllowed = false;
        for (int i = 0; i < allowed.Length; i++)
        {
            if (string.Equals(extension, allowed[i], StringComparison.OrdinalIgnoreCase))
            {
                isAllowed = true;
                break;
            }
        }

        if (!isAllowed)
        {
            Response.Write("<script>alert('Only JPG, JPEG, PNG, or WEBP image files are allowed.');</script>");
            return;
        }

        string safeImageName = "paint-" + DateTime.Now.ToString("yyyyMMddHHmmssfff", CultureInfo.InvariantCulture) + extension.ToLowerInvariant();
        string savePath = Server.MapPath("images") + "\\" + safeImageName;
        FileUpload1.SaveAs(savePath);

        Class1 getcon = new Class1();
        SqlConnection con = getcon.connect();
        using (SqlCommand cmd = new SqlCommand("Insert into mrm_design1 values(@category, @subcategory, @paintname, @imagename, @amount)", con))
        {
            cmd.Parameters.AddWithValue("@category", category);
            cmd.Parameters.AddWithValue("@subcategory", subCategory);
            cmd.Parameters.AddWithValue("@paintname", paintName);
            cmd.Parameters.AddWithValue("@imagename", safeImageName);
            cmd.Parameters.AddWithValue("@amount", amount);
            cmd.ExecuteNonQuery();
        }

        Response.Write("<script>alert('Design added successfully.');</script>");
        DropDownList1.SelectedIndex = 0;
        DropDownList2.SelectedIndex = 0;
        TextBox1.Text = string.Empty;
        TextBox3.Text = string.Empty;
    }

}
