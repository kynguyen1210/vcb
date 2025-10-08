<%@ Page Language="VB" AutoEventWireup="false" Inherits="SV.Portal.UI.Modules.TRANSC_CITAD.Inc_Default1,SV.Portal.UI.Modules" %>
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
         function VerifiedValue(s, e) {
             if (txtAMT_DEBIT.GetText() == '') {
                 alert('Hãy nhập đầy đủ số liệu tiền');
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
        <label for="InputSCT"><%=lbSCT %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:TextBox runat="server" id="txtSCT" CssClass="form-control" /></div>
<div class="form-group col-sm-2">
        <label for="inputAddress"><%=lbCTDATE %></label>
		</div>
		<div class="form-group col-sm-3">
        <dx:ASPxDateEdit runat="server" id="txtCTDATE" CssClass="form-control" />
    </div>
</div>
<div class="panel panel-primary">
      <div class="panel-heading"><%=lbPANEL2 %></div>
      <div class="panel-body">

<div class="form-row">
		<div class="form-group col-sm-2">
        <label for="InputTK"><%=lbCustName2 %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:TextBox runat="server" id="txtCustName" CssClass="form-control" /></div>
        <div class="form-group col-sm-2">
            <label for="inputAddress"><%=lbADDRESS2 %></label>
		    </div>
		    <div class="form-group col-sm-3">
            <asp:TextBox runat="server" id="txtCustAddress" CssClass="form-control" />
        </div>
</div>
<div class="form-row">
		<div class="form-group col-sm-2">
        <label for="InputTK"><%=lbDOCID %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:TextBox runat="server" id="txtDOCID" CssClass="form-control" /></div>
        <div class="form-group col-sm-2">
            <label for="inputAddress"><%=lbDOCTYPE %></label>
		    </div>
		    <div class="form-group col-sm-3">
            <asp:DropDownList runat="server" id="cboDOCTYPE" CssClass="form-control" />
        </div>
</div>
<div class="form-row">
		<div class="form-group col-sm-2">
        <label for="InputAMT_DEBIT"><%=lbAMT_DEBIT %></label>
		</div>
		<div class="form-group col-sm-3">
        <dx:ASPxTextBox runat="server" id="txtAMT_DEBIT" CssClass="form-control" DisplayFormatString="n" ClientInstanceName="txtAMT_DEBIT" /></div>
     <div class="form-group col-sm-2">
        <label for="inputAddress"><%=lbNT4_DEBIT %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:DropDownList runat="server" id="cboNT4_DEBIT" CssClass="form-control" />
    </div>
</div>

    </div>
</div>
<div class="panel panel-primary">
      <div class="panel-heading"><%=lbPANEL2 %></div>
      <div class="panel-body">
<div class="form-row">
		<div class="form-group col-sm-2">
        <label for="InputCFINO_CREDIT"><%=lbBenAccount %></label>
		</div>
		        <div class="form-group col-sm-3">
                     <asp:TextBox runat="server" id="txtBenAccount" CssClass="form-control" />
		        </div>            
            <div class="form-group col-sm-2">
                <label for="inputAddress"><%=lbBenCode %></label>
		        </div>
		        <div class="form-group col-sm-3">
               <asp:TextBox runat="server" id="txtBenCode" CssClass="form-control" />
            </div>

                     
        </div>
<div class="form-row">
    	<div class="form-group col-sm-2">
        <label for="InputTELLER_ID"><%=lbProvince %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:DropDownList runat="server" id="cboProvince" CssClass="form-control" onchange="javascript:ChangeProvince('')" /></div>
<div class="form-group col-sm-2">
        <label for="inputAddress"><%=lbBank %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:DropDownList runat="server" id="cboBank" CssClass="form-control" onchange="javascript:ChangeBank()" />
    </div>
</div>
<div class="form-row">
    	<div class="form-group col-sm-2">
        <label for="InputTELLER_ID"><%=lbIS_WAIVE_CHARGE %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:DropDownList runat="server" id="cboIsWaiveCharge" CssClass="form-control" onchange="javascript:ChangeValue()">            
            <asp:ListItem Text="Yes" Value="1"></asp:ListItem>
            <asp:ListItem Text="No" Value="0"></asp:ListItem>
        </asp:DropDownList></div>
<div class="form-group col-sm-2">
        <label for="inputAddress"><%=lbChargeType %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:DropDownList runat="server" id="cboChargeType" CssClass="form-control" onchange="javascript:ChangeValue()">
            <asp:ListItem Text="" Value=""></asp:ListItem>
            <asp:ListItem Text="Exclude" Value="0"></asp:ListItem>
            <asp:ListItem Text="Include" Value="1"></asp:ListItem>
        </asp:DropDownList>
    </div>
</div>
<div class="form-row">
    	<div class="form-group col-sm-2">
        <label for="InputTELLER_ID"><%=lbFeeCode %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:DropDownList runat="server" id="cboFeeCode" CssClass="form-control"  onchange="javascript:ChangeFeeCode()">          
        </asp:DropDownList></div>
<div class="form-group col-sm-2">
        <label for="inputAddress"><%=lbCHARGECOST %></label>
		</div>
		<div class="form-group col-sm-3">
        <dx:ASPxTextBox runat="server" ID="txtChargeCost" Text="0" ClientInstanceName="txtChargeCost"  CssClass="form-control" onchange="javascript:ChangeValue()" ReadOnly="true"></dx:ASPxTextBox>
    </div>
</div>
<%--<div class="form-row">
		<div class="form-group col-sm-2">
        <label for="InputTK"><%=lbCUSTNAME2 %></label>
		</div>
		<div class="form-group col-sm-10">
        <asp:TextBox runat="server" id="txtCustName2" CssClass="form-control" /></div>
        
</div>--%>
<div class="form-row">
		<div class="form-group col-sm-2">
        <label for="InputAMT_CREDIT"><%=lbAMT_CREDIT %></label>
		</div>
		<div class="form-group col-sm-3">
        <dx:ASPxTextBox runat="server" id="txtAMT_CREDIT" CssClass="form-control"  DisplayFormatString="n" ClientInstanceName="txtAMT_CREDIT" /></div>
    <div class="form-group col-sm-2">
        <label for="inputAddress"><%=lbTRANS_STATUS %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:DropDownList runat="server" id="cboTRANS_STATUS" CssClass="form-control" Enabled="false" />
    </div>
</div>
<div class="form-row">
    <div class="form-group col-sm-10">
        <b>Thông tin người nhận</b>
        </div>
</div>
<div class="form-row">
		<div class="form-group col-sm-2">
        <label for="InputAMT_CREDIT"><%=lbPAYEE_NAME %></label>
		</div>
		<div class="form-group col-sm-8">
        <dx:ASPxTextBox runat="server" id="txtPAYEE_NAME" CssClass="form-control"/></div>   
</div>
<div class="form-row">
		<div class="form-group col-sm-2">
        <label for="InputAMT_CREDIT"><%=lbID_PP %></label>
		</div>
		<div class="form-group col-sm-3">
        <dx:ASPxTextBox runat="server" id="txtID_PP" CssClass="form-control"/></div>
    <div class="form-group col-sm-2">
        <label for="inputAddress"><%=lbDOC_TYPE %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:DropDownList runat="server" id="cboDOC_TYPE" CssClass="form-control" />
    </div>
</div>
<div class="form-row">
		<div class="form-group col-sm-2">
        <label for="InputAMT_CREDIT"><%=lbISSUE_DATE %></label>
		</div>
		<div class="form-group col-sm-3">
        <dx:ASPxDateEdit runat="server" id="txtISSUE_DATE" CssClass="form-control"/></div>
    <div class="form-group col-sm-2">
        <label for="inputAddress"><%=lbISSUE_PLACE %></label>
		</div>
		<div class="form-group col-sm-3">
        <dx:ASPxTextBox runat="server" id="txtISSUE_PLACE" CssClass="form-control" />
    </div>
</div>
<div class="form-row">
		<div class="form-group col-sm-2">
        <label for="InputDESCIPTION"><%=lbDESCIPTION %></label>
		</div>
		<div class="form-group col-sm-8">
        <asp:TextBox runat="server" id="txtDESCIPTION" CssClass="form-control" /></div>

</div>
           <table>
            <tr>
                <td>
                     <dx:ASPxButton ID="btnSave" runat="server" Text="Submit" OnClick="btnSave_Click">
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
          </div>
    </div>

<asp:HiddenField runat="server" ID="hdAccount1" />
<asp:HiddenField runat="server" ID="hdAccount2" />
<asp:HiddenField runat="server" ID="hdACCTYPE" />
<asp:HiddenField runat="server" ID="hdCURR" />
<asp:HiddenField runat="server" ID="hdTYPECHARGE" />
<asp:HiddenField runat="server" ID="hdCUST_BAL" />
<asp:HiddenField runat="server" ID="hdNEW_CUST_BAL" />
<asp:HiddenField runat="server" ID="hdBank" />
<script>
    $(document).ready(function () {
        var idAccount1 = '<%=hdACCOUNT_DEBIT%>';
        var idAccount2 = '<%=hdACOUNT_CREBIT%>';    
        ChangeProvince($('#<%=hdBank.ClientID%>').val());
    })    
    $('#<%=txtAMT_DEBIT.ClientID%>').change(function () {       
        SetValue();
    });
    function ChangeValue() {
        SetValue();
    }
    function ChangeProvince(bankid) {       
        var cboProvince = document.getElementById('<%= cboProvince.ClientID %>');
        var vl = cboProvince.options[cboProvince.selectedIndex].value;      
        $.ajax({
            type: "GET",
            dataType: "text",
            data: "ProId=" + vl + "&Bankid=" + bankid,
            url: "/Services/GetBankByProv.ashx",
            success: function (text) {
                $('#<%=cboBank.ClientID%>').html(text);
            }
        });
    }
    function ChangeBank() {
        var cboBank = document.getElementById('<%= cboBank.ClientID %>');
        var vl = cboBank.options[cboBank.selectedIndex].value;
        $('#<%=hdBank.ClientID%>').val(vl);
    }
    function SetValue()
    {       
        var cboIsCharge = document.getElementById('<%= cboIsWaiveCharge.ClientID %>');
        var vlIsCharge = cboIsCharge.options[cboIsCharge.selectedIndex].value;

        var cboChargeType = document.getElementById('<%= cboChargeType.ClientID %>');
        var vlChargeType = cboChargeType.options[cboChargeType.selectedIndex].value;

        var vl1 = parseFloat(txtAMT_DEBIT.GetText());
        var vl2 = parseFloat(txtChargeCost.GetText());

        if (vlIsCharge == '1') {
            if (vlChargeType == '0') {
                txtAMT_CREDIT.SetText(vl1); 
            }
            else {
                txtAMT_CREDIT.SetText(vl1 - vl2); 
            }  

            $('#<%=cboChargeType.ClientID%>').attr('disabled', false);
            $('#<%=cboFeeCode.ClientID%>').attr('disabled', false);
            $('#<%=txtChargeCost.ClientID%>').attr("readonly", false);
        }
        else {           
            txtAMT_CREDIT.SetText(vl1); 

            $('#<%=cboChargeType.ClientID%>').attr('disabled', true);
            $('#<%=cboFeeCode.ClientID%>').attr('disabled', true);
            $('#<%=txtChargeCost.ClientID%>').attr("readonly", true);
        }        
    }
    function ChangeFeeCode() {
        var CURR_SOURCE = 'VND';
        var objFeeCode = document.getElementById('<%= cboFeeCode.ClientID %>');
        var ChargeCodevl = objFeeCode.options[objFeeCode.selectedIndex].value;
        var amount = txtAMT_DEBIT.GetText();
        
        $.ajax({
            type: "GET",
            dataType: "text",
            data: "CURR=" + CURR_SOURCE + "&CURR0=" + CURR_SOURCE + "&code=D2&FeeCode=" + ChargeCodevl + "&Amount=" + amount,
            url: "/Services/GetExchange.ashx",
            success: function (text) {
                txtChargeCost.SetText(text.split('|')[1]);
                SetValue();
            }
        });
    }
    
    
</script>


    </div>
    </form>
</body>
</html>
