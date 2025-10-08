<%@ Page Language="VB" AutoEventWireup="false" Inherits="SV.Portal.UI.Modules.SAVING.Page_SAVING,SV.Portal.UI.Modules" %>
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

             //if (txtRate.GetText() == '') {
             //    alert('Hãy nhập đầy đủ interest rate');
             //    e.processOnServer = false;
             //}                         
         }       
    </script>
</head>
<body style="background:#fff;">
    <form id="form1" runat="server">
        
<SV:CtlNotification runat="server" ID="CtlNotification" />
    <div style="width:95%;">
     <div class="panel panel-primary">
      <div class="panel-heading"><%=lbPANEL1 %></div>
      <div class="panel-body">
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
</div>
         </div>
 <div class="panel panel-primary">
      <div class="panel-heading"><%=lbPANEL2 %></div>
      <div class="panel-body">
<div class="form-row">
		<div class="form-group col-sm-2">
        <label for="InputTK"><%=lbTK %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:TextBox runat="server" id="txtTK" CssClass="form-control" ReadOnly="true" /></div>
<%--        <div class="form-group col-sm-2">
            <label for="inputAddress"><%=lbTKTYPE %></label>
		</div>
		<div class="form-group col-sm-3">
            <asp:DropDownList runat="server" id="cboTKTYPE" CssClass="form-control" onchange="javascript:ChangeTKTYPE(0)" />
        </div>--%>
</div>

<div class="form-row">
<div class="form-group col-sm-2">
        <label for="inputAddress"><%=lbPRDTYP %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:DropDownList runat="server" id="cboPRDTYP" CssClass="form-control" onchange="javascript:ChangeProduct()" />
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
        <asp:TextBox runat="server" id="txtRate" CssClass="form-control" />
    </div>
		<div class="form-group col-sm-2">
        <label for="InputCHINHANH"><%=lbMethod %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:DropDownList runat="server" id="cboMethod" CssClass="form-control" onchange="javascript:ChangeMethod()" /></div>
</div>
<div class="form-row">		
<div class="form-group col-sm-2">
        <label for="inputAddress"><%=lbTKCK %></label>
		</div>
		<div class="form-group col-sm-2">
        <asp:TextBox runat="server" id="txtTKCK" CssClass="form-control" Enabled="false"/>
        </div>
       <div class="form-group col-sm-1">                        
            <img src="/images/admin/find.gif" alt="0" border="0" width="16px" id="btnSearch" />                                 
        </div>
		<div class="form-group col-sm-2">
        <label for="InputCHINHANH"><%=lbMaturity %></label>
		</div>
		<div class="form-group col-sm-2">
        <asp:TextBox runat="server" id="txtMaturity" CssClass="form-control" Enabled="false" /></div>
        <div class="form-group col-sm-2">
             <asp:TextBox runat="server" id="txtUnit" CssClass="form-control" Enabled="false" />
        </div>
</div>
<div class="form-row">		
<div class="form-group col-sm-2">
        <label for="inputAddress"><%=lbIsBOOK %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:CheckBox runat="server" id="chkIsBook"   />
    </div>
		<div class="form-group col-sm-2">
        <label for="InputCHINHANH"><%=lbBOOKNUM %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:TextBox runat="server" ID="txtBookNum" CssClass="form-control" /></div>
</div>
        <div class="form-row">
		<div class="form-group col-sm-2">
        <label for="InputJOINT_NOTE"><%=lbJOINT_NOTE %></label>
		</div>
		<div class="form-group col-sm-8">
        <asp:TextBox runat="server" id="txtJOINT_NOTE" CssClass="form-control" /></div>

</div>

        <br/>
         <table>
            <tr>
                <td>
                     <dx:ASPxButton ID="btnSave" runat="server" Text="Submit" OnClick="btnSave_Click">
                          <ClientSideEvents Click="VerifiedValue" />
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
<asp:HiddenField runat="server" ID="hdProduct" />
<asp:HiddenField runat="server" ID="hdMethod" />
<asp:HiddenField runat="server" ID="hdPriodic" />
</div>
</div>

<script>   
    $(document).ready(function () {
        ChangeCFINO(0);
        $('#<%=cboCFNO.ClientID%>').attr('disabled', true);
        ChangeProduct();
    }) 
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
    function ChangeProduct() {
        var obj = document.getElementById('<%= cboPRDTYP.ClientID %>');
        if (obj != null) {
            var vl = obj.options[obj.selectedIndex].value;
            $.ajax({
                type: "GET",
                dataType: "json",
                data: "code=" + vl,
                url: "/Services/GetProduct.ashx",
                success: function (text) {
                    var rate = text.INTEREST;
                    $('#<%=txtRate.ClientID%>').val(rate);  
                    $('#<%=txtMaturity.ClientID%>').val(text.MATURITY);   
                    $('#<%=txtUnit.ClientID%>').val(text.UOM);  
                    $('#<%=hdProduct.ClientID%>').val(vl);   
                    $('#<%=hdPriodic.ClientID%>').val(text.MATURITY);   
                }
            });
        }
    }
    function ChangeMethod(id) {
        var obj = document.getElementById('<%= cboMethod.ClientID %>');
         if (obj != null) {
             var vl = obj.options[obj.selectedIndex].value;
             if (vl == '2')
                 $('#<%=txtTKCK.ClientID%>').attr('disabled', false);  
             else
                 $('#<%=txtTKCK.ClientID%>').attr('disabled', true);  
             
         }
    }
    $('#btnSearch').click(function () {
        var vl =$('#<%=txtTKCK.ClientID%>').val();
        $.ajax({
            type: "GET",
            dataType: "json",
            data: "TK=" + vl,
            url: "/Services/GetTKInfor.ashx",
            success: function (text) {
                if (text == null) {
                    $('#<%=txtTKCK.ClientID%>').val('')
                    alert('Tài khoản không hợp lệ');
                }
                else {
                    if (text.TKTYPE == 'D') {
                        alert(text.CUSTNAME);
                    }
                    else {
                        $('#<%=txtTKCK.ClientID%>').val('')
                        alert('Tài khoản này không phải tài khoản thanh toán');
                    }
                }
            },
            error: function () {
                alert('Tài khoản không hợp lệ');
            }
        });
    })
 
</script>
   
    </form>
</body>
</html>
