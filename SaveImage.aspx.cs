using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System;
using System.IO;
public partial class SaveImage : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        string json = new StreamReader(Request.InputStream).ReadToEnd();
        if (string.IsNullOrEmpty(json)) return;

        // Base64 image
        string base64 = json.Split(',')[1];
        byte[] imageBytes = Convert.FromBase64String(base64);

        // 👉 PROJECT FOLDER PATH
        string folderPath = Server.MapPath("~/PaintedImages/");
        if (!Directory.Exists(folderPath))
            Directory.CreateDirectory(folderPath);

        // Unique image name
        string imageName = "IMG_" + DateTime.Now.Ticks + ".png";

        // 👉 SAVE IMAGE INSIDE PROJECT
        File.WriteAllBytes(folderPath + imageName, imageBytes);

        Response.Write("Image saved inside project folder");
        Response.End();
    }
}