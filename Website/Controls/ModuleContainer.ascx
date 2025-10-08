<%@ Control language="vb" AutoEventWireup="false" Inherits="SV.Portal.UI.UserControls.ModuleContainer, SV.Portal.UI.Controls"%>
<table width="100%" cellspacing="0" cellpadding="0" id="Tbl_ModuleTitle" runat ="server" visible="false" style="padding-top:5px; padding-bottom:5px; padding-left:5px;">
    <tr>
        <td align="left">
            <asp:label id="ModuleTitle" cssclass="subhead" EnableViewState="false" runat="server" />
        </td>
        <td align="right">
           
        </td>
    </tr>
    <tr>
        <td colspan="2">
            <hr noshade size="3" color="#F7C79F" style="margin:0px">
        </td>
    </tr>
</table>

<table border="0" cellspacing="0" width="100%" id="Tbl_SubModuleTitle" runat ="server" visible="false" style="padding-top:5px; padding-bottom:5px; padding-left:5px;">
        <tr>
            <td class="Header_Control_Include_bg" style="width: 35%" >
                <asp:Label ID="lbl_SubModuleTitle" runat="server" Text="Label"></asp:Label></td>
            <td style="border:0px;" >&nbsp;</td>
          </tr>
           <tr>           
            <td colspan="2" class="Header_Control_Include_bg_bottom" style=" height:2px;" ></td>
          </tr>
          <tr>           
            <td colspan="2"><br /></td>
          </tr>
 </table>
 
 <table width="100%" cellspacing="0" cellpadding="0" id="tbl_NoLine" runat ="server" visible="false" style="padding-top:5px; padding-bottom:5px; padding-left:5px;">
    <tr>
        <td align="left">
            <asp:label id="lbl_NolineModuleTitle" cssclass="subhead" EnableViewState="false" runat="server" />
        </td>
        <td align="right">
        </td>
    </tr>  
</table>
