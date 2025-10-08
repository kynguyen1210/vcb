<%@ Control Language="VB" AutoEventWireup="false" Inherits="SV.Portal.UI.UserControls.GroupView, SV.Portal.UI.Controls" %>

<script type="text/javascript" src="/Js/Expand.js"></script>

<div class='<%=CssClass %>' style="padding-top:3px;">
    <img alt='imgExpand' style="cursor:hand;" runat="server" title="Ẩn/hiện nội dung" id="imgExpand" src="/images/minus1.gif" />
    <asp:LinkButton  ToolTip="Ẩn/hiện nội dung" ID ="lbtExpand" runat="server"></asp:LinkButton>    
    <asp:HiddenField ID="hdfExpand" runat="server" Value="True" />
</div>
