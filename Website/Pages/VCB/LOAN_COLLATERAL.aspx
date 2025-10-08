<%@ Page Language="VB" AutoEventWireup="false" Inherits="SV.Portal.UI.Modules.LOAN_COLLATERAL.Page_LOAN_COLLATERAL,SV.Portal.UI.Modules" %>
<%@ Register Assembly="DevExpress.XtraCharts.v16.1.Web, Version=16.1.2.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.XtraCharts.Web" TagPrefix="dx" %>
<%@ Register assembly="DevExpress.Web.v16.1, Version=16.1.2.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" namespace="DevExpress.Web" tagprefix="dx" %>
<%@ Register assembly="DevExpress.XtraCharts.v16.1, Version=16.1.2.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" namespace="DevExpress.XtraCharts" tagprefix="cc1" %>
<%@ Register Src="~/Controls/Admin/CtlNotification.ascx" TagPrefix="SV" TagName="CtlNotification" %>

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
         function ShowInfo(contentUrl) {
             popupControl.SetContentUrl(contentUrl);
             popupControl.Show();
         }

         function Refresh() {
             grid.PerformCallback();
           //  popupControl.Hide();
         }
    </script>
</head>
<body style="background:#fff;">
    <form id="form1" runat="server">
        <SV:CtlNotification runat="server" ID="CtlNotification" />
        <div style="width:95%; background:#fff;">    
             <div class="form-row">    
                 <div class="form-group col-sm-2">          <label for="Input"><%=lbCollateralType %></label>    </div>    
                 <div class="form-group col-sm-4"><asp:DropDownList runat="server" id="cboCollateralType" CssClass="form-control" />

                 </div>
            <div class="form-group col-sm-2">          
                <label for="Input"><%=lbCollateralCode %></label>    </div>    
                 <div class="form-group col-sm-4"><asp:TextBox runat="server" id="txtCollateralCode" CssClass="form-control" /></div>

             </div>
            <div class="form-row">    
                <div class="form-group col-sm-2">          <label for="Input"><%=lbCURR %></label>    </div>    
                <div class="form-group col-sm-4"><asp:DropDownList runat="server" id="cboCURR" CssClass="form-control" /></div>
            <div class="form-group col-sm-2">          <label for="Input"><%=lbContingentAcct %></label>    </div>    
                <div class="form-group col-sm-4"><asp:TextBox runat="server" id="txtContingentAcct" CssClass="form-control" /></div>

            </div>
            <div class="form-row">    
                <div class="form-group col-sm-2">          <label for="Input"><%=lbDescription %></label>    </div>    
                <div class="form-group col-sm-4"><asp:TextBox runat="server" id="txtDescription" CssClass="form-control" /></div>
            <div class="form-group col-sm-2">          <label for="Input"><%=lbAddress %></label>    </div>    
                <div class="form-group col-sm-4"><asp:TextBox runat="server" id="txtAddress" CssClass="form-control" /></div>

            </div>
            <div class="form-row">    
                <div class="form-group col-sm-2">          <label for="Input"><%=lbCollateralStatus %></label>    </div>    
                <div class="form-group col-sm-4"><asp:DropDownList runat="server" id="cboCollateralStatus" CssClass="form-control" /></div>
            <div class="form-group col-sm-2">          <label for="Input"><%=lbCustomerID %></label>    </div>    
                <div class="form-group col-sm-4"><asp:TextBox runat="server" id="txtCustomerID" CssClass="form-control" /></div>

            </div>
            <div class="form-row">    
                <div class="form-group col-sm-2">          <label for="Input"><%=lbContract %></label>    </div>    
                <div class="form-group col-sm-4"><asp:DropDownList runat="server" id="cboContract" CssClass="form-control" /></div>
            <div class="form-group col-sm-2">          <label for="Input"><%=lbCollateralOwer %></label>    </div>    
                <div class="form-group col-sm-4"><asp:TextBox runat="server" id="txtCollateralOwer" CssClass="form-control" /></div>

            </div>
            <div class="form-row">    
                <div class="form-group col-sm-2">          <label for="Input"><%=lbCompanyStorage %></label>    </div>    
                <div class="form-group col-sm-4"><asp:TextBox runat="server" id="txtCompanyStorage" CssClass="form-control" /></div>
            <div class="form-group col-sm-2">          <label for="Input"><%=lbCountry %></label>    </div>    
                <div class="form-group col-sm-4"><asp:DropDownList runat="server" id="cboCountry" CssClass="form-control" /></div>

            </div>
            <div class="form-row">    
                <div class="form-group col-sm-2">          <label for="Input"><%=lbNominalValue %></label>    </div>    
                <div class="form-group col-sm-4"><dx:ASPxTextBox runat="server" id="txtNominalValue" CssClass="form-control" /></div>
            <div class="form-group col-sm-2">          <label for="Input"><%=lbProvisionValue %></label>    </div>    
                <div class="form-group col-sm-4"><dx:ASPxTextBox runat="server" id="txtProvisionValue" CssClass="form-control" /></div>

            </div>
            <div class="form-row">    
                <div class="form-group col-sm-2">          <label for="Input"><%=lbMaximumLoanValue %></label>    </div>    
                <div class="form-group col-sm-4"><dx:ASPxTextBox runat="server" id="txtMaximumLoanValue" CssClass="form-control" /></div>
            <div class="form-group col-sm-2">          <label for="Input"><%=lbValueDate %></label>    </div>    
                <div class="form-group col-sm-4"><dx:ASPxDateEdit runat="server" id="txtValueDate" CssClass="form-control" /></div>

            </div>
            <div class="form-row">    
                <div class="form-group col-sm-2">          <label for="Input"><%=lbReviewDate %></label>    </div>    
                <div class="form-group col-sm-4"><dx:ASPxDateEdit runat="server" id="txtReviewDate" CssClass="form-control" /></div>
            <div class="form-group col-sm-2">          <label for="Input"><%=lbExpiryDate %></label>    </div>    
                <div class="form-group col-sm-4"><dx:ASPxDateEdit runat="server" id="txtExpiryDate" CssClass="form-control" /></div>

            </div>

        </div>
            
            
            <dx:ASPxPopupControl ID="popupControl" runat="server" AllowDragging="True" AllowResize="True"
                        CloseAction="CloseButton"
                        EnableViewState="False" PopupElementID="popupArea" PopupHorizontalAlign="Center"
                        PopupVerticalAlign="Middle" ShowFooter="false" ShowOnPageLoad="false" Width="400px"
                        Height="200px"
                        HeaderText="Attach files" ClientInstanceName="popupControl" EnableHierarchyRecreation="True">
                              <ClientSideEvents CloseUp="function(s, e) {
	                                        grid.PerformCallback(); }" />
                    </dx:ASPxPopupControl>
  <asp:HiddenField runat="server" ID="hdAccount" />



        <table>
            <tr>
                <td>
                     <dx:ASPxButton ID="btnSave" runat="server" Text="Cập nhật" OnClick="btnSave_Click">                            
                                </dx:ASPxButton>
                </td>
  
                <td>
                     <dx:ASPxButton ID="btnSelect" runat="server" Text="Trở lại">
                                <ClientSideEvents Click="ReturnToParentPage" />
                                </dx:ASPxButton>
                </td>
            </tr>
        </table>

   
    </form>
</body>
</html>
