using System;
using System.IO;
using System.Web.Services;

public partial class Default5 : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
    }

    [WebMethod]
    public static string SavePaintedImage(string imageData)
    {
        try
        {
            string base64 = imageData.Split(',')[1];
            byte[] bytes = Convert.FromBase64String(base64);

            string folderPath =
                System.Web.HttpContext.Current.Server.MapPath("~/PaintedImages/");

            if (!Directory.Exists(folderPath))
                Directory.CreateDirectory(folderPath);

            string imageName = "IMG_" + DateTime.Now.Ticks + ".png";
            File.WriteAllBytes(folderPath + imageName, bytes);

            return "Image saved successfully";
        }
        catch (Exception ex)
        {
            return "ERROR: " + ex.Message;
        }
    }
}
