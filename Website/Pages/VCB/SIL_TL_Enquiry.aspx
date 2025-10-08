<%@ Page Language="VB" AutoEventWireup="false" Inherits="SV.Portal.UI.Modules.SIL_TL.Inc_Page_EnquiryAcc,SV.Portal.UI.Modules" %>
<%@ Register Assembly="DevExpress.XtraCharts.v16.1.Web, Version=16.1.2.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.XtraCharts.Web" TagPrefix="dx" %>
<%@ Register assembly="DevExpress.Web.v16.1, Version=16.1.2.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" namespace="DevExpress.Web" tagprefix="dx" %>
<%@ Register assembly="DevExpress.XtraCharts.v16.1, Version=16.1.2.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" namespace="DevExpress.XtraCharts" tagprefix="cc1" %>
<%@ Register Src="~/Controls/Admin/CtlNotification.ascx" TagPrefix="SV" TagName="CtlNotification" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
      <!-- Global stylesheets -->
	<link href="https://fonts.googleapis.com/css?family=Roboto:400,300,100,500,700,900" rel="stylesheet" type="text/css" />
    <link href="/Template/global_assets/css/icons/icomoon/styles.css" rel="stylesheet" type="text/css" />
    <link href="/Template/layout_1/LTR/default/full/assets/css/bootstrap.min.css" rel="stylesheet" type="text/css" />
    <link href="/Template/layout_1/LTR/default/full/assets/css/bootstrap_limitless.min.css" rel="stylesheet" type="text/css" />
    <link href="/Template/layout_1/LTR/default/full/assets/css/layout.min.css" rel="stylesheet" type="text/css" />
    <link href="/Template/layout_1/LTR/default/full/assets/css/colors.min.css" rel="stylesheet" type="text/css" />
	<!-- /global stylesheets -->
     <link href="~/BoxData/Interface/Admin/adminstyle.css" rel="stylesheet" />
    <!-- Core JS files -->
	<script src="/Template/global_assets/js/main/jquery.min.js" type="text/javascript"></script>
	<script src="/Template/global_assets/js/main/bootstrap.bundle.min.js" type="text/javascript"></script>
	<script src="/Template/global_assets/js/plugins/loaders/blockui.min.js" type="text/javascript"></script>
	<!-- /core JS files -->
     <script type="text/javascript">
         function ReturnToParentPage() {                   
             var parentWindow = window.parent
            parentWindow.Refresh();
         }
         function CloseScript() {
             if (window.opener != null) {
                 window.opener.focus();
                 window.opener.grid.Refresh();
             }
             window.close();
         }
    </script>
</head>
<body style="background:#fff;">
    <form id="form1" runat="server">
        
<SV:CtlNotification runat="server" ID="CtlNotification" />
    <div style="width:95%;">
    

         <table>
             <tr>
                 <td>
                     <%= lbTK %>
                 </td>
                 <td colspan="2">
                     <asp:TextBox runat="server" ID="txtTK" Enabled="false"></asp:TextBox>
                 </td>
             </tr>
              <tr>
                 <td>
                     <%= lbCust_name %>
                 </td>
                 <td colspan="2">
                     <asp:TextBox runat="server" ID="txtName" Enabled="false"></asp:TextBox>
                 </td>
             </tr>
              <tr>
                 <td>
                     <%= lbBalance %>
                 </td>
                 <td colspan="2">
                     <dx:ASPxTextBox runat="server" ID="txtValue" Enabled="false" DisplayFormatString="n0"></dx:ASPxTextBox>
                 </td>
             </tr>
              <tr>
                 <td>
                     <%= lbRate %>
                 </td>
                 <td colspan="2">
                     <dx:ASPxTextBox runat="server" ID="txtRate"></dx:ASPxTextBox>
                 </td>
             </tr>
              <tr>
                 <td>
                     <%= lbCTDate %>
                 </td>
                 <td colspan="2">
                     <dx:ASPxDateEdit runat="server" ID="txtCTDate" ></dx:ASPxDateEdit>
                 </td>
             </tr>
              <tr>
                 <td>
                     <%= lbMaturityDate %>
                 </td>
                 <td colspan="2">
                     <dx:ASPxDateEdit runat="server" ID="txtEndDate" ></dx:ASPxDateEdit>
                 </td>
             </tr>
             <tr>
                 <td>
                     <%= lbAccruedInterest %>
                 </td>
                 <td colspan="2">
                     <dx:ASPxTextBox runat="server" ID="txtAccInt" DisplayFormatString="n0"></dx:ASPxTextBox>
                 </td>
             </tr>
              <tr>
                 <td>
                     <%= lbNextIntAmount %>
                 </td>
                 <td colspan="2">
                     <dx:ASPxTextBox runat="server" ID="txtNextIntAmount" DisplayFormatString="n0"></dx:ASPxTextBox>
                 </td>
             </tr>
              <tr>
                 <td>
                     <%= lbInterestDiposition %>
                 </td>
                 <td colspan="2">
                     <dx:ASPxTextBox runat="server" ID="txtInterestDiposition" DisplayFormatString="n0"></dx:ASPxTextBox>
                 </td>
             </tr>
             <tr>
                 <td>
                     <%= lbBooknum %>
                 </td>
                 <td colspan="2">
                     <dx:ASPxTextBox runat="server" ID="txtBooknum"></dx:ASPxTextBox>
                 </td>
             </tr>
              <tr>
                 <td>
                     <%= lbNextIntDate %>
                 </td>
                 <td colspan="2">
                     <dx:ASPxDateEdit runat="server" ID="txtNextIntDate"></dx:ASPxDateEdit>
                 </td>
             </tr>
              <tr>
                 <td>
                     <%= lbIntFreq %>
                 </td>
                 <td colspan="2">
                     <asp:TextBox runat="server" ID="txtIntFreq"></asp:TextBox>
                 </td>
             </tr>
              <tr>
                 <td>
                     <%= lbRenewalFreq %>
                 </td>
                 <td colspan="2">
                     <asp:TextBox runat="server" ID="txtRenewalFreq"></asp:TextBox>
                 </td>
             </tr>
            <tr>
                
                <td>
                    
                </td>
                 <td>
                     
                </td>
              
                <td>
                     <dx:ASPxButton ID="btnSelect" runat="server" Text="Trở lại">
                                <ClientSideEvents Click="ReturnToParentPage" />
                                </dx:ASPxButton>
                </td>
            </tr>
        </table>

    </div>
    </form>
</body>
</html>
