<%@ Control Language="VB" AutoEventWireup="false" Inherits="SV.Portal.UI.Modules.TRANSC.ModuleSetting,SV.Portal.UI.Modules" %>
<%@ Register TagPrefix="VEPOne" TagName="GroupView" Src="~/controls/GroupView.ascx"%>

<VEPOne:GroupView id="GroupView3" runat ="server" Control="divSiteAdvanceSetting" Title="Tùy chọn hiển thị" Hiden = "false" DefaultExpand="true" />

<div runat="server" id="divSiteAdvanceSetting" style="display:block; padding-left: 0px;">
<asp:PlaceHolder ID="phdError" runat="Server" />
<asp:UpdateProgress ID="ProgressDisplay" DisplayAfter="0" runat="server">
    <ProgressTemplate>
        <img src="/images/loading.gif" alt="Loading" />
        Đang tải dữ liệu từ server ...
    </ProgressTemplate>
</asp:UpdateProgress>
<asp:UpdatePanel UpdateMode ="Conditional" runat="server" ID="updatepanelDisplayType">
    <ContentTemplate>
    <table cellpadding="2" cellspacing="1" width="100%" border="0">
        <tr>
            <td class="key">Kiểu hiển thị</td>
            <td><asp:DropDownList ID="ddlDisplayStyle" runat="server" Height="18px" 
                    Width="119px">
                </asp:DropDownList></td>
        </tr>
       <tr>
            <td class="key">Loại</td>
            <td><asp:DropDownList ID="cboType" runat="server" Height="18px" 
                    Width="119px">
                <asp:ListItem Text="Deposit" Value="1"></asp:ListItem>
                <asp:ListItem Text="Withdraw" Value="0"></asp:ListItem>
                </asp:DropDownList></td>
        </tr>
        <tr>
            <td class="key">Loại Account</td>
             <td>
                 <asp:DropDownList ID="cboAT" runat="server" Height="18px" 
                    Width="119px">
                     <asp:ListItem Text="" Value=""></asp:ListItem>
                    <asp:ListItem Text="DEPOSIT" Value="D"></asp:ListItem>
                    <asp:ListItem Text="SAVING" Value="T"></asp:ListItem>
                    <asp:ListItem Text="LOAN" Value="L"></asp:ListItem>
                </asp:DropDownList></td>
        </tr>
    </table>
    </ContentTemplate>
</asp:UpdatePanel>
</div>

