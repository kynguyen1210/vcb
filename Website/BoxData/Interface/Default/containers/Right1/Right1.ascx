<%@ Control Language="VB" AutoEventWireup="false" Inherits="SV.Portal.UI.ModuleContainer, SV.Portal.UI" %>
<link href="<%=SitePath%>/Default_style.css" type="text/css" rel="Stylesheet" />
<div id="divDefault">
    <table style="width:100%;" cellpadding="0" cellspacing="0">
        <tr>
            <td class="Title" align="center">
                <table cellpadding="0" cellspacing="0">
                    <tr>
                        <td></td>
                        <td><%=ModuleName %></td>
                        <td></td>
                    </tr>
                </table>
            </td>
        </tr>
        <tr>
            <td runat="server" id="ContentPane" class="Content">
            </td>
        </tr>
    </table>
</div>
