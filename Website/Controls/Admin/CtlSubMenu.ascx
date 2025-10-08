<%@ Control Language="VB" AutoEventWireup="false" Inherits="SV.Portal.UI.UserControls.CtlSubMenu, SV.Portal.UI.Controls" %><div id="divSubMenu" runat="server" style="margin-top:10px;height:20px;">
    <div style="padding:0px;" class="div_submenu" >
        <asp:Repeater ID="rptMenu" runat="server">
            <HeaderTemplate>
                <ul id="submenu">
            </HeaderTemplate>
            <ItemTemplate>
                <li>
                    <asp:HyperLink ID="hplMenu" runat="server"></asp:HyperLink>
                </li>
            </ItemTemplate>
            <FooterTemplate>
                </ul>
            </FooterTemplate>
        </asp:Repeater>
    </div>
</div>