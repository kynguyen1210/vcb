<%@ Control Language="VB" AutoEventWireup="false" CodeFile="Inc_CreateUser.ascx.vb"
    Inherits="SV.Portal.UI.Modules.Login.Inc_CreateUser" %>
<asp:PlaceHolder ID="phdError" runat="server" />
<style>
    .RegHeader 
    {
    	text-align:center;
    	text-transform:uppercase;
    	font-family:Arial;
    	font-size:12px;
    	font-weight:bold;
    	color:#0062c8;
    }
    .RegHeader2 
    {
    	font-family:Arial;
    	text-align:center;
    	color:#008000;
    }
    .RegTitle 
    {
    	text-align:center;
    	font-family:Arial;
    	font-size:11px;
    	font-weight:bold;
    	color:#0062c8;
    }
    .RegLabel
    {
    	font-family:Arial;
    	font-size:11px;
    	text-align:right;
    	width:45%;
    }
    .RegLabel2
    {
    	font-family:Arial;
    	font-size:11px;
    	text-align:right;
    }
    .RegLbLienlac
    {
    	font-family:Arial;
    	font-size:11px;
    	text-align:right;
    }
    .Label
    {
    	font-family:Arial;
    	font-size:11px;
    }
    .Label2
    {
    	font-family:Arial;
    	font-size:11px;
    	color: #008000;
    }
    .error
    {
    	font-family:Arial;
    	font-size:11px;
    	color: #008000;
    }
</style>
<asp:Panel ID="plMsg" runat="server" Visible="false" Width="100%">
    <table width="100%">
        <tr>
            <td align="center" class="SubHead">
                <asp:Image ID="imgMsg" runat="server" ImageUrl="~/images/green-ok.gif" />
            </td>
        </tr>
        <tr>
            <td align="center">
                <asp:Label class='registerText' runat="server" ID="lblMsg" Text="Tài khoản đã được tạo"></asp:Label>
            </td>
        </tr>
        <%--<tr>
            <td align="center">
                <div class='registerText' id="divKichHoat" runat="server"></div>
            </td>
        </tr>--%>
        <tr>
            <td align="center" style="padding:10px;" >
                  <asp:Button ID="btnBack" runat="server" Text="Quay lại" CssClass="button" />
            </td>
        </tr>
    </table>
</asp:Panel>
<div style="margin-top:10px;width:95%;">
    <div>
              <table cellpadding="0" cellspacing="5" width="100%">
           
            <tr>
                <td class="RegLabel">&nbsp;</td>
                <td class="RegTextBox"><h3>Đăng ký tài khoản&nbsp;</h3></td>
            </tr>
           
            <tr>
                <td class="RegLabel">Tên đăng nhập:</td>
                <td class="RegTextBox"><asp:TextBox class="TextInput" ID="txtUsername" 
                        runat="server" CssClass="textbox" Width="330px" Height="25px"></asp:TextBox>
                    <br />
                     <asp:Label ID="lblUsername" runat="server" Visible="False"></asp:Label>
                </td>
            </tr>
            <tr>
            <td align="right" class="RegLabel" valign="top">
                Password&nbsp;</td>
            <td align="left">
                <asp:TextBox ID="txtPassword" runat="server" Width="330px"
                    TextMode="Password" MaxLength="30" Height="25px" CssClass="textbox"></asp:TextBox><br />
                <%--<asp:Label ID="lblPassword" runat="server" CssClass="NormalFooter">Mật khẩu tối thiểu phải có 6 ký tự</asp:Label>--%></td>
        </tr>
        <tr>
            <td align="right" class="RegLabel" valign="top">
                Gõ lại mật khẩu&nbsp;</td>
            <td align="left">
                <asp:TextBox ID="txtConfirmPassword" runat="server" Width="330px" Height="25px"
                    TextMode="Password" MaxLength="30" CssClass="textbox"></asp:TextBox><br />
                &nbsp;</td>
        </tr>
            <tr>
                <td class="RegLabel">Tên của bạn:</td>
                <td><asp:TextBox ID="txtName" class="TextInput" runat="server" CssClass="textbox" Width="330px" Height="25px"></asp:TextBox></td>
            </tr>
            <tr>
                <td class="RegLabel" valign="top">Email:</td>
                <td class="RegTextBox"><asp:TextBox class="TextInput" ID="txtEmail" runat="server" CssClass="textbox" Width="330px" Height="25px"></asp:TextBox>
                </td>
            </tr>
        </table>
          </div>
    <div style="width:100%; text-align:center; padding:10px;"">
        <asp:Button ID="btnRegister" ValidationGroup="CheckInput" runat="server" Text="Đăng ký" CssClass="button" /> &nbsp;
        <asp:Button ID="btnCancel" runat="server" Text="Hủy" CssClass="button" />
    </div>
</div>
