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
using System.Text;
using rumor;
public partial class Product : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        Class1 getcon = new Class1();
        SqlConnection con = getcon.connect();
        SqlCommand cmd = new SqlCommand("select * from mrm_design1", con);
        SqlDataAdapter da = new SqlDataAdapter(cmd);
        DataSet ds = new DataSet();
        da.Fill(ds);
        DataTable table = ds.Tables[0];
        AddColorMetadata(table);
        DataList1.DataSource = table.DefaultView;
        DataList1.DataBind();
    }

    private void AddColorMetadata(DataTable table)
    {
        if (table == null)
        {
            return;
        }

        if (!table.Columns.Contains("ColorHex"))
        {
            table.Columns.Add("ColorHex", typeof(string));
        }

        if (!table.Columns.Contains("ColorLabel"))
        {
            table.Columns.Add("ColorLabel", typeof(string));
        }

        for (int i = 0; i < table.Rows.Count; i++)
        {
            DataRow row = table.Rows[i];
            string merged = (Convert.ToString(row["design"]) + " "
                + Convert.ToString(row["subcategory"]) + " "
                + Convert.ToString(row["categoryname"]) + " "
                + Convert.ToString(row["photo"]))
                .ToLowerInvariant();

            string colorHex;
            string colorLabel;
            ResolveColorInfo(merged, out colorHex, out colorLabel);

            row["ColorHex"] = colorHex;
            row["ColorLabel"] = colorLabel;
        }
    }

    private void ResolveColorInfo(string source, out string hex, out string label)
    {
        string input = source ?? string.Empty;

        if (ContainsAny(input, "ivory", "pearl white"))
        {
            hex = "#F4F1E8";
            label = "Ivory White";
            return;
        }
        if (ContainsAny(input, "smart white", "white"))
        {
            hex = "#F8F8F2";
            label = "White";
            return;
        }
        if (ContainsAny(input, "warm sand", "sand", "beige"))
        {
            hex = "#D8C3A5";
            label = "Warm Sand";
            return;
        }
        if (ContainsAny(input, "teak", "brown"))
        {
            hex = "#8B5A3C";
            label = "Teak Brown";
            return;
        }
        if (ContainsAny(input, "olive", "golden olive"))
        {
            hex = "#7A7F2B";
            label = "Olive";
            return;
        }
        if (ContainsAny(input, "gold"))
        {
            hex = "#C9A227";
            label = "Gold";
            return;
        }
        if (ContainsAny(input, "coral"))
        {
            hex = "#E97F6D";
            label = "Coral";
            return;
        }
        if (ContainsAny(input, "rose brick", "brick"))
        {
            hex = "#A54B4B";
            label = "Rose Brick";
            return;
        }
        if (ContainsAny(input, "signal red", "classic red", "red"))
        {
            hex = "#C73A3A";
            label = "Red";
            return;
        }
        if (ContainsAny(input, "violet", "purple"))
        {
            hex = "#6D4E99";
            label = "Violet";
            return;
        }
        if (ContainsAny(input, "slate blue"))
        {
            hex = "#5F7493";
            label = "Slate Blue";
            return;
        }
        if (ContainsAny(input, "sky blue", "calm sky", "ocean blue", "aqua", "blue"))
        {
            hex = "#4D8FC7";
            label = "Blue";
            return;
        }
        if (ContainsAny(input, "fresh green", "leaf green", "eco green", "green"))
        {
            hex = "#4E9A57";
            label = "Green";
            return;
        }
        if (ContainsAny(input, "black"))
        {
            hex = "#2A2A2A";
            label = "Black";
            return;
        }
        if (ContainsAny(input, "industrial gray", "urban mist", "grey", "gray"))
        {
            hex = "#7A7D80";
            label = "Gray";
            return;
        }

        hex = "#9AA5B1";
        label = "Standard Shade";
    }

    private bool ContainsAny(string source, params string[] terms)
    {
        if (string.IsNullOrWhiteSpace(source) || terms == null)
        {
            return false;
        }

        for (int i = 0; i < terms.Length; i++)
        {
            string term = terms[i];
            if (!string.IsNullOrWhiteSpace(term) && source.Contains(term))
            {
                return true;
            }
        }

        return false;
    }
    protected void DataList1_SelectedIndexChanged(object sender, EventArgs e)
    {

    }

    protected void DataList1_ItemDataBound(object sender, DataListItemEventArgs e)
    {
        if (e.Item.ItemType != ListItemType.Item && e.Item.ItemType != ListItemType.AlternatingItem)
        {
            return;
        }

        Image imageProduct = e.Item.FindControl("Image1") as Image;
        Label labelColorSwatch = e.Item.FindControl("LabelColorSwatch") as Label;
        Label labelColorHex = e.Item.FindControl("LabelColorHex") as Label;

        if (labelColorSwatch == null || labelColorHex == null)
        {
            return;
        }

        string hex = labelColorHex.Text;
        if (string.IsNullOrWhiteSpace(hex))
        {
            hex = "#9AA5B1";
        }

        labelColorSwatch.Style["background-color"] = hex;

        if (imageProduct != null && e.Item.DataItem != null)
        {
            string photo = Convert.ToString(DataBinder.Eval(e.Item.DataItem, "photo"));
            string designName = Convert.ToString(DataBinder.Eval(e.Item.DataItem, "design"));
            string imageUrl = ResolveProductImageUrl(photo, hex, designName);
            imageProduct.ImageUrl = imageUrl;
        }
    }

    private string ResolveProductImageUrl(string photoFileName, string colorHex, string designName)
    {
        string fileName = string.IsNullOrWhiteSpace(photoFileName) ? string.Empty : photoFileName.Trim();
        if (!string.IsNullOrWhiteSpace(fileName))
        {
            string localPath = Server.MapPath("~/images/" + fileName);
            if (!string.IsNullOrWhiteSpace(localPath) && File.Exists(localPath))
            {
                return "./images/" + fileName;
            }
        }

        return EnsureGeneratedPaintBottleSvg(colorHex, designName);
    }

    private string EnsureGeneratedPaintBottleSvg(string colorHex, string designName)
    {
        string safeHex = string.IsNullOrWhiteSpace(colorHex) ? "9AA5B1" : colorHex.Replace("#", string.Empty).Trim();
        if (safeHex.Length < 6)
        {
            safeHex = "9AA5B1";
        }

        string safeName = string.IsNullOrWhiteSpace(designName) ? "Paint Shade" : designName.Trim();
        if (safeName.Length > 26)
        {
            safeName = safeName.Substring(0, 26);
        }

        string fileName = "auto-bottle-" + safeHex.ToLowerInvariant() + ".svg";
        string folder = Server.MapPath("~/img/products/generated");
        if (!Directory.Exists(folder))
        {
            Directory.CreateDirectory(folder);
        }

        string outputPath = Path.Combine(folder, fileName);
        if (!File.Exists(outputPath))
        {
            StringBuilder svg = new StringBuilder();
            svg.Append("<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 400 260'>");
            svg.Append("<defs><linearGradient id='bg' x1='0' y1='0' x2='1' y2='1'>");
            svg.Append("<stop offset='0%' stop-color='#f5f9fd'/><stop offset='100%' stop-color='#e5eef8'/></linearGradient></defs>");
            svg.Append("<rect width='400' height='260' fill='url(#bg)'/>");
            svg.Append("<rect x='145' y='34' width='110' height='22' rx='6' fill='#6f7f8f'/>");
            svg.Append("<rect x='124' y='52' width='152' height='168' rx='22' fill='#ffffff' stroke='#95a7b8' stroke-width='4'/>");
            svg.Append("<rect x='136' y='88' width='128' height='96' rx='12' fill='#").Append(safeHex).Append("'/>");
            svg.Append("<text x='200' y='204' text-anchor='middle' font-family='Arial' font-size='16' font-weight='700' fill='#2f4f6f'>");
            svg.Append(XmlEscape(safeName));
            svg.Append("</text>");
            svg.Append("</svg>");

            File.WriteAllText(outputPath, svg.ToString(), Encoding.UTF8);
        }

        return "./img/products/generated/" + fileName;
    }

    private string XmlEscape(string value)
    {
        if (string.IsNullOrEmpty(value))
        {
            return string.Empty;
        }

        return value
            .Replace("&", "&amp;")
            .Replace("<", "&lt;")
            .Replace(">", "&gt;")
            .Replace("\"", "&quot;")
            .Replace("'", "&apos;");
    }

    protected void DataList1_ItemCommand(object source, DataListCommandEventArgs e)
    {
        if (e.CommandName == "Details")
        {
            Button btn = source as Button;
            if (btn != null && Convert.ToString(btn.CommandArgument) != string.Empty)
            {
                Response.Redirect("OrderProduct.aspx?id=" + btn.CommandArgument.ToString());
            }
        }
    }
}
