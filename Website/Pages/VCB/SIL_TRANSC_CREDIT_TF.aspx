<%@ Page Language="VB" AutoEventWireup="false" Inherits="SV.Portal.UI.Modules.TRANSC_CREDIT_TF.Page_TRANSC_CREDIT_TF,SV.Portal.UI.Modules" %>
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
             if (txtSCT.GetText() == '') {
                 alert('Hãy nhập đầy đủ SCT');
                 e.processOnServer = false;
             }
             if (txtDEBIT_AMT.GetText() == '') {
                 alert('Hãy nhập đầy đủ số liệu Debit');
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
        <label for="inputAddress"><%=lbSCT %></label>
		</div>
		<div class="form-group col-sm-3">
        <dx:ASPxTextBox runat="server" id="txtSCT" CssClass="form-control" ClientInstanceName="txtSCT" />
    </div>
		<div class="form-group col-sm-2">
        <label for="Input"><%=lbCTDATE %></label>
		</div>
		<div class="form-group col-sm-3">
        <dx:ASPxDateEdit runat="server" id="txtCTDATE" CssClass="form-control" Enabled="false" /></div>
    </div>
<div class="form-row">
    <div class="form-group col-sm-2">
        <label for="Input"><%=lbCFINO %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:DropdownList runat="server" id="cboCFINO" CssClass="form-control" onchange="javascript:ChangeCFINO(0)" /></div>
 <div class="form-group col-sm-2">
        <label for="inputAddress"><%=lbCUST_ACC %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:DropdownList runat="server" id="cboCUST_ACC" CssClass="form-control" onchange="javascript:ChangeTK(0)" />
    </div>

		
    </div>
<div class="form-row">
 <div class="form-group col-sm-2">
        <label for="inputAddress"><%=lbDEBIT_CURR %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:DropdownList runat="server" id="cboDEBIT_CURR" CssClass="form-control" />
    </div>

		<div class="form-group col-sm-2">
        <label for="Input"><%=lbDEBIT_ACC %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:DropdownList runat="server" id="cboDEBIT_ACC" CssClass="form-control" /></div>
    </div>
<div class="form-row">
 <div class="form-group col-sm-2">
        <label for="inputAddress"><%=lbDEBIT_AMT %></label>
		</div>
		<div class="form-group col-sm-3">
        <dx:ASPxTextBox runat="server" id="txtDEBIT_AMT" CssClass="form-control" DisplayFormatString="n2" ClientInstanceName="txtDEBIT_AMT" />
    </div>

		<div class="form-group col-sm-2">
        <label for="Input"><%=lbOLD_CUST_BAL %></label>
		</div>
		<div class="form-group col-sm-3">
        <dx:ASPxTextBox  runat="server" id="txtOLD_CUST_BAL" CssClass="form-control" DisplayFormatString="n2"  Enabled="false" ClientInstanceName="txtOLD_CUST_BAL"/></div>
    </div>
<div class="form-row">
 <div class="form-group col-sm-2">
        <label for="inputAddress"><%=lbNEW_CUST_BAL %></label>
		</div>
		<div class="form-group col-sm-3">
        <dx:ASPxTextBox  runat="server" id="txtNEW_CUST_BAL" CssClass="form-control" DisplayFormatString="n2" Enabled="false" ClientInstanceName="txtNEW_CUST_BAL" />
    </div>
 <div class="form-group col-sm-2">
        <label for="inputAddress"><%=lbVALUE_DATE1 %></label>
		</div>
		<div class="form-group col-sm-3">
        <dx:ASPxDateEdit runat="server" id="txtVALUE_DATE1" CssClass="form-control" />
    </div>
</div>
<div class="form-row">
		<div class="form-group col-sm-2">
        <label for="Input"><%=lbTELLER_ID %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:TextBox runat="server" id="txtTELLER_ID" CssClass="form-control" Enabled="false" /></div>
 <div class="form-group col-sm-2">
        <label for="inputAddress"><%=lbCREDIT_CURR %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:DropdownList runat="server" id="cboCREDIT_CURR" CssClass="form-control" />
    </div>
</div>
<div class="form-row">
		<div class="form-group col-sm-2">
        <label for="Input"><%=lbCREDIT_ACC %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:DropdownList runat="server" id="cboCREDIT_ACC" CssClass="form-control" /></div>
 <div class="form-group col-sm-2">
        <label for="inputAddress"><%=lbAMT_CUST_BAL %></label>
		</div>
		<div class="form-group col-sm-3">
        <dx:ASPxTextBox  runat="server" id="txtAMT_CUST_BAL" CssClass="form-control" DisplayFormatString="n2" Enabled="false" ClientInstanceName="txtAMT_CUST_BAL"/>
    </div>
</div>
<div class="form-row">
		<div class="form-group col-sm-2">
        <label for="Input"><%=lbVALUE_DATE2 %></label>
		</div>
		<div class="form-group col-sm-3">
        <dx:ASPxDateEdit runat="server" id="txtVALUE_DATE2" CssClass="form-control" /></div>
		<div class="form-group col-sm-2">
        <label for="Input"><%=lbDESCIPTION %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:TextBox runat="server" id="txtDESCIPTION" CssClass="form-control" /></div>
    </div>
<div class="form-row">
 <div class="form-group col-sm-2">
        <label for="inputAddress"><%=lbTRANS_STATUS %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:DropdownList runat="server" id="cboTRANS_STATUS" CssClass="form-control" Enabled="false" />
    </div>
</div>
<asp:HiddenField runat="server" ID="hdAccount" />
<asp:HiddenField runat="server" ID="hdAmount" />
<asp:HiddenField runat="server" ID="hdOldAmount" />
<asp:HiddenField runat="server" ID="hdNewAmount" />
<script>
    $(document).ready(function () {
        var idAccount ='<%=idAccount%>';
        ChangeCFINO(idAccount);
    })
    $('#<%=txtDEBIT_AMT.ClientID%>').change(function () {
        var vl1 = txtOLD_CUST_BAL.GetText();
        var vl2 = txtDEBIT_AMT.GetText();
        txtNEW_CUST_BAL.SetText(parseFloat(vl1) - parseFloat(vl2));
        txtAMT_CUST_BAL.SetText(vl2);
        $('#<%=hdAmount.ClientID%>').val(parseFloat(vl2));
        $('#<%=hdOldAmount.ClientID%>').val(parseFloat(vl1));
        $('#<%=hdNewAmount.ClientID%>').val(parseFloat(vl1) - parseFloat(vl2));
   });
    function ChangeCFINO(id) {
        var obj = document.getElementById('<%= cboCFINO.ClientID %>');
        if (obj != null) {
            var vl = obj.options[obj.selectedIndex].value;
            $.ajax({
                type: "GET",
                dataType: "text",
                data: "CFINO=" + vl + '&TK=' + id,
                url: "/Services/GetTK.ashx",
                success: function (text) {
                    $('#<%=cboCUST_ACC.ClientID%>').html(text);
                }
            });
        }
    }
    function ChangeTK(id) {
        var obj = document.getElementById('<%=cboCUST_ACC.ClientID %>');
        var vl = obj.options[obj.selectedIndex].value;
        if (obj != null) {
            var vl = obj.options[obj.selectedIndex].value;
            $('#<%=hdAccount.ClientID%>').val(vl);
             $.ajax({
                 type: "GET",
                 dataType: "json",
                 data: "TK=" + vl,
                 url: "/Services/GetTKInfor.ashx",
                 success: function (text) {              
                     txtOLD_CUST_BAL.SetText(text.Value);
                }
            });
        }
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
                     <dx:ASPxButton ID="btnSave" runat="server" Text="Save" OnClick="btnSave_Click">
                         <ClientSideEvents Click="VerifiedValue" />                            
                                </dx:ASPxButton>
                </td>
             
                <td>
                     <dx:ASPxButton ID="btnSelect" runat="server" Text="Back">
                                <ClientSideEvents Click="ReturnToParentPage" />
                                </dx:ASPxButton>
                </td>
            </tr>
        </table>

   
    </form>
</body>
</html>
