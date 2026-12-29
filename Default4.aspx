<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Default4.aspx.cs" Inherits="Default4" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html>
<head id="Head1" runat="server">
    <title>Image Color Overlay</title>

    <style>
      .image-box {
    position: relative;
    display: inline-block;
}

.image-box img {
    display: block;
    width: 400px;
}

.overlay {
    position: absolute;
    left: 0;
    width: 100%;
    opacity: 0.5;
}

.overlay1 {
    top: 0;
    height: 33.33%;
}

.overlay2 {
    top: 33.33%;
    height: 33.33%;
}

.overlay3 {
    top: 66.66%;
    height: 33.33%;
}

    </style>
</head>
<body>
    <form id="form1" runat="server">

        <h2>Image Color Overlay (ASP.NET)</h2>

       Color 1: <asp:TextBox ID="txtColor1" runat="server" Text="#ff0000" /><br />
Color 2: <asp:TextBox ID="txtColor2" runat="server" Text="#00ff00" /><br />
Color 3: <asp:TextBox ID="txtColor3" runat="server" Text="#0000ff" /><br />

<asp:FileUpload ID="FileUpload1" runat="server" /><br />

<asp:Button ID="btnShow" runat="server"
    Text="Apply Color on Image"
    OnClick="btnShow_Click" />

<br /><br />
<asp:Image ID="imgPreview" runat="server" />

    </form>
</body>
</html>
