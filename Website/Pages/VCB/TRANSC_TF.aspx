<%@ Page Language="VB" AutoEventWireup="false" Inherits="SV.Portal.UI.Modules.TRANSC_TF.Inc_Default,SV.Portal.UI.Modules" %>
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
        <label for="InputCFINO_DEBIT"><%=lbACC_DEBIT %></label>
		</div>
		<div class="form-group col-sm-2">
            <asp:TextBox runat="server" id="txtACC_DEBIT" CssClass="form-control"/>
        </div>
       <div class="form-group col-sm-1">                            
             <img src="/images/admin/find.gif" alt="0" border="0" width="16px" id="btnSearch1" />                                      
        </div>
    <div class="form-group col-sm-2">
        <label for="inputAddress"><%=lbCFINO_DEBIT %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:TextBox runat="server" id="txtCFINO_DEBIT" CssClass="form-control" ReadOnly="true" />
    </div>
</div>
<div class="form-row">
		<div class="form-group col-sm-2">
        <label for="InputTK"><%=lbCustName2 %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:TextBox runat="server" id="txtCustName" CssClass="form-control" ReadOnly="true" /></div>
        <div class="form-group col-sm-2">
            <label for="inputAddress"><%=lbADDRESS2 %></label>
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
        <label for="inputAddress"><%=lbNT4_DEBIT %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:TextBox runat="server" id="txtNT4_DEBIT" CssClass="form-control" ReadOnly="true" />
    </div>

</div>

<div class="form-row">
		<div class="form-group col-sm-2">
        <label for="InputAMT_DEBIT"><%=lbAMT_DEBIT %></label>
		</div>
		<div class="form-group col-sm-3">
        <dx:ASPxTextBox runat="server" id="txtAMT_DEBIT" CssClass="form-control" DisplayFormatString="n" ClientInstanceName="txtAMT_DEBIT" /></div>
        <div class="form-group col-sm-2">
        <label for="inputAddress"><%=lbCUST_BAL %></label>
		</div>
		<div class="form-group col-sm-3">
        <dx:ASPxTextBox runat="server" id="txtCUST_BAL" CssClass="form-control" ReadOnly="true" DisplayFormatString="n" ClientInstanceName="txtCUST_BAL" />
    </div>
</div>
          <div class="form-row">
              <div class="form-group col-sm-2">
        <label for="inputAddress"><%=lbMONEY %></label>
		</div>
              <div class="form-group col-sm-8">
                  <asp:Label runat="server" ID="lbMoneyString" ForeColor="Red"></asp:Label>
              </div>
          </div>
<div class="form-row">
		<div class="form-group col-sm-2">
        <label for="InputNEW_CUST_BAL"><%=lbNEW_CUST_BAL %></label>
		</div>
		<div class="form-group col-sm-3">
        <dx:ASPxTextBox runat="server" id="txtNEW_CUST_BAL" CssClass="form-control" ReadOnly="true"  DisplayFormatString="n" ClientInstanceName="txtNEW_CUST_BAL" /></div>
<div class="form-group col-sm-2">
        <label for="inputAddress"><%=lbVALUE_DATE %></label>
		</div>
		<div class="form-group col-sm-3">
        <dx:ASPxDateEdit runat="server" id="txtVALUE_DATE" CssClass="form-control" />
    </div>
</div>
    </div>
</div>
<div class="panel panel-primary">
      <div class="panel-heading"><%=lbPANEL2 %></div>
      <div class="panel-body">
<div class="form-row">
		<div class="form-group col-sm-2">
        <label for="InputCFINO_CREDIT"><%=lbCUST_ACC_CREDIT %></label>
		</div>
		        <div class="form-group col-sm-2">
                     <asp:TextBox runat="server" id="txtCUST_ACC_CREDIT" CssClass="form-control" />
		        </div>
                <div class="form-group col-sm-1">                           
                       <img src="/images/admin/find.gif" alt="0" border="0" width="16px" id="btnSearch2" />                          
                </div>
            <div class="form-group col-sm-2">
                <label for="inputAddress"><%=lbCFINO_CREDIT %></label>
		        </div>
		        <div class="form-group col-sm-3">
               <asp:TextBox runat="server" id="txtCFINO_CREDIT" CssClass="form-control" ReadOnly="true" />
            </div>

                     
        </div>
<div class="form-row">
<div class="form-group col-sm-2">
        <label for="inputAddress"><%=lbNT4_CREDIT %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:TextBox runat="server" id="txtNT4_CREDIT" CssClass="form-control" />
    </div>
  		<div class="form-group col-sm-2">
        <label for="InputTELLER_ID"><%=lbTELLER_ID %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:DropDownList runat="server" id="cboTELLER_ID" CssClass="form-control" /></div>

</div>

<div class="form-row">
		<div class="form-group col-sm-2">
        <label for="InputTK"><%=lbCUSTNAME2 %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:TextBox runat="server" id="txtCustName2" CssClass="form-control" ReadOnly="true" /></div>
        <div class="form-group col-sm-2">
            <label for="inputAddress"><%=lbADDRESS2 %></label>
		    </div>
		    <div class="form-group col-sm-3">
            <asp:TextBox runat="server" id="txtCustAddress2" CssClass="form-control" ReadOnly="true" />
        </div>
</div>
<div class="form-row">
        <div class="form-group col-sm-2">
        <label for="InputDEAL_RATE"><%=lbIsFee %></label>
		</div>
		<div class="form-group col-sm-3">        
            <asp:DropDownList runat="server" id="cboIsFee" CssClass="form-control">
                <asp:ListItem Text="Yes" Value="1"></asp:ListItem>
                <asp:ListItem Text="No" Value="0"></asp:ListItem>
            </asp:DropDownList>
		</div>
		<div class="form-group col-sm-2">
        <label for="InputDEAL_RATE"><%=lbFeeCode %></label>
		</div>
		<div class="form-group col-sm-3">        
            <asp:DropDownList runat="server" id="cboFeeCode" CssClass="form-control" onchange="javascript:ChangeFeeCode()"  />
		</div>
</div>
<div class="form-row">
		<div class="form-group col-sm-2">
        <label for="InputDEAL_RATE"><%=lbCHARGECOST %></label>
		</div>
		<div class="form-group col-sm-3">
        <dx:ASPxTextBox runat="server" id="txtCharge" CssClass="form-control" Text="0"  DisplayFormatString="n" ClientInstanceName="txtCharge" ReadOnly="true" />

		</div>
<div class="form-group col-sm-2">
        <label for="inputAddress"><%=lbTYPECHANGE %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:DropDownList runat="server" id="cboTypeCharge" CssClass="form-control">
            <asp:ListItem Value="0" Text="Phí người chuyển trả"></asp:ListItem>
            <asp:ListItem Value="1" Text="Phí người nhận trả"></asp:ListItem>
        </asp:DropDownList>
    </div>
</div>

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
<script>
    $(document).ready(function () {
        var idAccount1 = '<%=hdACCOUNT_DEBIT%>';
        var idAccount2 = '<%=hdACOUNT_CREBIT%>';     
    })    
    $('#<%=txtAMT_DEBIT.ClientID%>').change(function () {
        getCharge();
        SetValue();
    });
    $('#<%= cboTypeCharge.ClientID  %>').change(function () {
        getCharge();
       SetValue();       
     });
    $('#<%= txtCharge.ClientID %>').change(function () {      
       SetValue();       
    });
    $('#<%= cboIsFee.ClientID %>').change(function () {
        SetValue();
    });
    function SetValue()
    {        
        var objIsTypeChange = document.getElementById('<%= cboTypeCharge.ClientID %>');       
        var isTypeCharge = objIsTypeChange.options[objIsTypeChange.selectedIndex].value;

        var cboIsFee = document.getElementById('<%= cboIsFee.ClientID %>');
        var isFee = cboIsFee.options[cboIsFee.selectedIndex].value;

        var vl1 = txtCUST_BAL.GetText();
        var vl2 = txtAMT_DEBIT.GetText();
        var vl3 = txtCharge.GetText();
        vl3 = parseFloat(vl3.replace(/,/g, '.'));
       // vl2 = parseFloat(vl2.replace(/,/g, '.'));
       // vl1 = parseFloat(vl1.replace(/,/g, '.'));
        $('#<%=hdTYPECHARGE.ClientID%>').val(isTypeCharge);
        $('#<%=hdCUST_BAL.ClientID%>').val(vl1);
        if (isFee=='1') {            
            if (isTypeCharge == "0") {
                txtNEW_CUST_BAL.SetText(parseFloat(vl1) - parseFloat(vl2) - parseFloat(vl3));
                txtAMT_CREDIT.SetText(vl2);
                $('#<%=hdNEW_CUST_BAL.ClientID%>').val(txtNEW_CUST_BAL.GetText());
                $('#<%=hdCUST_BAL.ClientID%>').val(vl1);

            }
            else {
                txtNEW_CUST_BAL.SetText(parseFloat(vl1) - parseFloat(vl2));
                txtAMT_CREDIT.SetText(parseFloat(vl2) - parseFloat(vl3));
                $('#<%=hdNEW_CUST_BAL.ClientID%>').val(txtNEW_CUST_BAL.GetText());

            }

            $('#<%=cboTypeCharge.ClientID%>').attr('disabled', false);
            $('#<%=cboFeeCode.ClientID%>').attr('disabled', false);
            $('#<%=txtCharge.ClientID%>').attr("readonly", false);
        }
        else {            
            txtNEW_CUST_BAL.SetText(parseFloat(vl1) - parseFloat(vl2));
            txtAMT_CREDIT.SetText(vl2);
            $('#<%=hdNEW_CUST_BAL.ClientID%>').val(txtNEW_CUST_BAL.GetText());
            $('#<%=hdCUST_BAL.ClientID%>').val(vl1);

            $('#<%=cboTypeCharge.ClientID%>').attr('disabled', true);
            $('#<%=cboFeeCode.ClientID%>').attr('disabled', true);
            $('#<%=txtCharge.ClientID%>').attr("readonly", true);
        }
        $.ajax({
            type: "GET",
            dataType: "text",
            data: "NUM=" + (parseInt(vl2)),
            url: "/Services/GetMoneybyString.ashx",
            success: function (text) {
                $('#<%=lbMoneyString.ClientID%>').text(text);
             }
         });
       
    }
    function ChangeFeeCode() {
        getCharge();
        SetValue();
    }
    function getCharge() {
        var cboIsFee = document.getElementById('<%= cboIsFee.ClientID %>');
        var isFee = cboIsFee.options[cboIsFee.selectedIndex].value;
        if (isFee == "1") {
            var CURR_SOURCE = $('#<%=txtNT4_CREDIT.ClientID%>').val();
            var objFeeCode = document.getElementById('<%= cboFeeCode.ClientID %>');
            var amount = txtAMT_DEBIT.GetText();
            var ChargeCodevl = objFeeCode.options[objFeeCode.selectedIndex].value;
            $.ajax({
                type: "GET",
                dataType: "text",
                data: "CURR=" + CURR_SOURCE + "&CURR0=" + CURR_SOURCE + "&code=D2&FeeCode=" + ChargeCodevl + "&Amount=" + amount,
                url: "/Services/GetExchange.ashx",
                success: function (text) {
                    txtCharge.SetText(text.split('|')[1]);
                    SetValue();
                }
            });
        }
        else {
            txtCharge.SetText("0");
            SetValue();
        }
    }
      
    $('#btnSearch1').click(function () {        
        var vl = $('#<%= txtACC_DEBIT.ClientID%>').val();
        var CIFNO1 = '';
        $.ajax({
            type: "GET",
            dataType: "json",
            data: "TK=" + vl,
            url: "/Services/GetTKInfor.ashx",
            success: function (text) {
                if (text.TKTYPE == "D") {
                    CIFNO1 = text.CFNO;
                    $('#<%=hdAccount1.ClientID%>').val(CIFNO1);
                    $('#<%=txtCFINO_DEBIT.ClientID%>').val(CIFNO1);
                    $('#<%=txtACC_TYPE.ClientID%>').val(text.TKTYPE);
                    $('#<%=txtNT4_DEBIT.ClientID%>').val(text.NT4);
                    $('#<%=hdACCTYPE.ClientID%>').val(text.TKTYPE);                    
                    $('#<%=hdCURR.ClientID%>').val(text.NT4);
                    $('#<%=txtCustName.ClientID%>').val(text.CUSTNAME);
                    $('#<%=txtAddress.ClientID%>').val(text.ADDRESS);
                    txtCUST_BAL.SetText(text.Value);
                    $('#<%=txtNT4_CREDIT.ClientID%>').val(text.NT4);
                    
              <%--  $('#<%=lbMoneyString.ClientID%>').val(text.Value);--%>
                }
                else {
                    alert("Không phải tài khoản Deposit!");
                }
            }
        });       
     })
     $('#btnSearch2').click(function () {
         var vl = $('#<%= txtCUST_ACC_CREDIT.ClientID%>').val();       
         var CIF2 = '';
            $.ajax({
                type: "GET",
                dataType: "json",
                data: "TK=" + vl,
                url: "/Services/GetTKInfor.ashx",
                success: function (text) {
                   // if (text.TKTYPE == "D") {
                        CIF2 = text.CFNO;
                        $('#<%=txtCFINO_CREDIT.ClientID%>').val(CIF2);
                        $('#<%=hdAccount2.ClientID%>').val(CIF2);
                        $('#<%=txtCustName2.ClientID%>').val(text.CUSTNAME);
                        $('#<%=txtCustAddress2.ClientID%>').val(text.ADDRESS);
                        $('#<%=hdAccount2.ClientID%>').val(CIF2);
                  //  }
                  //  else
                 //   {
                 //       alert("Không phải tài khoản Deposit!");
                 //   }
                }
            });        
             
     })
</script>


    </div>
    </form>
</body>
</html>
