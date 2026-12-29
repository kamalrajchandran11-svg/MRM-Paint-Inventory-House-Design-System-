using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.IO;

public partial class Default7 : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {

    }

    protected void btnSave_Click(object sender, EventArgs e)
    {
        try
        {
            string imageData = hfImageData.Value;

            if (string.IsNullOrEmpty(imageData))
            {
                Response.Write("<script>alert('No image data found. Please draw something first.');</script>");
                return;
            }

            // Remove the base64 header: "data:image/png;base64,"
            string base64Data = imageData.Replace("data:image/png;base64,", "");
            byte[] imageBytes = Convert.FromBase64String(base64Data);

            // Save to uploads folder
            string uploadsFolder = Server.MapPath("~/uploads/");
            if (!Directory.Exists(uploadsFolder))
            {
                Directory.CreateDirectory(uploadsFolder);
            }

            string fileName = "design_" + Session["userid"] + "_" + DateTime.Now.Ticks + ".png";
            string filePath = Path.Combine(uploadsFolder, fileName);
            File.WriteAllBytes(filePath, imageBytes);

            // Store file name in session so Newrequest page can read it
            Session["drawnImageFile"] = fileName;
            Session["drawnImagePath"] = filePath;

            // Redirect back to Newrequest with a flag
            Response.Redirect("Newrequest.aspx?drawsaved=1");
        }
        catch (Exception ex)
        {
            Response.Write("<script>alert('Error saving image: " + ex.Message.Replace("'", "") + "');</script>");
        }
    }
}
