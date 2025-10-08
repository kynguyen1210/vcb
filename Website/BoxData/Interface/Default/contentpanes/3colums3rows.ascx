<%@ Control Language="VB" AutoEventWireup="false" Inherits="SV.Portal.UI.ContentPane.ContentPane, SV.Portal.UI" %>

<table width="100%;" cellpadding=0 cellspacing=0>
    <tr valign="top">
        <td id="LeftPane" width="200" runat="server" style="padding-left:0px;"></td>
        <td width="5"></td>
        <td id="ContentPane" runat="server" style="padding-left:0px; padding-right:0px; -moz-border-radius:5px 5px 0px 0px;padding-top:5px;"></td>
        <td width="10"></td>
        <td id="RightPane" width="200" runat="server" style="padding-right:0px;"></td>
    </tr>
    <tr valign="top">
        <td id="BottomPane"  runat="server" colspan="3" >&nbsp;</td>
    </tr>
</table>