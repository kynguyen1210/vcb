<%@ Control Language="VB" AutoEventWireup="false" Inherits="SV.Portal.UI.UserControls.CtlNotification, SV.Portal.UI.Controls" %>
<div ID="divNotice" runat="server" style="padding-top:10px;" enableviewstate="false">
    <asp:Repeater ID="rptNotice" runat="server" EnableViewState="false">
        <ItemTemplate>
            <div id="divMessage" runat="server">
                <asp:Label ID="lblMessage" runat="server"></asp:Label>
            </div>
        </ItemTemplate>
    </asp:Repeater>
</div>
