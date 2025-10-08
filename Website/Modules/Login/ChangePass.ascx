<%@ Control Language="VB" AutoEventWireup="false" CodeFile="ChangePass.ascx.vb" Inherits="SV.Portal.UI.Modules.Login.ChangePass" %>
<%@ Register Assembly="DevExpress.Web.v16.1, Version=16.1.2.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.Web" TagPrefix="dx" %>

<div style="background:#ffffff; border:solid 3px #ffffff; width:100%;">

        <table style="width:500px; margin:0px auto;">
        <tr>
            <td>             

        <asp:Label ID="lblMessage" runat="server" Font-Size="13px" ForeColor="Red" />
              
            </td>
        </tr>
        <tr>
           
            <td  class="key">
                &nbsp;</td>
            <td>
  <b><%=lbTitle %></b></td>
        </tr>
        <tr>
            <td  class="key">
                <%=lbUserName %></td>
            <td align="left">
                 <dx:ASPxTextBox ID="txtUsername" runat="server" Width="300px"></dx:ASPxTextBox>
               </td>
        </tr>
        <tr>
            <td class="key">
                <%=lbOldPass %></td>
            <td align="left">
                <dx:ASPxTextBox ID="txtPassword_old" runat="server" Width="300px" Password="True"></dx:ASPxTextBox>
            </td>
        </tr>
        <tr>
            <td class="key">
                <%=lbNewPass %></td>
            <td align="left">
                 <dx:ASPxTextBox ID="txtPassword" runat="server" Width="300px" Password="True"></dx:ASPxTextBox>               
                <br />
                <asp:Label ID="lblPassword" runat="server"><%=lbNotification %></asp:Label></td>
        </tr>
        <tr>
            <td class="key">
                <%=lbConfirm %></td>
            <td align="left">
                 <dx:ASPxTextBox ID="txtConfirmPass" runat="server" Width="300px" Password="True"></dx:ASPxTextBox>  
               
                <asp:CompareValidator ID="CompareValidator1" runat="server" ControlToCompare="txtPassword"
                    ControlToValidate="txtConfirmPass" Display="Dynamic" ErrorMessage="Mật khẩu không khớp"></asp:CompareValidator>
                <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="txtConfirmPass"
                    Display="Dynamic" ErrorMessage="Mật khẩu không khớp"></asp:RequiredFieldValidator></td>
        </tr>
        <tr>
            <td class="key">
                &nbsp;</td>
            <td align="left">
                <asp:Image ID="imgMaNgaunhien" runat="server" Width="122px" EnableTheming="True"
                    BackColor="#E0E0E0" />
                <asp:Label ID="lblMangaunhien" runat="server" Text="" Visible="False"></asp:Label>
                <asp:ImageButton ID="cmdReset" runat="server" ImageUrl="~/images/reset.gif" CausesValidation="False" />&nbsp;</td>
        </tr>
        <tr>
            <td class="key">
                <%=lbRandom%></td>
            <td align="left">
                   <dx:ASPxTextBox ID="txtMangaunhien" runat="server" Width="300px"></dx:ASPxTextBox>  
               
                <br />
                <asp:Label ID="lblThongbao" runat="server" Visible="False" ForeColor="Red">Ký tự nhập vào không khớp</asp:Label></td>
        </tr>
        <tr>
            <td>
            </td>
            <td >
            <dx:ASPxButton runat="server" ID="cmdUpdate" Text="Save" Image-Url="/images/admin/save.png"></dx:ASPxButton>
            <dx:ASPxButton runat="server" ID="cmdCancel" Text="Cancel" Image-Url="/images/admin/back.png"></dx:ASPxButton>
              
            </td>
        </tr>
    </table>


</div>