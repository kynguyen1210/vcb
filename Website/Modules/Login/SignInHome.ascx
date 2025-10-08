<%@ Control Language="vb" Inherits="SV.Portal.UI.Modules.Login.SignInHome,SV.Portal.UI.Modules" AutoEventWireup="false"%>
<%@ Register Assembly="DevExpress.Web.v16.1, Version=16.1.2.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.Web" TagPrefix="dx" %>
<%@ Register TagPrefix="SV" TagName="Title" Src="~/Controls/ModuleContainer.ascx" %>

<div style=" margin:0px auto; padding-top:50px; width:380px;">
<dx:ASPxRoundPanel ID="ASPxRoundPanel1" runat="server" ShowCollapseButton="true" Width="330px" HeaderText="Login system">
  
    <HeaderContent BackColor="#99CCFF">
    </HeaderContent>
  
    <PanelCollection>
<dx:PanelContent runat="server">
    <table border="0" cellpadding="0" cellspacing="0">
                <tr>
                  
                    <td align="left" style="vertical-align: top; border: 0px;">
                        <asp:Label ID="Message" runat="server" CssClass="NormalRed" />
                        <table ID="table1" border="0" cellpadding="3" style="border-collapse: collapse">
                            <tbody align="left">
                               <tr>
                                   <td colspan="2">
                                       <img src="/images/logovcb.png" height="60" border="0" />
                                   </td>
                               </tr>
                                <tr>
                                    <td align="right" class="subhead" style="height: 30px; padding-right:10px;">
                                        User name
                                    </td>
                                    <td style="height: 30px">
                                        <asp:TextBox ID="txtUsername" runat="server" CssClass="textbox" Height="20" 
                                            MaxLength="20"/>
                                    </td>
                                </tr>
                                <tr>
                                    <td align="right" class="subhead" style="height: 30px; padding-right:10px;">
                                        Password
                                    </td>
                                    <td>
                                        <asp:TextBox ID="txtPassword" runat="server" CssClass="textbox" Height="20" 
                                            MaxLength="30" textMode="password"/>
                                    </td>
                                </tr>
                                <tr>
                                    <td>
                                    </td>
                                    <td>
                                        <asp:CheckBox ID="RememberCheckbox" runat="server" CssClass="Normal" 
                                            Text="Remember account and password" />
                                    </td>
                                </tr>
                                <tr>
                                    <td>
                                    </td>
                                    <td>
                                        <asp:Button ID="Btn_Login" runat="server" CssClass="btn" Text="Login" />
                                    </td>
                                </tr>
                            </tbody>
                        </table>
                    </td>
                </tr>
            </table>

</dx:PanelContent>
</PanelCollection>
  
</dx:ASPxRoundPanel>
</div>