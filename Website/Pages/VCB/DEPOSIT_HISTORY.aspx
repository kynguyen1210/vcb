<%@ Page Language="VB" AutoEventWireup="false" Inherits="SV.Portal.UI.Modules.DEPOSIT.Page_DEPOSIT_History,SV.Portal.UI.Modules" %>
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
                <%=lbFromDate %>
            </td>
            <td>
                <dx:ASPxDateEdit runat="server" ID="txtFromDate" DisplayFormatString="dd/MM/yyyy"></dx:ASPxDateEdit>
            </td>
            <td>
                <%=lbToDate %>
            </td>
            <td>
                <dx:ASPxDateEdit runat="server" ID="txtToDate" DisplayFormatString="dd/MM/yyyy"></dx:ASPxDateEdit>
            </td>        
            <td>
                <dx:ASPxButton runat="server" ID="btnSearch" Text="Search" OnClick="btnSearch_Click"></dx:ASPxButton>
            </td>
        </tr>
    </table>
        
     <dx:ASPxGridView runat="server" AutoGenerateColumns="False" DataSourceID="SQLDataSource" Width="100%" ID="grid" KeyFieldName="ID" ClientInstanceName="grid" 
             PreviewFieldName="Remark" Theme="DevEx">
             <SettingsText Title="Transaction History" />
            <SettingsBehavior ConfirmDelete="True" />
            <SettingsPager PageSize="20"></SettingsPager>            
            <Columns> 
               <dx:GridViewDataColumn Caption="Transaction Date" FieldName="NCT" VisibleIndex="1"></dx:GridViewDataColumn>    
                <dx:GridViewDataColumn Caption="Receipt No." FieldName="SCT" VisibleIndex="2"></dx:GridViewDataColumn>    
                <dx:GridViewDataColumn Caption="Amount" FieldName="AMOUNT" VisibleIndex="3"></dx:GridViewDataColumn>    
                <dx:GridViewDataColumn Caption="Type" FieldName="TYPE" VisibleIndex="4"></dx:GridViewDataColumn>    
                <dx:GridViewDataColumn Caption="Description" FieldName="DESCRIPTION" VisibleIndex="5"></dx:GridViewDataColumn>    
            </Columns>
            
        </dx:ASPxGridView>
        <div style="float:right; padding:10px">
            <dx:ASPxButton ID="btnSelect" runat="server" Text="Back">
                                <ClientSideEvents Click="ReturnToParentPage" />
                                </dx:ASPxButton>
        </div>
    <asp:SqlDataSource ID="SQLDataSource" ConnectionString="<%$ ConnectionStrings:PortalConnectionString %>" runat="server" 
    SelectCommand="B_SIL_COMMON_HISTORY_TRANSACTION2" SelectCommandType="StoredProcedure">  
        <SelectParameters>
            <asp:Parameter Name="TK" DbType="String" />
            <asp:Parameter Name="FromDate" DbType="DateTime" />
            <asp:Parameter Name="ToDate" DbType="DateTime" />
        </SelectParameters>
</asp:SqlDataSource>
  

    </div>
    </form>
</body>
</html>
