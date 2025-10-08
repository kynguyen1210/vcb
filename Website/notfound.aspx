<%@ Page Language="VB" AutoEventWireup="false" CodeFile="notfound.aspx.vb" Inherits="notfound" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
    <div style="text-align:center;">
    <table>
    <tr>
    <td>
     <img src="/upload/notfound.png" alt="" />
    </td>
    <td>
     <h1>Not Found</h1>
        <h3><a href="/">Back home</a></h3>
    </td>
    </tr>
    </table>
   <asp:Label ID="lbError" runat="server"></asp:Label>
       
    </div> 
    </form>
</body>
</html>
