<%@ Page Language="VB" AutoEventWireup="false" Inherits="SV.Portal.UI.Modules.CHEQUE_LOCK.Page_CHEQUE_LOCK,SV.Portal.UI.Modules" %>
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
            
             if (txtFROM_SERIAL.GetText() == '' || txtTO_SERIAL.GetText() == '') {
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
        <label for="InputID"><%=lbCUST_ACC %></label>
		</div>
		<div class="form-group col-sm-2">
       <dx:ASPxTextBox runat="server" id="txtCUST_ACC" CssClass="form-control" ClientInstanceName="txtCUST_ACC" />
        </div>
         <div class="form-group col-sm-1">                        
            <img src="/images/admin/find.gif" alt="0" border="0" width="16px" id="btnSearch" />                                 
        </div>

    <div class="form-group col-sm-2">
        <label for="inputAddress"><%=lbCFINO %> </label>
		</div>
		<div class="form-group col-sm-3">
        <dx:ASPxTextBox runat="server" id="txtCFINO" CssClass="form-control" ClientInstanceName="txtCFINO" />
    </div>
</div>
<div class="form-row">
		<div class="form-group col-sm-2">
        <label for="InputNCT"><%=lbCustName %></label>
		</div>
		<div class="form-group col-sm-8">
        <dx:ASPxTextBox runat="server" id="txtCustName" CssClass="form-control" ClientInstanceName="txtCustName" /></div>
   
</div>
<div class="form-row">
		<div class="form-group col-sm-2">
        <label for="InputNCT"><%=lbNCT %></label>
		</div>
		<div class="form-group col-sm-3">
        <dx:ASPxDateEdit runat="server" id="txtNCT" CssClass="form-control" /></div>
    <div class="form-group col-sm-2">
        <label for="inputAddress"><%=lbSCT %></label>
		</div>
		<div class="form-group col-sm-3">
        <dx:ASPxTextBox runat="server" id="txtSCT" CssClass="form-control" ClientInstanceName="txtSCT" />
    </div>
</div>
<div class="form-row">
		<div class="form-group col-sm-2">
        <label for="InputCURR"><%=lbCURR %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:DropDownList runat="server" id="cboCURR" CssClass="form-control" /></div>
<div class="form-group col-sm-2">
        <label for="inputAddress"><%=lbREASON_LOCK %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:TextBox runat="server" id="txtREASON_LOCK" CssClass="form-control" />
    </div>
</div>
<div class="form-row">
		<div class="form-group col-sm-2">
        <label for="InputFROM_SERIAL"><%=lbFROM_SERIAL %></label>
		</div>
		<div class="form-group col-sm-3">
        <dx:ASPxTextBox runat="server" id="txtFROM_SERIAL" CssClass="form-control" ClientInstanceName="txtFROM_SERIAL" /></div>
<div class="form-group col-sm-2">
        <label for="inputAddress"><%=lbTO_SERIAL %></label>
		</div>
		<div class="form-group col-sm-3">
        <dx:ASPxTextBox runat="server" id="txtTO_SERIAL" CssClass="form-control"  ClientInstanceName="txtTO_SERIAL" />
    </div>
</div>
<div class="form-row">
		<div class="form-group col-sm-2">
        <label for="InputNUMBER"><%=lbNUMBER %></label>
		</div>
		<div class="form-group col-sm-3">
        <dx:ASPxTextBox runat="server" id="txtNUMBER" CssClass="form-control"  ClientInstanceName="txtNUMBER" /></div>
<div class="form-group col-sm-2">
        <label for="inputAddress"><%=lbCHEQUE_TYPE %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:DropDownList runat="server" id="cboCHEQUE_TYPE" CssClass="form-control">
       <%--       <asp:ListItem Text="CC Current Account CC Serial" Value="0"></asp:ListItem>
              <asp:ListItem Text="CC Current Account AA Serial" Value="1"></asp:ListItem>--%>
        </asp:DropDownList>
    </div>
</div>
<div class="form-row">
		<div class="form-group col-sm-2">
        <label for="InputAMOUNT_FROM"><%=lbAMOUNT_FROM %></label>
		</div>
		<div class="form-group col-sm-3">
        <dx:ASPxTextBox runat="server" id="txtAMOUNT_FROM" CssClass="form-control" ClientInstanceName="txtAMOUNT_FROM"/></div>
<div class="form-group col-sm-2">
        <label for="inputAddress"><%=lbAMOUNT_TO %></label>
		</div>
		<div class="form-group col-sm-3">
        <dx:ASPxTextBox runat="server" id="txtAMOUNT_TO" CssClass="form-control" ClientInstanceName="txtAMOUNT_TO" />
    </div>
</div>
<div class="form-row">
		<div class="form-group col-sm-2">
        <label for="InputWAIVE_CHARGE"><%=lbWAIVE_CHARGE %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:DropDownList runat="server" id="cboWAIVE_CHARGE" CssClass="form-control" /></div>
<div class="form-group col-sm-2">
        <label for="inputAddress"><%=lbACT_DATE %></label>
		</div>
		<div class="form-group col-sm-3">
        <dx:ASPxDateEdit runat="server" id="txtACT_DATE" CssClass="form-control" />
    </div>
</div>
<div class="form-row">
		<div class="form-group col-sm-2">
        <label for="InputSTATUS"><%=lbSTATUS %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:DropDownList runat="server" id="cboSTATUS" CssClass="form-control" Enabled="false" /></div>
</div>
<asp:HiddenField runat="server" ID="hdAccount" />
<script>
    $('#btnSearch').click(function () {
        GETCIFNO();
    })
    function GETCIFNO() {
        var account_no = txtCUST_ACC.GetText();
        $.ajax({
            type: "GET",
            dataType: "json",
            data: "TK=" + account_no,
            url: "/Services/GetTKInfor.ashx",
            success: function (text) {                
                txtCustName.SetText(text.CUSTNAME);
                txtCFINO.SetText(text.CFNO); 
            },
            error: function () {
                alert('Tài khoản này không hợp lệ');
            }
        });
    } 
</script>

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

   
    </form>
</body>
</html>
