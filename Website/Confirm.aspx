<%@ Page Language="VB" AutoEventWireup="false" CodeFile="Confirm.aspx.vb" Inherits="SV.Portal.UI.Confirm" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml" >
<head runat="server">
    <title>Xác thực thông tin </title>
</head>
<body>
    <form id="form1" runat="server">
    <div style="text-align:center">
        <table id="tbhienthi" runat="server"  >        
        <tr align="center">
            <td >
                <asp:Image ID="img" runat="server" ImageUrl="images/green-ok.gif" />
            </td>
            <td valign="middle" >
                 <asp:Label ID="lblThongbao" runat="server" Text="Tài khoản đã được kích hoạt !<br> "></asp:Label>
            </td>
        </tr>
        <tr>
        <td  colspan="2" align="center" >           
            <asp:Button ID="cmdDong" runat="server" Text="Đóng" CausesValidation="False" CssClass="Button" />            
        </td>
    </tr>
    </table>
    </div>
    </form>
</body>
</html>
