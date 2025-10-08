<%@ Page Language="VB" AutoEventWireup="false" CodeFile="test.aspx.vb" Inherits="test" %>
<%@ Register Assembly="DevExpress.Web.v16.1, Version=16.1.2.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.Web" TagPrefix="dx" %>
<%@ Register assembly="DevExpress.XtraReports.v16.1.Web, Version=16.1.2.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" namespace="DevExpress.XtraReports.Web" tagprefix="dx" %>

<!DOCTYPE html> 
<html> 
	<head> 
		<title>hide scrollbar</title> 
		<style> 
			.content, .outer-border { 
				width: 500px; 
				height: 210px; 
			} 
			.outer-border { 
				border: 2px solid black; 
				position: relative; 
				overflow: hidden; 
			} 
			.inner-border { 
				position: absolute; 
				left: 0; 
				overflow-x: hidden; 
				overflow-y: scroll; 
			} 
			.inner-border::-webkit-scrollbar { 
				display: none; 
			} 
		</style> 
            <link href="~/BoxData/Interface/Admin/adminstyle.css" rel="stylesheet" />
     <script type="text/javascript">
         function ReturnToParentPage() {                   
             var parentWindow = window.parent
            parentWindow.Refresh();
        }
    </script>
	</head> 
	<body> 
		<form runat="server">
             <dx:ASPxButton ID="btnSelect" runat="server" Text="Trở lại">
                                <ClientSideEvents Click="ReturnToParentPage" />
                                </dx:ASPxButton>
		     <br />
             <br />
             a<br />
             a</form>
            
		
	</body> 
</html>					 
