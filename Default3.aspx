<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Default3.aspx.cs" Inherits="Default3" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <style>
    .text-input {
  padding: 5px;
  border: 1px solid hsla(0, 0%, 0%, 0.2);
  width: 200px;
  margin: 0 10px 10px 0;
  background-color: hsla(0, 0%, 0%, 0.03);
  box-shadow: inset 0 2px 10px hsla(0, 0%, 0%, 0.15);
  border-radius: 5px;
  font-size: 1.2rem;
}

    </style>
</head>
<body>
<input class="text-input" data-huebee />

<p>Set a custom number of shades and hues:</p>
<input class="text-input" data-huebee='{ "saturations": 3, "hues":6, "shades":3 }' />

<p>Always open:</p>
<input class="text-input" data-huebee='{ "staticOpen": true, "shades": 1 }' />
     <form id="form1" runat="server">
      <asp:TextBox ID="TextBox1" runat="server" data-huebee='{ "staticOpen": true, "shades": 1 }'></asp:TextBox>
  
    <div>
    
    </div>
    </form>
</body>
</html>
