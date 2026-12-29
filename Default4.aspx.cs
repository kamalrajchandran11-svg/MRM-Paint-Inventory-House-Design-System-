using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.IO;
using System.Drawing;
using System.Drawing.Imaging;
public partial class Default4 : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        // Page load – empty ok
    }

    protected void btnShow_Click(object sender, EventArgs e)
    {
        // Image upload check
        if (!FileUpload1.HasFile) return;

        string uploadPath = Server.MapPath("~/Uploads/");
        if (!Directory.Exists(uploadPath))
            Directory.CreateDirectory(uploadPath);

        // Save original image
        string fileName = Path.GetFileName(FileUpload1.FileName);
        string originalPath = uploadPath + fileName;
        FileUpload1.SaveAs(originalPath);

        // Load image
        Bitmap bmp = new Bitmap(originalPath);

        int width = bmp.Width;
        int height = bmp.Height;
        int partHeight = height / 3;

        // User colors
        Color c1 = ColorTranslator.FromHtml(txtColor1.Text);
        Color c2 = ColorTranslator.FromHtml(txtColor2.Text);
        Color c3 = ColorTranslator.FromHtml(txtColor3.Text);

        using (Graphics g = Graphics.FromImage(bmp))
        {
            // First part
            using (Brush b1 = new SolidBrush(Color.FromArgb(120, c1)))
            {
                g.FillRectangle(b1, 0, 0, width, partHeight);
            }

            // Second part
            using (Brush b2 = new SolidBrush(Color.FromArgb(120, c2)))
            {
                g.FillRectangle(b2, 0, partHeight, width, partHeight);
            }

            // Third part
            using (Brush b3 = new SolidBrush(Color.FromArgb(120, c3)))
            {
                g.FillRectangle(b3, 0, partHeight * 2, width, partHeight);
            }
        }

        // Save new image
        string newImage = uploadPath + "colored_" + fileName;
        bmp.Save(newImage, ImageFormat.Jpeg);
        bmp.Dispose();

        // Show result
        imgPreview.ImageUrl = "~/Uploads/colored_" + fileName;
    }
}