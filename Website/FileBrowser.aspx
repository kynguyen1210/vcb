<%@ Page Language="VB" AutoEventWireup="false" CodeFile="FileBrowser.aspx.vb" Inherits="SV.Portal.UI.FileBrowser" %>
<%@ Register Namespace="SV.Portal.UI.WebControls" Assembly="SV.Portal.UI.Controls" TagPrefix="SV" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<script type="text/javascript" src="Js/jquery-1.3.2.js"></script>
<script type="text/javascript" src="Js/thickbox.js"></script>
<html xmlns="http://www.w3.org/1999/xhtml" >
<head runat="server">
    <title>File Browser</title>
</head>
<body>
    <form id="form1" runat="server" enctype="multipart/form-data">
        <div id="divMain">
	            <SV:FileBrowser ID="FileBrowser1" runat="Server" JavaScriptLocation="ExternalFile"  
			        UtilityFilesLocation="ExternalFile" 
			        SupportFolder="~/Extensions/ImageGallery/"
			        AllowFileDelete="false" 
			        AllowFileUpload="false" 
			        AllowDirectoryCreate="false" 
			        AllowDirectoryDelete="false"  />
			    <asp:HiddenField ID="hdfTxtImageUrl" runat="Server" />
        </div>
    </form>
</body>
</html>
