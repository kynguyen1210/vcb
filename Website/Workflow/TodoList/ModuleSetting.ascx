<%@ Control Language="VB" AutoEventWireup="false" CodeFile="ModuleSetting.ascx.vb" Inherits="SV.Portal.UI.CMS.Display.Article.ModuleSetting" %>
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
             <td class="key">
                 Chuyên mục</td>
             <td>
                 <asp:DropDownList ID="cboChuyenmuc" runat="server" Height="25px" Width="130px">
                 </asp:DropDownList>
             </td>
        </tr>
         <tr>
            <td class="subhead">
                Tab hiển thị</td>
            <td>
                <asp:TextBox ID="txtShowOnTab" runat="server" MaxLength="4" ToolTip="Tab sẽ hiển thị chi tiết nội dung tin"
                    Width="40px">53</asp:TextBox></td>
        </tr>
    </table>
    </ContentTemplate>
</asp:UpdatePanel>
</div>

