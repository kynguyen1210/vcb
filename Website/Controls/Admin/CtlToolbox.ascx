<%@ Control Language="VB" AutoEventWireup="false" Inherits="SV.Portal.UI.UserControls.CtlToolbox, SV.Portal.UI.Controls" %>
<%@ Register Assembly="DevExpress.Web.v16.1, Version=16.1.2.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.Web" TagPrefix="dx" %>

<div class="admin_toolbox">
    <div id="toolbox">
        <div class="header" style="float:left;">
            <asp:Image ID="imgHeader" runat="server" />
            <asp:Label ID="lblTitle" runat="server" />
        </div>
        <div style="float:right;">
            <asp:Repeater ID="rptAction" runat="server">    
                <HeaderTemplate>
                    <table class="toolbar">
                        <tr>
                </HeaderTemplate>        
                <ItemTemplate>
                    <td align="center">
                        <asp:LinkButton ID="lbtAction" runat="server" CssClass="toolbar">
                        <table>
                        <tr>
                        <td>
                        <asp:Label ID="lblAction" runat="server" />
                        </td>
                        <td><asp:Literal ID="ltrAction" runat="server"></asp:Literal>
                        </td>
                        </tr>
                        </table>
                          
                        </asp:LinkButton>
                    </td>
                </ItemTemplate>
                <FooterTemplate>
                        </tr>
                    </table>
                </FooterTemplate>
            </asp:Repeater>
        </div>
    </div>
</div>

<script type="text/javascript">
    function ConfirmDelete()
    {
        if (!confirm("Bạn có muốn xóa bản ghi này không?")) {
            return false;
        }
    }  
</script>