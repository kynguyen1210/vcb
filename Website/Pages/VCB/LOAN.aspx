<%@ Page Language="VB" AutoEventWireup="false" Inherits="SV.Portal.UI.Modules.LOAN.Page_LOAN,SV.Portal.UI.Modules" %>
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
    </script>
</head>
<body style="background:#fff;">
    <form id="form1" runat="server">
        
<SV:CtlNotification runat="server" ID="CtlNotification" />
    <div style="width:95%;">
    
<div class="form-row">
    <div class="form-group col-sm-2">
        <label for="inputAddress"><%=lbCFNO %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:DropDownList runat="server" id="cboCFNO" CssClass="form-control" />
    </div>
      
		<div class="form-group col-sm-2">
        <label for="InputNT4"><%=lbNT4 %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:DropDownList runat="server" id="cboNT4" CssClass="form-control" /></div>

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
        <label for="InputTK"><%=lbDOCID %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:TextBox runat="server" id="txtDOCID" CssClass="form-control" ReadOnly="true" /></div>
        <div class="form-group col-sm-2">
            <label for="inputAddress"><%=lbDOCTYPE %></label>
		    </div>
		    <div class="form-group col-sm-3">
            <asp:TextBox runat="server" id="txtDOCTYPE" CssClass="form-control" ReadOnly="true" />
        </div>
</div>
<div class="form-row">
		<div class="form-group col-sm-2">
        <label for="InputTK"><%=lbTK %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:TextBox runat="server" id="txtTK" CssClass="form-control" ReadOnly="true" /></div>
</div>

<div class="form-row">
<div class="form-group col-sm-2">
        <label for="inputAddress"><%=lbPRDTYP %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:DropDownList runat="server" id="cboPRDTYP" CssClass="form-control" />
    </div>
         <div class="form-group col-sm-2">
        <label for="inputAddress"><%=lbTRANDATE %></label>
		</div>
		<div class="form-group col-sm-3">
        <dx:ASPxDateEdit runat="server" id="txtTRANDATE" CssClass="form-control" Enabled="false" />
    </div>
</div>
<div class="form-row">
<div class="form-group col-sm-2">
        <label for="inputAddress"><%=lbRate %></label>
		</div>
		<div class="form-group col-sm-3">
        <dx:ASPxTextBox runat="server" id="txtRate" CssClass="form-control" Text="0" />
    </div>
         <div class="form-group col-sm-2">
        <label for="inputAddress"><%=lbMaturity %></label>
		</div>
		<div class="form-group col-sm-3">
        <dx:ASPxTextBox runat="server" id="txtMaturity" CssClass="form-control" Text="3" />
    </div>
</div>


<div class="form-row">
   <%-- <div class="form-group col-sm-2">
        <label for="inputAddress"><%=lbTarget_Acc %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:TextBox runat="server" id="txtTarget_Acc" CssClass="form-control" />
    </div>--%>

<div class="form-group col-sm-2">
        <label for="inputAddress"><%=lbContractID %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:DropDownList runat="server" id="cboContract" CssClass="form-control" />
    </div>
	
			<div class="form-group col-sm-2">
        <label for="InputCHINHANH"><%=lbLoan_PaymentInSchedule %></label>
		</div>
		<div class="form-group col-sm-3">
        <dx:ASPxTextBox runat="server" id="txtLoan_PaymentInSchedule" CssClass="form-control" DisplayFormatString="n" ClientInstanceName="txtLoan_PaymentInSchedule" /></div>	
</div>
       
<div class="form-row">		
<div class="form-group col-sm-2">
        <label for="inputAddress"><%=lbLoan_MaturityDate %></label>
		</div>
		<div class="form-group col-sm-3">
        <dx:ASPxDateEdit runat="server" id="txtLoan_MaturityDate" CssClass="form-control" Enabled="false"/>
    </div>	
		<div class="form-group col-sm-2">
        <label for="InputCHINHANH"><%=lbLoan_NoteType %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:DropDownList runat="server" id="cboLoan_NoteType" CssClass="form-control">
            <asp:ListItem Text="Gốc trả khi đến hạn, lãi trả hàng tháng" Value="1"></asp:ListItem>
            <asp:ListItem Text="gốc lãi trả hàng tháng" Value="2"></asp:ListItem>
        </asp:DropDownList></div>
</div>
         **************************************************
<div class="form-row">		
<div class="form-group col-sm-2">
        <label for="inputAddress"><%=lbLoan_ScheduleNumber %></label>
		</div>
		<div class="form-group col-sm-3">
        <dx:ASPxTextBox runat="server" id="txtLoan_ScheduleNumber" CssClass="form-control" DisplayFormatString="n" ClientInstanceName="txtLoan_ScheduleNumber" />
    </div>
    <div class="form-group col-sm-2">
        <label for="inputAddress"><%=lbLoan_PaymentAmount %></label>
		</div>
		<div class="form-group col-sm-3">
        <dx:ASPxTextBox runat="server" id="txtLoan_PaymentAmount" CssClass="form-control" ReadOnly="false" ClientInstanceName="txtLoan_PaymentAmount" DisplayFormatString="n"></dx:ASPxTextBox>
    </div>	
</div>
<div class="form-row">		
<div class="form-group col-sm-2">
        <label for="inputAddress"><%=lbLoan_PaymentPeriod %></label>
		</div>
		<div class="form-group col-sm-3">
        <dx:ASPxTextBox runat="server" id="txtLoan_PaymentPeriod" CssClass="form-control" DisplayFormatString="n" />(Month)
    </div>
		<div class="form-group col-sm-2">
        <label for="InputCHINHANH"><%=lbLoan_PaymentFreq %></label>
		</div>
		<div class="form-group col-sm-3">
        <dx:ASPxTextBox runat="server" id="txtLoan_PaymentFreq" CssClass="form-control" DisplayFormatString="n" /></div>
</div>
<div class="form-row">		
<div class="form-group col-sm-2">
        <label for="inputAddress"><%=lbLoan_FirstPaymentDate %></label>
		</div>
		<div class="form-group col-sm-3">
        <dx:ASPxDateEdit runat="server" id="txtLoan_FirstPaymentDate" CssClass="form-control"></dx:ASPxDateEdit>
    </div>
		<div class="form-group col-sm-2">
        <label for="InputCHINHANH"><%=lbLoan_SpecificDay %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:TextBox runat="server" id="txtLoan_SpecificDay" CssClass="form-control" /></div>
</div>
<div class="form-row">		
	
</div>
**************************************************
<div class="form-row">		
<div class="form-group col-sm-2">
        <label for="inputAddress"><%=lbLoan_InterestPeriod %></label>
		</div>
		<div class="form-group col-sm-3">
        <dx:ASPxTextBox runat="server" id="txtLoan_InterestPeriod" CssClass="form-control"></dx:ASPxTextBox>
    </div>
<div class="form-group col-sm-2">
        <label for="inputAddress"><%=lbLoan_InterestFreq %></label>
		</div>
		<div class="form-group col-sm-3">
        <dx:ASPxTextBox runat="server" id="txtLoan_InterestFreq" CssClass="form-control"></dx:ASPxTextBox>
    </div>		
</div>
<div class="form-row">		
<div class="form-group col-sm-2">
        <label for="inputAddress"><%=lbLoan_InterestFirstPaymentDate %></label>
		</div>
		<div class="form-group col-sm-3">
        <dx:ASPxDateEdit runat="server" id="txtLoan_InterestFirstPaymentDate" CssClass="form-control"></dx:ASPxDateEdit>
    </div>
<div class="form-group col-sm-2">
        <label for="inputAddress"><%=lbLoan_InterestSpecificDay %></label>
		</div>
		<div class="form-group col-sm-3">
        <dx:ASPxTextBox runat="server" id="txtLoan_InterestSpecificDay" CssClass="form-control"></dx:ASPxTextBox>
    </div>		
</div>
<div class="form-row">		
<div class="form-group col-sm-2">
        <label for="inputAddress"><%=lbAccount_payment %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:DropDownList runat="server" id="cboAccount_payment" CssClass="form-control"></asp:DropDownList>
    </div>		
</div>

<div class="form-row">		
<div class="form-group col-sm-2">
        <label for="inputAddress"><%=lbTellerID %></label>
		</div>
		<div class="form-group col-sm-8">
        <asp:TextBox runat="server" id="txtTELLERID" CssClass="form-control" Enable="false" />
    </div>
	<%--	<div class="form-group col-sm-2">
        <label for="InputCHINHANH"><%=lbCHINHANH %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:DropDownList runat="server" id="cboCHINHANH" CssClass="form-control" /></div>--%>
</div>
<div class="form-row">
		<div class="form-group col-sm-2">
        <label for="InputJOINT_NOTE"><%=lbJOINT_NOTE %></label>
		</div>
		<div class="form-group col-sm-8">
        <asp:TextBox runat="server" id="txtJOINT_NOTE" CssClass="form-control" /></div>

</div>

         <table>
            <tr>
                <td>
                     <dx:ASPxButton ID="btnSave" runat="server" Text="Submit" OnClick="btnSave_Click">                            
                                </dx:ASPxButton>
                </td>
                 <td>
                     <dx:ASPxButton ID="btnDeposit" runat="server" Text="Nạp tiền" OnClick="btnDeposit_Click">                            
                                </dx:ASPxButton>
                </td>
                 <td>
                     <dx:ASPxButton ID="btnWithdrawal" runat="server" Text="Rút tiền" OnClick="btnWithdrawal_Click">                            
                                </dx:ASPxButton>
                </td>
                 <td>
                     <dx:ASPxButton ID="btnTransfer" runat="server" Text="Chuyển khoản" OnClick="btnTransfer_Click">                            
                                </dx:ASPxButton>
                </td>
                <td>
                     <dx:ASPxButton ID="btnSelect" runat="server" Text="Trở lại">
                                <ClientSideEvents Click="ReturnToParentPage" />
                                </dx:ASPxButton>
                </td>
            </tr>
        </table>
<asp:HiddenField runat="server" ID="hdLS" />

<script>   
    $(document).ready(function () {
        ChangeCFINO(0);
         $('#<%=cboCFNO.ClientID%>').attr('disabled', true);
    })    
    $('#<%=txtLoan_PaymentInSchedule.ClientID%>').change(function () {
        var number = txtLoan_ScheduleNumber.GetText();
        var amount = txtLoan_PaymentInSchedule.GetText();
         txtLoan_PaymentAmount.SetText(amount/number);
    });
    $('#<%=txtLoan_ScheduleNumber.ClientID%>').change(function () {
        var number = txtLoan_ScheduleNumber.GetText();
        var amount = txtLoan_PaymentInSchedule.GetText();
        txtLoan_PaymentAmount.SetText(amount / number);
    });
    function ChangeCFINO(id) {
        var obj = document.getElementById('<%= cboCFNO.ClientID %>');
        if (obj != null) {
            var vl = obj.options[obj.selectedIndex].value;
            $.ajax({
                type: "GET",
                dataType: "json",
                data: "CFINO=" + vl,
                url: "/Services/GetCIFNO.ashx",
                success: function (text) {
                    $('#<%=txtCustName.ClientID%>').val(text.CFSNME);
                    $('#<%=txtAddress.ClientID%>').val(text.ADDRESS);
                     $('#<%=txtDOCID.ClientID%>').val(text.DOCID);
                    $('#<%=txtDOCTYPE.ClientID%>').val(text.DOCTYPE);
                }
            });
        }
    }
 
</script>
    </div>
    </form>
</body>
</html>
