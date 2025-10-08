<%@ Control language="vb" AutoEventWireup="false" Inherits="SV.Portal.UI.UserControls.ModuleTitle, SV.Portal.UI.Controls"%>
<div runat ="server" id = "HidenContainer">
<table width="100%" cellspacing="0"  cellpadding="0" style="background:#D29A62; padding:5px;">
    <tr>
        <td valign="bottom" align="left">
            <asp:label id="ModTitle" cssclass="subhead" EnableViewState="false" runat="server" />
            <hr noshade size="3" color="#F7C79F">
        </td>
        <td valign="bottom" align="right">           
           <asp:ImageButton ID="Btn_Edit"   ImageUrl='~/images/edit.gif' Visible="False" AlternateText='Biên tập nội dung' runat="server" />
           <asp:ImageButton ID="Btn_Delete"  ImageUrl='~/images/delete.gif' Visible="False"  AlternateText='Xóa module' runat="server" />
        <hr noshade size="3" color="#F7C79F">
        </td>
    </tr>
</table>
</div>