<%@ Page Language="VB" AutoEventWireup="false" CodeFile="Print.aspx.vb" Inherits="print" %>

<%@ Register assembly="DevExpress.XtraReports.v16.1.Web, Version=16.1.2.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" namespace="DevExpress.XtraReports.Web" tagprefix="dx" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <style>
        #ASPxDocumentViewer1_Splitter_1i1{
            display:none;
        }

    </style>
</head>
<body>
    <form id="form1" runat="server">
    <div>
    
        <dx:ASPxDocumentViewer ID="ASPxDocumentViewer1" runat="server"  Theme="DevEx" ReportTypeName="rpUNC">
            <SettingsParametersPanelCaption Position="NotSet" />
        </dx:ASPxDocumentViewer>
    
    </div>
    </form>
</body>
</html>
