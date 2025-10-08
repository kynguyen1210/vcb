<%@ Page Language="VB" AutoEventWireup="false" Inherits="SV.Portal.UI.Modules.CHEQUE_TRANFER.Page_CHEQUE_TRANFER,SV.Portal.UI.Modules" %>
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
             
             
                 if (txtDEBIT_AMOUNT.GetText() == '') {
                     alert('Hãy nhập đầy đủ số liệu debit');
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
        <label for="InputNCT"><%=lbNCT %></label>
		</div>
		<div class="form-group col-sm-3">
        <dx:ASPxDateEdit runat="server" id="txtNCT" CssClass="form-control" Enabled="false" /></div>
</div>
<div class="form-row">
    <div class="form-group col-sm-10">
        <b>Debit Account</b>
    </div>
</div>
<div class="form-row">
    <div class="form-group col-sm-2">
        <label for="inputAddress"><%=lbDEBIT_ACC %></label>
		</div>
		<div class="form-group col-sm-2">
        <dx:ASPxTextBox runat="server" id="txtDEBIT_ACC" CssClass="form-control" ClientInstanceName="txtDEBIT_ACC"  />
    </div>
      <div class="form-group col-sm-1">                        
            <img src="/images/admin/find.gif" alt="0" border="0" width="16px" id="btnSearch" />                                 
        </div>
    <div class="form-group col-sm-2">
        <label for="inputAddress"><%=lbDEBIT_CFINO %></label>
		</div>
<div class="form-group col-sm-3">
        <asp:TextBox runat="server" id="txtDEBIT_CFINO" CssClass="form-control" Enabled="false"  />
    </div>
</div>
<div class="form-row">
		<div class="form-group col-sm-2">
        <label for="InputTK"><%= lbCustName %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:TextBox runat="server" id="txtCustName" CssClass="form-control" ReadOnly="true"  /></div>
        <div class="form-group col-sm-2">
            <label for="inputAddress"><%=lbCustAddress %></label>
		    </div>
		    <div class="form-group col-sm-3">
            <asp:TextBox runat="server" id="txtCustAddress" CssClass="form-control" ReadOnly="true"  />
        </div>
</div>
<div class="form-row">
		<div class="form-group col-sm-2">
        <label for="InputDEBIT_CURR"><%=lbDEBIT_CURR %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:TextBox runat="server" id="txtDEBIT_CURR" CssClass="form-control" /></div>
    <div class="form-group col-sm-2">
        <label for="inputAddress"><%=lbOLD_CUST_BLAN %></label>
		</div>
		<div class="form-group col-sm-3">
        <dx:ASPxTextBox runat="server" id="txtOLD_CUST_BLAN" CssClass="form-control" DisplayFormatString="n2" ClientInstanceName="txtOLD_CUST_BLAN" Enabled="false" />
    </div>
</div>
<div class="form-row">
		<div class="form-group col-sm-2">
        <label for="InputDEBIT_AMOUNT"><%=lbDEBIT_AMOUNT %></label>
		</div>
		<div class="form-group col-sm-3">
        <dx:ASPxTextBox runat="server" id="txtDEBIT_AMOUNT" CssClass="form-control" DisplayFormatString="n2" ClientInstanceName="txtDEBIT_AMOUNT" /></div>
    		<div class="form-group col-sm-2">
        <label for="InputNEW_CUST_BLAN"><%=lbNEW_CUST_BLAN %></label>
		</div>
		<div class="form-group col-sm-3">
       <dx:ASPxTextBox runat="server" id="txtNEW_CUST_BLAN" CssClass="form-control" DisplayFormatString="n2" ClientInstanceName="txtNEW_CUST_BLAN" Enabled="false" /></div>
</div>
<div class="form-row">
		<div class="form-group col-sm-2">
        <label for="InputCHEQUE_NO"><%=lbCHEQUE_NO %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:TextBox runat="server" id="txtCHEQUE_NO" CssClass="form-control" /></div>
    <div class="form-group col-sm-2">
        <label for="inputAddress"><%=lbCHEQUE_TYPE %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:DropDownList runat="server" id="cboCHEQUE_TYPE" CssClass="form-control">
               <asp:ListItem Text="CC Current Account CC Serial" Value="0"></asp:ListItem>
                <asp:ListItem Text="CC Current Account AA Serial" Value="1"></asp:ListItem>
        </asp:DropDownList>
    </div>
</div>
<div class="form-row">
		<div class="form-group col-sm-2">
        <label for="InputDEAL_RATE"><%=lbBPCODE %></label>
		</div>
		<div class="form-group col-sm-3">        
            <asp:DropDownList runat="server" id="cboFeeCode" CssClass="form-control" onchange="javascript:ChangeFeeCode()"  />
		</div>
    <div class="form-group col-sm-2">
        <label for="inputAddress"><%=lbIsFee %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:DropDownList runat="server" id="cboIsFee" CssClass="form-control">
            <asp:ListItem Value="1" Text="Yes"></asp:ListItem>
            <asp:ListItem Value="0" Text="No"></asp:ListItem>
        </asp:DropDownList>
    </div>
</div>
<div class="form-row">
		<div class="form-group col-sm-2">
        <label for="InputDEAL_RATE"><%=lbCHARGECOST %></label>
		</div>
		<div class="form-group col-sm-3">
        <dx:ASPxTextBox runat="server" id="txtCharge" CssClass="form-control" Text="0"  DisplayFormatString="n" ClientInstanceName="txtCharge" Enabled="false" />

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
    <div class="form-group col-sm-10">
        <b>Credit Account</b>
    </div>
</div>
<div class="form-row">
<div class="form-group col-sm-2">
        <label for="inputAddress"><%=lbCREDIT_ACC %></label>
		</div>
		<div class="form-group col-sm-2">
        <asp:TextBox runat="server" id="txtCREDIT_ACC" CssClass="form-control" />
    </div>
     <div class="form-group col-sm-1">                        
            <img src="/images/admin/find.gif" alt="0" border="0" width="16px" id="btnSearch2" />                                 
        </div>
</div>
<div class="form-row">
        <div class="form-group col-sm-2">
        <label for="inputAddress">Name</label>
		</div>
		<div class="form-group col-sm-3">
        <asp:TextBox runat="server" id="txtCustname2" CssClass="form-control" Enabled="false" />
    </div>
    <div class="form-group col-sm-2">
        <label for="inputAddress"><%=lbCREDIT_CFINO %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:TextBox runat="server" id="txtCREDIT_CFINO" CssClass="form-control" Enabled="false" />
    </div>

</div>
<div class="form-row">
		<div class="form-group col-sm-2">
        <label for="InputCREDIT_CURR"><%=lbCREDIT_CURR %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:TextBox runat="server" id="txtCREDIT_CURR" CssClass="form-control" Enabled="false" /></div>
    <div class="form-group col-sm-2">
        <label for="inputAddress"><%=lbEXP_DATE %></label>
		</div>
		<div class="form-group col-sm-3">
        <dx:ASPxDateEdit runat="server" id="txtEXP_DATE" CssClass="form-control" />
    </div>
</div>
<div class="form-row">
		<div class="form-group col-sm-2">
        <label for="InputDEAL_RATE"><%=lbDEAL_RATE %></label>
		</div>
		<div class="form-group col-sm-3">
        <dx:ASPxTextBox runat="server" id="txtDEAL_RATE" Text="1" Enabled="false" CssClass="form-control" DisplayFormatString="n2" ClientInstanceName="txtDEAL_RATE" /></div>
    		<div class="form-group col-sm-2">
        <label for="InputAMT_CREDIT_TO_CUST"><%=lbAMT_CREDIT_TO_CUST %></label>
		</div>
		<div class="form-group col-sm-3">
        <dx:ASPxTextBox runat="server" id="txtAMT_CREDIT_TO_CUST" CssClass="form-control" DisplayFormatString="n2" ClientInstanceName="txtAMT_CREDIT_TO_CUST" Enabled="false" /></div>
</div>
<div class="form-row">

<div class="form-group col-sm-2">
        <label for="inputAddress"><%=lbVALUE_DATE %></label>
		</div>
		<div class="form-group col-sm-3">
       <dx:ASPxDateEdit runat="server" id="txtVALUE_DATE" CssClass="form-control" />
    </div>

<%--    		<div class="form-group col-sm-2">
        <label for="InputBENIFIT_NAME"><%=lbBENIFIT_NAME %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:TextBox runat="server" id="txtBENIFIT_NAME" CssClass="form-control" /></div>--%>
</div>

<%--<div class="form-row">
<div class="form-group col-sm-2">
        <label for="inputAddress"><%=lbADDRESS %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:TextBox runat="server" id="txtADDRESS" CssClass="form-control" />
    </div>
		<div class="form-group col-sm-2">
        <label for="InputLEGAL_ID"><%=lbLEGAL_ID %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:TextBox runat="server" id="txtLEGAL_ID" CssClass="form-control" /></div>
</div>--%>

<%--<div class="form-row">

<div class="form-group col-sm-2">
        <label for="inputAddress"><%=lbISSUE_DATE %></label>
		</div>
		<div class="form-group col-sm-3">
        <dx:ASPxDateEdit runat="server" id="txtISSUE_DATE" CssClass="form-control" />
    </div>
		<div class="form-group col-sm-2">
        <label for="InputISSUE_PLACE"><%=lbISSUE_PLACE %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:TextBox runat="server" id="txtISSUE_PLACE" CssClass="form-control" /></div>
</div>--%>
            <div class="form-row">
<%--		<div class="form-group col-sm-2">
        <label for="InputWAIVE_CHARGE"><%=lbWAIVE_CHARGE %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:DropDownList runat="server" id="cboWAIVE_CHARGE" CssClass="form-control" /></div>--%>
<div class="form-group col-sm-2">
        <label for="inputAddress"><%=lbDESCIPTION %></label>
		</div>
		<div class="form-group col-sm-8">
        <asp:TextBox runat="server" id="txtDESCIPTION" CssClass="form-control" />
    </div>
</div>
            <asp:HiddenField runat="server" ID="hdAccount1" />
            <asp:HiddenField runat="server" ID="hdAccount2" />
            <asp:HiddenField runat="server" ID="hdCIF" />
            <asp:HiddenField runat="server" ID="hdNT4" />
            <asp:HiddenField runat="server" ID="hdAmount" />
            <asp:HiddenField runat="server" ID="hdOldAmount" />
            <asp:HiddenField runat="server" ID="hdNewAmount" />
            <asp:HiddenField runat="server" ID="hdTYPECHARGE" />
            <asp:HiddenField runat="server" ID="hdCUST_BAL" />
            <asp:HiddenField runat="server" ID="hdNEW_CUST_BAL" />
             <asp:HiddenField runat="server" ID="hdFee" />
<script>
    $(document).ready(function () {
        var idAccount = '<%= idAccount1 %>';
        var idAccount2 = '<%= idAccount2 %>';       
      
    })
    $('#<%=txtDEBIT_AMOUNT.ClientID%>').change(function () {      
       SetValue()
    });
    $('#<%= cboTypeCharge.ClientID  %>').change(function () {
        getCharge();
        SetValue();
    });
    $('#<%= cboIsFee.ClientID  %>').change(function () {        
        getCharge();
        SetValue();
    });
    $('#<%= txtCharge.ClientID %>').change(function () {
        SetValue();
    });
    $('#btnSearch').click(function () {
        var vl = txtDEBIT_ACC.GetText();
        $.ajax({
            type: "GET",
            dataType: "json",
            data: "TK=" + vl,
            url: "/Services/GetTKInfor.ashx",
            success: function (text) {
                if (text.TKTYPE == 'D') {
                    $('#<%= txtDEBIT_CFINO.ClientID %>').val(text.CFNO);
                    $('#<%= hdCIF.ClientID %>').val(text.CFNO);
                    $('#<%=hdNT4.ClientID%>').val(text.NT4);
                    $('#<%=hdAccount1.ClientID%>').val(vl);
                    $('#<%=hdOldAmount.ClientID%>').val(text.Value);
                    // txtNT4.SetText(text.NT4);
                    $('#<%=txtDEBIT_CURR.ClientID%>').val(text.NT4);
                    $('#<%=txtCREDIT_CURR.ClientID%>').val(text.NT4);
                    txtOLD_CUST_BLAN.SetText(text.Value);
                    $('#<%=txtCustName.ClientID%>').val(text.CUSTNAME);
                    $('#<%=txtCustAddress.ClientID%>').val(text.ADDRESS);
                }
                else {
                    alert('Không phải tài khoản thanh toán');
                    $('#<%=txtCREDIT_ACC.ClientID%>').val('');
                }
                }
            });
    })     
    $('#btnSearch2').click(function () {
        var vl = $('#<%=txtCREDIT_ACC.ClientID%>').val();
        $.ajax({
            type: "GET",
            dataType: "json",
            data: "TK=" + vl,
            url: "/Services/GetTKInfor.ashx",
            success: function (text) {               
                    $('#<%=txtCREDIT_CFINO.ClientID%>').val(text.CFNO);
                $('#<%=hdAccount2.ClientID%>').val(vl);                
                $('#<%=txtCustname2.ClientID%>').val(text.CUSTNAME);
            },
            error: function () {
                alert('Account Invalid!!');
            }
        });
    })
    function ChangeFeeCode() {
        getCharge();
        SetValue();
    }
    function SetValue() {
        var objIsTypeChange = document.getElementById('<%= cboTypeCharge.ClientID %>');
        var isTypeCharge = objIsTypeChange.options[objIsTypeChange.selectedIndex].value;
          
        var vl1 = txtOLD_CUST_BLAN.GetText();
        var vl2 = txtDEBIT_AMOUNT.GetText();
        var vl3 = txtCharge.GetText();
        vl3 = parseFloat(vl3.replace(/,/g, '.'));
        $('#<%=hdTYPECHARGE.ClientID%>').val(isTypeCharge);
        $('#<%=hdCUST_BAL.ClientID%>').val(vl1);
        $('#<%=hdFee.ClientID%>').val(vl3);

        if (isTypeCharge == "0") {
            txtNEW_CUST_BLAN.SetText(parseFloat(vl1) - parseFloat(vl2)- parseFloat(vl3));
            txtAMT_CREDIT_TO_CUST.SetText(parseFloat(vl2));
            $('#<%= hdNewAmount.ClientID %>').val(parseFloat(vl1) - parseFloat(vl2) - parseFloat(vl3));
            $('#<%= hdAmount.ClientID %>').val(parseFloat(vl2));
        }
        else
        {
            txtNEW_CUST_BLAN.SetText(parseFloat(vl1) - parseFloat(vl2));
            txtAMT_CREDIT_TO_CUST.SetText(parseFloat(vl2) - parseFloat(vl3));
            $('#<%= hdNewAmount.ClientID %>').val(parseFloat(vl1) - parseFloat(vl2));
            $('#<%= hdAmount.ClientID %>').val(parseFloat(vl2));
        }
      
    }
    function getCharge() {
        var CURR_SOURCE = $('#<%=txtCREDIT_CURR.ClientID%>').val();
        var objFeeCode = document.getElementById('<%= cboFeeCode.ClientID %>');
        var amount = txtDEBIT_AMOUNT.GetText();
        var ChargeCodevl = objFeeCode.options[objFeeCode.selectedIndex].value;

        var cboIsFee = document.getElementById('<%= cboIsFee.ClientID %>');
        var vlIsFee = cboIsFee.options[cboIsFee.selectedIndex].value;

        if (vlIsFee == '1') {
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
            $('#<%=cboTypeCharge.ClientID%>').attr('disabled', false);
            $('#<%=cboFeeCode.ClientID%>').attr('disabled', false);
            $('#<%=txtCharge.ClientID%>').attr("readonly", false);
        }
        else {
            txtCharge.SetText('0');
            SetValue();
            $('#<%=cboTypeCharge.ClientID%>').attr('disabled', true);
            $('#<%=cboFeeCode.ClientID%>').attr('disabled', true);
            $('#<%=txtCharge.ClientID%>').attr("readonly", true);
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
