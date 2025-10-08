<%@ Page Language="VB" AutoEventWireup="false" Inherits="SV.Portal.UI.Modules.LOAN_PRODUCT_LIMIT.Page_LOAN_PRODUCT_LIMIT,SV.Portal.UI.Modules" %>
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
                        <div class="form-group col-sm-2">          <label for="Input"><%=lbCIFNo %></label>    </div>    
                        <div class="form-group col-sm-4"><asp:DropDownList runat="server" id="cboCIFNo" CssClass="form-control" /></div>
                    <div class="form-group col-sm-2">          <label for="Input"><%=lbProductLimitId %></label>    </div>    
                        <div class="form-group col-sm-4"><asp:DropDownList runat="server" id="cboProductLimitId" CssClass="form-control" /></div></div>
                    <div class="form-row">    
                        <div class="form-group col-sm-2">          <label for="Input"><%=lbProductLimitNo %></label>    </div>    
                        <div class="form-group col-sm-4"><asp:TextBox runat="server" id="txtProductLimitNo" CssClass="form-control" /></div>
                    <div class="form-group col-sm-2">          <label for="Input"><%=lbProduct %></label>    </div>    
                        <div class="form-group col-sm-4"><asp:DropDownList runat="server" id="cboProduct" CssClass="form-control" /></div></div>
                    <div class="form-row">    
                        <div class="form-group col-sm-2">          <label for="Input"><%=lbCode %></label>    </div>    
                        <div class="form-group col-sm-4"><asp:TextBox runat="server" id="txtCode" CssClass="form-control" /></div>
                    <div class="form-group col-sm-2">          <label for="Input"><%=lbCurr %></label>    </div>    
                        <div class="form-group col-sm-4"><asp:DropDownList runat="server" id="cboCurr" CssClass="form-control" /></div></div>
                    <div class="form-row">    
                        <div class="form-group col-sm-2">          <label for="Input"><%=lbCountry %></label>    </div>    
                        <div class="form-group col-sm-4"><asp:DropDownList runat="server" id="cboCountry" CssClass="form-control" /></div>
                    <div class="form-group col-sm-2">          <label for="Input"><%=lbApprovedDate %></label>    </div>    
                        <div class="form-group col-sm-4"><dx:ASPxDateEdit runat="server" id="txtApprovedDate" CssClass="form-control" /></div></div>
                    <div class="form-row">    
                        <div class="form-group col-sm-2">          <label for="Input"><%=lbOfferedUntil %></label>    </div>    
                        <div class="form-group col-sm-4"><dx:ASPxDateEdit runat="server" id="txtOfferedUntil" CssClass="form-control" /></div>
                    <div class="form-group col-sm-2">          <label for="Input"><%=lbExpiryDate %></label>    </div>    
                        <div class="form-group col-sm-4"><dx:ASPxDateEdit runat="server" id="txtExpiryDate" CssClass="form-control" /></div></div>
                    <div class="form-row">    
                        <div class="form-group col-sm-2">          <label for="Input"><%=lbProposalDate %></label>    </div>    
                        <div class="form-group col-sm-4"><dx:ASPxDateEdit runat="server" id="txtProposalDate" CssClass="form-control" /></div>
                    <div class="form-group col-sm-2">          <label for="Input"><%=lbAvailableDate %></label>    </div>    
                        <div class="form-group col-sm-4"><dx:ASPxDateEdit runat="server" id="txtAvailableDate" CssClass="form-control" /></div></div>
                    <div class="form-row">    
                        <div class="form-group col-sm-2">          <label for="Input"><%=lbInternalLimitAmt %></label>    </div>    
                        <div class="form-group col-sm-4"><dx:ASPxTextBox runat="server" id="txtInternalLimitAmt" CssClass="form-control" /></div>
                    <div class="form-group col-sm-2">          <label for="Input"><%=lbAdvisedAmount %></label>    </div>    
                        <div class="form-group col-sm-4"><dx:ASPxTextBox runat="server" id="txtAdvisedAmount" CssClass="form-control" /></div></div>
                    <div class="form-row">    
                        <div class="form-group col-sm-2">          <label for="Input"><%=lbMaximumSecured %></label>    </div>    
                        <div class="form-group col-sm-4"><dx:ASPxTextBox runat="server" id="txtMaximumSecured" CssClass="form-control" /></div>
                    <div class="form-group col-sm-2">          <label for="Input"><%=lbMaximumUnsecured %></label>    </div>    
                        <div class="form-group col-sm-4"><dx:ASPxTextBox runat="server" id="txtMaximumUnsecured" CssClass="form-control" /></div></div>
                    <div class="form-row">    
                        <div class="form-group col-sm-2">          <label for="Input"><%=lbMaximumTotal %></label>    </div>    
                        <div class="form-group col-sm-4"><dx:ASPxTextBox runat="server" id="txtMaximumTotal" CssClass="form-control" /></div>
                    <div class="form-group col-sm-2">          <label for="Input"><%=lbCollateralID %></label>    </div>    
                        <div class="form-group col-sm-4"><asp:TextBox runat="server" id="txtCollateralID" CssClass="form-control" /></div></div>
                    <div class="form-row">    
                        <div class="form-group col-sm-2">          <label for="Input"><%=lbCollateralAmount %></label>    </div>    
                        <div class="form-group col-sm-4"><dx:ASPxTextBox runat="server" id="txtCollateralAmount" CssClass="form-control" /></div>
                    <div class="form-group col-sm-2">          <label for="Input"><%=lbOnlineLimit %></label>    </div>    
                        <div class="form-group col-sm-4"><dx:ASPxTextBox runat="server" id="txtOnlineLimit" CssClass="form-control" /></div></div>
                    <div class="form-row">    
                        <div class="form-group col-sm-2">          
                            <label for="Input"><%=lbAvailableAmount %></label>    </div>    
                        <div class="form-group col-sm-4"><dx:ASPxTextBox runat="server" id="txtAvailableAmount" CssClass="form-control" /></div>
                    <div class="form-group col-sm-2">          
                        <label for="Input"><%=lbTotalOutstand %></label>    </div>    
                        <div class="form-group col-sm-4"><dx:ASPxTextBox runat="server" id="txtTotalOutstand" CssClass="form-control" /></div>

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
