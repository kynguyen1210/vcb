<%@ Control Language="VB" AutoEventWireup="false" CodeFile="MainMenu.ascx.vb" Inherits="SV.Portal.UI.Controls.MainMenu" %>
<style type="text/css">
    .visible-item{ display: none; }
</style>
<div id="divMenu" runat="server">
</div>
<input type="hidden" value="" id="hdMenu" />
<script type="text/javascript">
    function hover(id)
    {
        document.getElementById("hdMenu").value = id;       
    }
   
</script>