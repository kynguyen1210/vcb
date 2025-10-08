<%@ Page Language="VB" AutoEventWireup="false" Inherits="SV.Portal.UI.Modules.TRANSC.Inc_Default_D,SV.Portal.UI.Modules" %>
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
             if (txtAMOUNT_DEP.GetText() == '') {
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
    <div class="panel panel-primary">
      <div class="panel-heading"><%=lbPANEL1 %></div>
      <div class="panel-body">
        <div class="form-row">
    		<div class="form-group col-sm-2">
        <label for="InputCFINO"><%=lbCUST_ACC %></label>
		</div>
		<div class="form-group col-sm-2">
            <asp:TextBox runat="server" id="txtCUST_ACC" CssClass="form-control" />
        </div>
        <div class="form-group col-sm-1">                        
            <img src="/images/admin/find.gif" alt="0" border="0" width="16px" id="btnSearch" />                                 
        </div>
    <div class="form-group col-sm-2">
     <label for="inputAddress"><%=lbCFINO %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:TextBox runat="server" id="txtCFINO" CssClass="form-control" ReadOnly="true" />
    </div>
</div>
        <div class="form-row">
		<div class="form-group col-sm-2">
        <label for="InputTK"><%=lbCUSTNAME %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:TextBox runat="server" id="txtCustName" CssClass="form-control" ReadOnly="true" /></div>
        <div class="form-group col-sm-2">
            <label for="inputAddress"><%=lbADDRESS %></label>
		    </div>
		    <div class="form-group col-sm-3">
            <asp:TextBox runat="server" id="txtAddress" CssClass="form-control" ReadOnly="true" />
        </div>
</div>
<div class="form-row">    


    <div class="form-group col-sm-2">
        <label for="InputACC_TYPE"><%=lbACC_TYPE %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:TextBox runat="server" id="txtACC_TYPE" CssClass="form-control" ReadOnly="true" /></div>
    <div class="form-group col-sm-2">
        <label for="inputAddress"><%=lbNT4 %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:TextBox runat="server" id="txtNT4" CssClass="form-control" ReadOnly="true" />
    </div>
</div>
      </div>
</div>
<div class="panel panel-primary">
      <div class="panel-heading"><%=lbPANEL2 %></div>
      <div class="panel-body">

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

<div class="form-row">
		<div class="form-group col-sm-2">
        <label for="InputTELLER_ID"><%=lbTELLER_ID %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:DropDownList runat="server" id="cboTELLER_ID" CssClass="form-control" /></div>
<div class="form-group col-sm-2">
        <label for="inputAddress"><%=lbCURR_DEP %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:TextBox runat="server" id="txtCURR_DEP" CssClass="form-control" Enabled="false" />
    </div>
</div>
<div class="form-row">
		
<div class="form-group col-sm-2">
        <label for="inputAddress"><%=lbAMOUNT_DEP %></label>
		</div>
		<div class="form-group col-sm-3">
        <dx:ASPxTextBox runat="server" id="txtAMOUNT_DEP" CssClass="form-control" DisplayFormatString="n" ClientInstanceName="txtAMOUNT_DEP" />
    </div>
    <div class="form-group col-sm-2">
        <label for="inputAddress"><%=lbWAIVE_CHARGE %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:DropDownList runat="server" id="cboWAIVE_CHARGE" CssClass="form-control" />
    </div>
</div>
<div class="form-row">
		<div class="form-group col-sm-2">
        <label for="InputDEAL_RATE"><%=lbDEAL_RATE %></label>
		</div>
		<div class="form-group col-sm-3">
        <dx:ASPxTextBox runat="server" id="txtDEAL_RATE" Text="1" CssClass="form-control" ReadOnly="true" ClientInstanceName="txtDEAL_RATE" DisplayFormatString="n" /></div>

<div class="form-group col-sm-2">
        <label for="InputCASH_ACC"><%=lbFeeCode %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:DropDownList runat="server" id="cboFeeCode" CssClass="form-control" onchange="javascript:ChangeFeeCode()" /></div>
</div>
<div class="form-row">
		<div class="form-group col-sm-2">
        <label for="InputDEAL_RATE"><%=lbCHARGECOST %></label>
		</div>
		<div class="form-group col-sm-3">
        <dx:ASPxTextBox runat="server" id="txtCharge" Text="0" CssClass="form-control" ClientInstanceName="txtCharge" DisplayFormatString="n" ReadOnly="true"/></div>
<div class="form-group col-sm-2">
        <label for="inputAddress"><%=lbTYPECHANGE %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:DropDownList runat="server" id="cboTypeCharge" CssClass="form-control">
            <asp:ListItem Value="0" Text="Phí trong (Include)"></asp:ListItem>
            <asp:ListItem Value="1" Text="Phí ngoài (Exclude)"></asp:ListItem>
        </asp:DropDownList>
    </div>
</div>
<div class="form-row">
<%--        <div class="form-group col-sm-2">
        <label for="inputAddress"><%=lbAMT_PAID_TO_CUST %></label>
		</div>
		<div class="form-group col-sm-3">
        <dx:ASPxTextBox runat="server" id="txtAMT_PAID_TO_CUST" CssClass="form-control" ReadOnly="true" ClientInstanceName="txtAMT_PAID_TO_CUST" DisplayFormatString="n" />
   
        </div> --%>
        <div class="form-group col-sm-2">
        <label for="inputAddress"><%=lbBPCODE %></label>
		</div>
		<div class="form-group col-sm-8">
        <dx:ASPxTextBox runat="server" id="txtBPCode" CssClass="form-control" ReadOnly="true" ClientInstanceName="txtBPCode" DisplayFormatString="n" />
        
    </div>
</div>
            <div class="form-row">
              <div class="form-group col-sm-2">
        <label for="inputAddress"><%=lbMoney %></label>
		</div>
              <div class="form-group col-sm-8">
                  <asp:Label runat="server" ID="lbMoneyString" ForeColor="Red"></asp:Label>
              </div>
          </div>
            <div class="form-row">
		<div class="form-group col-sm-2">
        <label for="InputCUST_BAL"><%=lbCUST_BAL %></label>
		</div>
		<div class="form-group col-sm-3">
        <dx:ASPxTextBox runat="server" id="txtCUST_BAL" CssClass="form-control" ReadOnly="true" ClientInstanceName="txtCUST_BAL" DisplayFormatString="n" /></div>
        <div class="form-group col-sm-2">
        <label for="inputAddress"><%=lbNEW_CUST_BAL %></label>
		</div>
		<div class="form-group col-sm-3">
        <dx:ASPxTextBox runat="server" id="txtNEW_CUST_BAL" CssClass="form-control" ReadOnly="true" ClientInstanceName="txtNEW_CUST_BAL" DisplayFormatString="n" />
    </div>
</div>
 <div class="form-row">
		<div class="form-group col-sm-2">
        <label for="InputDESCIPTION"><%=lbPERSON_TRANSC %></label>
		</div>
		<div class="form-group col-sm-8">
        <asp:TextBox runat="server" id="txtPERSON_TRANSC" CssClass="form-control" /></div>
     <%--   <div class="form-group col-sm-2">
        <label for="inputAddress"><%=lbTYPEBANK %></label>
		</div>
		<div class="form-group col-sm-3">

        <asp:CheckBox runat="server" id="chkTYPEBANK" Text="Tick chọn nếu cùng hệ thống" />
    </div>--%>
</div>

<div class="form-row">
		<div class="form-group col-sm-2">
        <label for="InputDESCIPTION"><%=lbDESCIPTION %></label>
		</div>
		<div class="form-group col-sm-8">
        <asp:TextBox runat="server" id="txtDESCIPTION" CssClass="form-control" /></div>

</div>
        

      </div>
</div>
<asp:HiddenField runat="server" ID="hdAccount" />
<asp:HiddenField runat="server" ID="hdACCTYPE" />
<asp:HiddenField runat="server" ID="hdCIF" />
<asp:HiddenField runat="server" ID="hdCURR" />
<asp:HiddenField runat="server" ID="hdWAIVE_CHARGE" />
<asp:HiddenField runat="server" ID="hdTYPECHARGE" />
<asp:HiddenField runat="server" ID="hdBPCODE" />
<asp:HiddenField runat="server" ID="hdAMT_PAID_TO_CUST" />
<asp:HiddenField runat="server" ID="hdCUST_BAL" />
<asp:HiddenField runat="server" ID="hdNEW_CUST_BAL" />

<script>
    var AT = '<%=AT%>';
    var TK = '<%=TK%>';
    $(document).ready(function () {
        var idAccount = '<%=idAccount%>';
        if (idAccount == '') {
            idAccount = TK;            
        }       
    })
    $('#<%=txtAMOUNT_DEP.ClientID%>').change(function () {        
        SetValue();
      });
    $('#<%=txtCharge.ClientID%>').change(function () {       
        SetValue();
       });
    $('#<%=txtDEAL_RATE.ClientID%>').change(function () {
       
        SetValue();       
       });
    $('#<%= cboWAIVE_CHARGE.ClientID %>').change(function () {
         SetValue();       
    });
    $('#<%= cboTypeCharge.ClientID %>').change(function () {       
       SetValue();       
    });
 

    function SetValue()
    {
             
        getCharge();
        
    }
    function ChangeFeeCode() {
        getCharge();
   }
    $('#btnSearch').click(function () {
        
         var vl = $('#<%= txtCUST_ACC.ClientID%>').val();    
            $.ajax({
                type: "GET",
                dataType: "json",
                data: "TK=" + vl,
                url: "/Services/GetTKInfor.ashx",
                success: function (text) {
                    
                    $('#<%=txtCustName.ClientID%>').val(text.CUSTNAME);
                    $('#<%=txtAddress.ClientID%>').val(text.ADDRESS);                   
                    $('#<%= txtCFINO.ClientID %>').val(text.CFNO); 
                    $('#<%= hdCIF.ClientID %>').val(text.CFNO);     
                    if (text.TKTYPE == "D") {
                        $('#<%=txtACC_TYPE.ClientID%>').val('Tài khoản thanh toán');
                    }
                    else
                    {
                        if (text.TKTYPE == "T") {
                             $('#<%=txtACC_TYPE.ClientID%>').val('Tài khoản tiết kiệm có kỳ hạn');
                        }
                        else
                             $('#<%=txtACC_TYPE.ClientID%>').val('Tài khoản vay');
                    }
                    $('#<%=txtNT4.ClientID%>').val(text.NT4);
                    $('#<%=txtCURR_DEP.ClientID%>').val(text.NT4);
                    $('#<%=hdACCTYPE.ClientID%>').val(text.TKTYPE);
                    $('#<%=hdCURR.ClientID%>').val(text.NT4);
                    txtCUST_BAL.SetText(text.Value);
                    $('#<%=hdCUST_BAL.ClientID%>').val(text.Value);
                    getCharge();
                }
            });           
             
    }) 
    function getCharge() {
        var CURR_SOURCE = $('#<%=txtNT4.ClientID%>').val();
        var objFeeCode = document.getElementById('<%= cboFeeCode.ClientID %>');
        var amount = txtAMOUNT_DEP.GetText();
        var ChargeCodevl = objFeeCode.options[objFeeCode.selectedIndex].value;
        $.ajax({
            type: "GET",
            dataType: "text",
            data: "CURR=" + CURR_SOURCE + "&CURR0=" + CURR_SOURCE + "&code=D2&FeeCode=" + ChargeCodevl + "&Amount="+ amount,
            url: "/Services/GetExchange.ashx",
            success: function (text) {
                txtCharge.SetText(text.split('|')[1]);
                GetValue();
            }
        });
    }
    function SetMoneyText(num)
    {        
        $.ajax({
            type: "GET",
            dataType: "text",
            data: "NUM=" + num,
            url: "/Services/GetMoneybyString.ashx",
            success: function (text) {                
                $('#<%=lbMoneyString.ClientID%>').text(text);
            }
        });
    }
    function GetValue()
    {
        var objIsCharge = document.getElementById('<%= cboWAIVE_CHARGE.ClientID %>');
        var objIsTypeChange = document.getElementById('<%= cboTypeCharge.ClientID %>');
        var isCharge = objIsCharge.options[objIsCharge.selectedIndex].value;
        var isTypeCharge = objIsTypeChange.options[objIsTypeChange.selectedIndex].value;
        var vl1 = txtAMOUNT_DEP.GetText();
        var vl2 = txtDEAL_RATE.GetText();
        var vlOld = txtCUST_BAL.GetText();
        var vl3 = txtCharge.GetText();
        if (vl2 == '') vl2 = 1;
        if (vlOld == '') vlOld = 0;
        if (vl3 == '') vl3 = 0;
        var totalAMTCust = 0;
        var totalReceipt = 0

        vl2 = parseFloat(vl2.replace(/,/g, '.'));
        vl3 = txtCharge.GetText();
        vl3 = parseFloat(vl3.replace(/,/g, '.'));                
        if (isCharge == "1") {
            if (isTypeCharge == "0")// phí trong
            {
                totalReceipt = (parseFloat(vl1) - parseFloat(vl3))
                totalAMTCust = (parseFloat(totalReceipt)) * parseFloat(vl2);
                $('#<%=hdNEW_CUST_BAL.ClientID%>').val(totalAMTCust + parseFloat(vlOld));
                $('#<%=hdAMT_PAID_TO_CUST.ClientID%>').val(totalReceipt);
                txtNEW_CUST_BAL.SetText(totalAMTCust + parseFloat(vlOld));
            }
            else // phi ngoai
            {
                totalReceipt = (parseFloat(vl1)) + parseFloat(vl3);
                totalAMTCust = (parseFloat(totalReceipt)) * parseFloat(vl2);
                $('#<%=hdNEW_CUST_BAL.ClientID%>').val((parseFloat(vl1)) + parseFloat(vlOld));
                $('#<%=hdAMT_PAID_TO_CUST.ClientID%>').val(parseFloat(vl1));
                txtNEW_CUST_BAL.SetText((parseFloat(vl1)) + parseFloat(vlOld));
            }
            $('#<%=cboTypeCharge.ClientID%>').attr('disabled', false);
            $('#<%=cboFeeCode.ClientID%>').attr('disabled', false);
            $('#<%=txtCharge.ClientID%>').attr("readonly", false);
        }
        else
        {
            totalReceipt = (parseFloat(vl1));
            totalAMTCust = totalReceipt;
            txtCharge.SetText(0);
            $('#<%=hdNEW_CUST_BAL.ClientID%>').val(totalReceipt + parseFloat(vlOld));
            $('#<%=hdAMT_PAID_TO_CUST.ClientID%>').val(parseFloat(vl1));
            txtNEW_CUST_BAL.SetText(totalReceipt + parseFloat(vlOld));

            $('#<%=cboTypeCharge.ClientID%>').attr('disabled', true);
            $('#<%=cboFeeCode.ClientID%>').attr('disabled', true);
            $('#<%=txtCharge.ClientID%>').attr("readonly", true);
        }
        
        txtBPCode.SetText(totalReceipt); 
        $('#<%=hdBPCODE.ClientID%>').val(totalReceipt);      
        $('#<%=hdWAIVE_CHARGE.ClientID%>').val(isCharge);
        $('#<%=hdTYPECHARGE.ClientID%>').val(isTypeCharge);
        SetMoneyText(txtBPCode.GetText());
    }
       
</script>


        <table>
            <tr>
                <td>
                     <dx:ASPxButton ID="btnSave" runat="server" Text="Submit" OnClick="btnSave_Click">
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
    </div>
    </form>
</body>
</html>
