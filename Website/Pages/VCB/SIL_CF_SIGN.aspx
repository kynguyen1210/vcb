<%@ Page Language="VB" AutoEventWireup="false" Inherits="SV.Portal.UI.Modules.SIL_CF_SIGN.Page_SIGN,SV.Portal.UI.Modules" %>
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
    <div style="width:90%;">
    
<div class="form-row">
        <div class="form-group col-sm-2">
            <label for="inputAddress"><%=lbCIF %></label>
		    </div>
		    <div class="form-group col-sm-3">
            <asp:TextBox runat="server" id="txtCIF" CssClass="form-control" Enabled="false"  />
        </div>
		<div class="form-group col-sm-2">
        <label for="InputTK"><%=lbName %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:TextBox runat="server" id="txtName" CssClass="form-control" Enabled="false" /></div>
</div>
<div class="form-row">
            <div class="form-group col-sm-2">
            <label for="inputAddress"><%=lbAcc_No %></label>
		    </div>
		    <div class="form-group col-sm-3">
            <asp:DropDownList runat="server" id="cboAcc_No" CssClass="form-control"  />
        </div>
        <div class="form-group col-sm-2">
            <label for="inputAddress"><%=lbType %></label>
		    </div>
		    <div class="form-group col-sm-3">
            <asp:DropDownList runat="server" id="cboType" CssClass="form-control">
                <asp:ListItem Text="" Value=""></asp:ListItem>
                <asp:ListItem Text="Chủ tài khoản" Value="CTK"></asp:ListItem>               
                <asp:ListItem Text="Chủ tài khoản Ủy quyền" Value="CTKUQ"></asp:ListItem>
                <asp:ListItem Text="KTT" Value="KTT"></asp:ListItem>
                <asp:ListItem Text="KTUC" Value="KTUC"></asp:ListItem>
                 <asp:ListItem Text="Khác" Value="KHAC"></asp:ListItem>
            </asp:DropDownList>
        </div>
</div>
<div class="form-row">
        <div class="form-group col-sm-2">
            <label for="inputAddress"><%=lbDescription %></label>
		    </div>
		    <div class="form-group col-sm-8">
            <asp:TextBox runat="server" id="txtDescription" CssClass="form-control"  />
        </div>
</div>
<div class="form-row">
        <div class="form-group col-sm-2">
            <label for="inputAddress"><%=lbFilePath %></label>
		    </div>
		    <div class="form-group col-sm-8">
            <asp:FileUpload runat="server" ID="txtUpload" /><asp:Button runat="server" ID="btnUpload" Text="Upload" OnClick="btnUpload_Click" />
            <asp:Image runat="server" ID="txtImage" ImageUrl="~/images/ghost_image.gif" Width="200" Height="200" />
            <asp:HiddenField runat="server" ID="hdFile" />
        </div>
</div>

<div class="form-row">
         <div class="form-group col-sm-2"></div>
        <div class="form-group col-sm-8">
                     <dx:ASPxButton ID="btnSave" runat="server" Text="Submit" OnClick="btnSave_Click">    
                          <ClientSideEvents Click="ReturnToParentPage" />
                                </dx:ASPxButton>               
                     <dx:ASPxButton ID="btnSelect" runat="server" Text="Back">
                                <ClientSideEvents Click="ReturnToParentPage" />
                                </dx:ASPxButton>
             
       </div>
</div>

</div>
    </form>
</body>
</html>
