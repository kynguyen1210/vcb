<%@ Control Language="VB" AutoEventWireup="false" Inherits="SV.Portal.UI.ModuleContainer, SV.Portal.UI" %>
<link href="<%=SitePath%>/Frame-Right_style.css" type="text/css" rel="Stylesheet" />
<div id="FrameRight">
    <table style="width:100%; border: solid 1px #d3d3d3"; cellpadding="0" cellspacing="0">
        <tr>
            <td class="Title" align="center"><%=ModuleName %></td>
        </tr>
        <tr>
            <td runat="server" id="ContentPane" class="Content">
            </td>
        </tr>
    </table>
</div>
