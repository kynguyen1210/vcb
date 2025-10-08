<%@ Page Language="VB" AutoEventWireup="false" Inherits="SV.Portal.UI.Modules.CHEQUE_ISSUE.Page_ChequeIssue,SV.Portal.UI.Modules" %>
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
         function VerifiedValue(s, e) {
             if (parseInt(txtQTY.GetText())<=0) {
                 alert('Số lượng phải lớn hơn 0');
                 e.processOnServer = false;
             } 
             if (txtCFINO.GetText()=='') {
                 alert('Hãy nhập đầy đủ số tài khoản');
                 e.processOnServer = false;
             }
             else
             if (txtQTY.GetText() == '' || txtSTART_NO.GetText() == '') {
                 alert('Hãy nhập đầy đủ số liệu');
                 e.processOnServer = false;
             } 
         }
    </script>
</head>
<body style="background:#fff;">
    <form id="form1" runat="server">
        <SV:CtlNotification runat="server" ID="CtlNotification" />
        <div style="width:95%; background:#fff;">   
            

            <div class="form-row">
		            <div class="form-group col-sm-2">
                    <label for="InputCFINO"><%=lbCFINO %></label>
		            </div>
		            <div class="form-group col-sm-2">
                    <dx:ASPxTextBox runat="server" id="txtCFINO" CssClass="form-control" ClientInstanceName="txtCFINO" /></div>
         <div class="form-group col-sm-1">                        
            <img src="/images/admin/find.gif" alt="0" border="0" width="16px" id="btnSearch" />                                 
        </div>
                  <div class="form-group col-sm-2">
                    <label for="inputAddress">Name</label>
		            </div>
		            <div class="form-group col-sm-3">
                    <asp:TextBox runat="server" id="txtCustname" CssClass="form-control" Enabled="false" />
                </div>
        </div>
          <div class="form-row">
            <div class="form-group col-sm-2">
                    <label for="inputAddress"><%=lbCode %></label>
		            </div>
		            <div class="form-group col-sm-3">
                    <dx:ASPxTextBox runat="server" id="txtCODE" CssClass="form-control" ClientInstanceName="txtCODE" ReadOnly="true" Enabled="false" />
                </div>
            </div>
            <div class="form-row">
		            <div class="form-group col-sm-2">
                    <label for="InputSTATUS"><%=lbTYPECHANGE %></label>
		            </div>
		            <div class="form-group col-sm-3">
                    <asp:DropDownList runat="server" id="cboTypeChange" CssClass="form-control">
                        <asp:ListItem Text="CC Current Account CC Serial" Value="0"></asp:ListItem>
                        <asp:ListItem Text="CC Current Account AA Serial" Value="1"></asp:ListItem>
                    </asp:DropDownList>
                      
		            </div>
            </div>
            <div class="form-row">
		            <div class="form-group col-sm-2">
                    <label for="InputISSUE_DATE"><%=lbISSUE_DATE %></label>
		            </div>
		            <div class="form-group col-sm-3">
                    <dx:ASPxDateEdit runat="server" id="txtISSUE_DATE" CssClass="form-control" Enabled="false" /></div>
            <div class="form-group col-sm-2">
                    <label for="inputAddress"><%=lbQTY %></label>
		            </div>
		            <div class="form-group col-sm-3">
                    <dx:ASPxTextBox runat="server" id="txtQTY" CssClass="form-control" ClientInstanceName="txtQTY" />
                </div>
            </div>
            <div class="form-row">   
		            <div class="form-group col-sm-2">
                    <label for="InputSTART_NO"><%=lbSTART_NO %></label>
		            </div>
		            <div class="form-group col-sm-3">
                    <dx:ASPxTextBox runat="server" id="txtSTART_NO" CssClass="form-control" ClientInstanceName="txtSTART_NO" /></div>
                   <div class="form-group col-sm-2">
                    <label for="InputSTART_NO"><%=lbEnd_NO %></label>
		            </div>
		            <div class="form-group col-sm-3">
                    <dx:ASPxTextBox runat="server" id="txtEND_NO" CssClass="form-control" ClientInstanceName="txtEND_NO" ReadOnly="true" /></div>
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
                     <dx:ASPxButton ID="btnSave" runat="server" Text="Save" OnClick="btnSave_Click"> 
                            <ClientSideEvents Click="VerifiedValue" />                        
                                </dx:ASPxButton>
                </td>

                <td>
                     <dx:ASPxButton ID="btnSelect" runat="server" Text="Trở lại">
                                <ClientSideEvents Click="ReturnToParentPage" />
                                </dx:ASPxButton>
                </td>
            </tr>
        </table>
    <script>
        $('#btnSearch').click(function () {
            GetAccountNumber();
        })
        $('#<%= txtQTY.ClientID%>').change(function () {
            SetEndNo();
        })
        $('#<%= txtSTART_NO.ClientID%>').change(function () {
            SetEndNo();
        })
        function SetEndNo() {
            var qty =parseInt(txtQTY.GetText());
            var start =parseInt(txtSTART_NO.GetText());
            txtEND_NO.SetText(qty + start-1);
        }
        function GetAccountNumber() {
            var account_no = txtCFINO.GetText();
            $.ajax({
                type: "GET",
                dataType: "json",
                data: "TK=" + account_no,
                url: "/Services/GetTKInfor.ashx",
                success: function (text) {                   
                    if (!text) {
                        alert('Tài khoản không hợp lệ');
                        txtCFINO.SetText('');
                    }
                    else {
                       $('#<%=txtCustname.ClientID%>').val(text.CUSTNAME);                      
                    }
            }
        });
         }
    </script>
   
    </form>
</body>
</html>
