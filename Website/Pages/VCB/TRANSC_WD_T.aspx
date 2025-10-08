<%@ Page Language="VB" AutoEventWireup="false" Inherits="SV.Portal.UI.Modules.TRANSC.Inc_Default_Withdrawal_T,SV.Portal.UI.Modules" %>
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
             if (txtAMT_PAID_TO_CUST.GetText() == '') {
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
                             <a data-toggle="modal" data-target="#panelSearch" style=" padding-left:20px; padding-top:10px; padding-bottom:5px;">
                                <img src="/images/admin/find.gif" alt="0" border="0" width="16px" id="btnSearch" />
                            </a>                     
        </div>

    <div class="form-group col-sm-2">
        <label for="inputAddress"><%=lbCFINO %></label>
		</div>
		<div class="form-group col-sm-3">
                <asp:TextBox runat="server" id="txtCFINO" CssClass="form-control" />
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
        <label for="inputAddress"><%=lbAMT_PAID_TO_CUST %></label>
		</div>
		<div class="form-group col-sm-3">
        <dx:ASPxTextBox runat="server" id="txtAMT_PAID_TO_CUST" CssClass="form-control" DisplayFormatString="n" ClientInstanceName="txtAMT_PAID_TO_CUST" />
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
        <label for="InputCUST_BAL"><%=lbCUST_BAL %></label>
		</div>
		<div class="form-group col-sm-3">
        <dx:ASPxTextBox runat="server" id="txtCUST_BAL" CssClass="form-control" DisplayFormatString="n" ClientInstanceName="txtCUST_BAL" /></div>
<div class="form-group col-sm-2">
        <label for="inputAddress"><%=lbNEW_CUST_BAL %></label>
		</div>
		<div class="form-group col-sm-3">
        <dx:ASPxTextBox runat="server" id="txtNEW_CUST_BAL" CssClass="form-control" DisplayFormatString="n" ClientInstanceName="txtNEW_CUST_BAL" />
    </div>
</div>

<div class="form-row">
		<div class="form-group col-sm-2">
        <label for="InputTELLER_ID"><%=lbTELLER_ID %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:DropDownList runat="server" id="cboTELLER_ID" CssClass="form-control" /></div>
    		<div class="form-group col-sm-2">
        <label for="InputCASH_ACC"><%=lbTYPECHANGE %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:DropDownList runat="server" id="cboTypeCharge" CssClass="form-control"  onchange="javascript:ChangeTypeWD()" >
            <asp:ListItem Text="Rút cả gốc lẫn lãi" Value="1"></asp:ListItem>
            <asp:ListItem Text="Rút lãi" Value="0"></asp:ListItem>
        </asp:DropDownList></div>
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
<asp:HiddenField runat="server" ID="hdAccount" />
<asp:HiddenField runat="server" ID="hdACCTYPE" />
<asp:HiddenField runat="server" ID="hdCURR" />
<asp:HiddenField runat="server" ID="hdWAIVE_CHARGE" />
<asp:HiddenField runat="server" ID="hdTYPECHARGE" />
<asp:HiddenField runat="server" ID="hdBPCODE" />
<asp:HiddenField runat="server" ID="hdAMT_PAID_TO_CUST" />
<asp:HiddenField runat="server" ID="hdCUST_BAL" />
<asp:HiddenField runat="server" ID="hdNEW_CUST_BAL" />
<asp:HiddenField runat="server" ID="hdAmount" />
<script>
    var AT = '<%=AT%>';
    var TK = '<%=TK%>';
    $(document).ready(function () {
        var idAccount = '<%=idAccount%>';
        if (idAccount == null) {
            idAccount = TK;
        }       
    })    
    $('#<%=txtAMT_PAID_TO_CUST.ClientID%>').change(function () {
        var vl1 = txtCUST_BAL.GetText();
        var vl2 = txtAMT_PAID_TO_CUST.GetText();
        txtNEW_CUST_BAL.SetText(vl1 - vl2);
        $('#<%=hdNEW_CUST_BAL.ClientID%>').val(vl1 - vl2);
        $('#<%=hdAmount.ClientID%>').val(vl2);
        $.ajax({
            type: "GET",
            dataType: "text",
            data: "NUM=" + (parseInt(vl2)),
            url: "/Services/GetMoneybyString.ashx",
            success: function (text) {
                $('#<%=lbMoneyString.ClientID%>').text(text);
            }
        });
    });
    function ChangeTypeWD() {
         var obj = document.getElementById('<%=cboTypeCharge.ClientID %>');
        var vl = obj.options[obj.selectedIndex].value;
        var acc = $('#<%=txtCUST_ACC.ClientID%>').val(); 
        var vl1 = txtCUST_BAL.GetText();      
         $('#<%=hdTYPECHARGE.ClientID%>').val(vl); 
            $.ajax({
                type: "GET",
                dataType: "text",
                data: "type=" + vl+'&ACCNO='+acc,
                url: "/Services/GetWithdrawT.ashx",
                success: function (text) {
                    txtAMT_PAID_TO_CUST.SetText(text);
                    $('#<%=hdAmount.ClientID%>').val(text);                    
                    txtNEW_CUST_BAL.SetText(parseFloat(vl1) - parseFloat(text));
                    $('#<%=hdNEW_CUST_BAL.ClientID%>').val(parseFloat(vl1) - parseFloat(text));
                }
            });          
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
                    $('#<%= txtCUST_ACC.ClientID %>').val(text.TK);
                    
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
                    $('#<%=hdACCTYPE.ClientID%>').val(text.TKTYPE);
                    $('#<%=hdCURR.ClientID%>').val(text.NT4);
                }
            });
         $.ajax({
                type: "GET",
                dataType: "text",
                data: "ACC=" + vl,
                url: "/Services/GetBlance.ashx",
                success: function (text) {
                    txtCUST_BAL.SetText(text);
                     $('#<%=hdCUST_BAL.ClientID%>').val(text);
                }
             });
             
     }) 
</script>


    </div>
    </form>
</body>
</html>
