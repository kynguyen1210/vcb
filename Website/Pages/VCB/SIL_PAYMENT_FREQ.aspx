<%@ Page Language="VB" AutoEventWireup="false" Inherits="SV.Portal.UI.Modules.PAYMENT_FREQ.Page_PAYMENT_FREQ,SV.Portal.UI.Modules" %>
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
		<div class="form-group col-sm-2">
        <label for="InputID">ID</label>
		</div>
		<div class="form-group col-sm-3">
        <asp:TextBox runat="server" id="txtID" CssClass="form-control" /></div>
<div class="form-group col-sm-2">
        <label for="inputAddress">Loại tiền</label>
		</div>
		<div class="form-group col-sm-3">
        <asp:TextBox runat="server" id="txtCURR" CssClass="form-control" />
    </div>
</div>
<div class="form-row">
		<div class="form-group col-sm-2">
        <label for="InputGB_FILE">File</label>
		</div>
		<div class="form-group col-sm-3">
        <asp:TextBox runat="server" id="txtGB_FILE" CssClass="form-control" /></div>
<div class="form-group col-sm-2">
        <label for="inputAddress">Tổng tiền Debit</label>
		</div>
		<div class="form-group col-sm-3">
        <asp:TextBox runat="server" id="txtTOTAL_DEBIT_AMT" CssClass="form-control" />
    </div>
</div>
<div class="form-row">
		<div class="form-group col-sm-2">
        <label for="InputFREQUENCY">Chu kỳ</label>
		</div>
		<div class="form-group col-sm-3">
        <asp:TextBox runat="server" id="txtFREQUENCY" CssClass="form-control" /></div>
<div class="form-group col-sm-2">
        <label for="inputAddress">Tới ngày</label>
		</div>
		<div class="form-group col-sm-3">
        <asp:TextBox runat="server" id="txtTO_DATE" CssClass="form-control" />
    </div>
</div>
<div class="form-row">
		<div class="form-group col-sm-2">
        <label for="InputORDER_CUST">Khách hàng yêu cầu</label>
		</div>
		<div class="form-group col-sm-3">
        <asp:TextBox runat="server" id="txtORDER_CUST" CssClass="form-control" /></div>
<div class="form-group col-sm-2">
        <label for="inputAddress">Phương thức thanh toán</label>
		</div>
		<div class="form-group col-sm-3">
        <asp:TextBox runat="server" id="txtPAYMENT_METHOD" CssClass="form-control" />
    </div>
</div>
<div class="form-row">
		<div class="form-group col-sm-2">
        <label for="InputCREDIT_AMOUNT">Lượng Credit</label>
		</div>
		<div class="form-group col-sm-3">
        <asp:TextBox runat="server" id="txtCREDIT_AMOUNT" CssClass="form-control" /></div>
<div class="form-group col-sm-2">
        <label for="inputAddress">Tổng tiền Credit</label>
		</div>
		<div class="form-group col-sm-3">
        <asp:TextBox runat="server" id="txtCREDIT_AMOUNT_TOTAL" CssClass="form-control" />
    </div>
</div>
<div class="form-row">
		<div class="form-group col-sm-2">
        <label for="InputDESCRIPTION">Diễn giải</label>
		</div>
		<div class="form-group col-sm-3">
        <asp:TextBox runat="server" id="txtDESCRIPTION" CssClass="form-control" /></div>
<div class="form-group col-sm-2">
        <label for="inputAddress">Trạng thái</label>
		</div>
		<div class="form-group col-sm-3">
        <asp:TextBox runat="server" id="txtSTATUS" CssClass="form-control" />
    </div>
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
