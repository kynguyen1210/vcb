<%@ Control Language="VB" AutoEventWireup="false" CodeFile="ForgetPass.ascx.vb" Inherits="SV.Portal.UI.Modules.Login.ForgetPass" %>

<div class="ms_block list-ringtone">
    <div class="content">
        <center>
            <asp:Label ID="lblThongbao" runat="server"></asp:Label>
            <asp:Panel runat="server" DefaultButton="cmdUpdate" ID="plMain">
                <table cellspacing="3px">
                    <tr>
                        <td align="right">
                            &nbsp;</td>
                        <td align="left">
                            <h3>Nhập thông tin đăng nhập</h3></td>
                    </tr>
                    <tr>
                        <td align="right">Tên đăng nhập:&nbsp; </td> 
                        <td align="left">
                            <asp:TextBox ID="txtUsernameOrPhoneNo" runat="server" CssClass="textbox" 
                                Width="300" Height="25"></asp:TextBox>
                        </td>
                    </tr>
                    <tr>
                        <td>
                            Mã ngẫu nhiên</td>
                        <td>
                            <asp:Image ID="imgRandom" runat="server" BackColor="#E0E0E0" 
                                EnableTheming="True" ImageAlign="AbsMiddle" />
                            <br />
                            <asp:TextBox ID="txtRandom" runat="server" CssClass="textbox" Height="25" 
                                Width="300"></asp:TextBox>
                            <br />
                            <asp:Label ID="lblRandom" runat="server" ForeColor="red" 
                                Text="Mã ngẫu nhiên nhập vào không đúng" Visible="False"></asp:Label>
                        </td>
                    </tr>
                    <tr>
                        <td align="center" colspan="2" style="height: 26px">
                            <asp:Button ID="cmdUpdate" runat="server" CssClass="button" 
                                Text="Gửi thông tin" Width="100px" />
                            <asp:Button ID="cmdCancel" runat="server" CausesValidation="False" 
                                CssClass="button" Text="Hủy bỏ" Width="100px" />
                        </td>
                    </tr>
                </table>
            </asp:Panel>
                
        </center>
        <div class="break10px clear-this">
        </div>
    </div>
</div>
<br />