<%@ Page Language="VB" AutoEventWireup="false" Inherits="SV.Portal.UI.Modules.TRANSC_CREDIT.Page_TRANSC_CREDIT,SV.Portal.UI.Modules" %>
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
             if (txtNO.GetText() == '') {
                 alert('Hãy nhập đầy đủ Card number/Card account');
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
        <label for="InputCTDATE"><%=lbCTDATE %></label>
		</div>
		<div class="form-group col-sm-3">
        <dx:ASPxDateEdit runat="server" id="txtCTDATE" CssClass="form-control" Enabled="false" /></div>
    </div>
<%--<div class="form-row">
<div class="form-group col-sm-2">
        <label for="inputAddress"><%=lbCFINO %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:DropDownList runat="server" id="cboCFINO" CssClass="form-control" onchange="javascript:ChangeCFINO(0)"  />
    </div>
		<div class="form-group col-sm-2">
        <label for="InputCUST_ACC"><%=lbCUST_ACC %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:DropDownList runat="server" id="cboCUST_ACC" CssClass="form-control" onchange="javascript:ChangeTK(0)"/></div>

</div>--%>

<div class="form-row">
		<div class="form-group col-sm-2">
        <label for="Input"><%=lbFULLNAME %></label>
		</div>
		<div class="form-group col-sm-3">
            <asp:TextBox runat="server" id="txtFULLNAME" CssClass="form-control" />
        </div>
     <div class="form-group col-sm-2">
        <label for="inputAddress"><%=lbADDRESS %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:TextBox runat="server" id="txtADDRESS" CssClass="form-control" /></div>
   
</div>
<div class="form-row">
		<div class="form-group col-sm-2">
        <label for="InputLEGAL_ID"><%=lbLEGAL_ID %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:TextBox runat="server" id="txtLEGAL_ID" CssClass="form-control" /></div>
<div class="form-group col-sm-2">
        <label for="inputAddress"><%=lbISSUE_DATE %></label>
		</div>
		<div class="form-group col-sm-3">
        <dx:ASPxDateEdit runat="server" id="txtISSUE_DATE" CssClass="form-control" />
    </div>
</div>
<div class="form-row">
		<div class="form-group col-sm-2">
        <label for="InputISSUE_PLACE"><%=lbISSUE_PLACE %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:TextBox runat="server" id="txtISSUE_PLACE" CssClass="form-control" /></div>
<div class="form-group col-sm-2">
        <label for="inputAddress"><%=lbISSUE_PHONE %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:TextBox runat="server" id="txtISSUE_PHONE" CssClass="form-control" />
    </div>
</div>
<div class="form-row">
		<div class="form-group col-sm-2">
        <label for="InputTELLER_ID"><%=lbTELLER_ID %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:TextBox runat="server" id="txtTELLER_ID" CssClass="form-control" Enabled="false" /></div>
<%--<div class="form-group col-sm-2">
        <label for="inputAddress"><%=lbDEBIT_CURR %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:DropDownList runat="server" id="cboDEBIT_CURR" CssClass="form-control" />
    </div>--%>
</div>

<div class="form-row">
    <div class="form-group col-sm-2">
        <label for="Input"><%=lbTYPE_CODE %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:DropdownList runat="server" id="cboTYPE_CODE" CssClass="form-control">
            <asp:ListItem Text="" Value=""></asp:ListItem>
            <asp:ListItem Text="Số thẻ" Value="ST"></asp:ListItem>
            <asp:ListItem Text="Số TK thẻ" Value="TKT"></asp:ListItem>
        </asp:DropdownList></div>
      <%--  <div class="form-group col-sm-2">
        <label for="inputAddress"><%=lbACCOUNT_CODE %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:DropdownList runat="server" id="cboACCOUNT_CODE" CssClass="form-control">
            <asp:ListItem Text="Thanh toán" Value="TT"></asp:ListItem>
            <asp:ListItem Text="GL" Value="GL"></asp:ListItem>
        </asp:DropdownList>
    </div>--%>
</div>
<div class="form-row">
    <div class="form-group col-sm-2">
        <label for="Input"><%=lbNO %></label>
		</div>
		<div class="form-group col-sm-2">
            <dx:ASPxTextBox runat="server" ID="txtNO" CssClass="form-control" ClientInstanceName="txtNO"></dx:ASPxTextBox>
        </div>
    <div class="form-group col-sm-1">                        
            <img src="/images/admin/find.gif" alt="0" border="0" width="16px" id="btnSearch" />                                 
        </div>
    <div class="form-group col-sm-2">
        <label for="Input"><%=lbNAME %></label>
		</div>
		<div class="form-group col-sm-3">
            <dx:ASPxTextBox runat="server" ID="txtNAME" CssClass="form-control" ClientInstanceName="txtNAME" ReadOnly="true"></dx:ASPxTextBox>
        </div> 
</div>
<div class="form-row">
    <div class="form-group col-sm-2">
        <label for="Input"><%=lbPAYMENT_CODE %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:DropdownList runat="server" id="cboPAYMENT_CODE" CssClass="form-control" onchange="javascript:ChangePayCode()">
             <asp:ListItem Text="" Value=""></asp:ListItem>
             <asp:ListItem Text="Dư nợ tối thiểu" Value="DNTT"></asp:ListItem>
             <asp:ListItem Text="Dư nợ sao kê" Value="DNSK"></asp:ListItem>
             <asp:ListItem Text="Dư nợ hạn mức" Value="DNHM"></asp:ListItem>
             <asp:ListItem Text="Dư nợ thanh toán" Value="DNPM"></asp:ListItem>
             <asp:ListItem Text="Other" Value="OTHER"></asp:ListItem>
        </asp:DropdownList></div>

</div>
<div class="form-row">
		<div class="form-group col-sm-2">
        <label for="InputDEBIT_ACC"><%=lbDEBIT_ACC %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:DropDownList runat="server" id="cboDEBIT_ACC" CssClass="form-control" /></div>
<div class="form-group col-sm-2">
        <label for="inputAddress"><%=lbDEBIT_AMT %></label>
		</div>
		<div class="form-group col-sm-3">
        <dx:ASPxTextBox runat="server" id="txtDEBIT_AMT" CssClass="form-control" DisplayFormatString="n2" ClientInstanceName="txtDEBIT_AMT" />
    </div>
</div>
<%--<div class="form-row">
         <div class="form-group col-sm-2">
        <label for="Input"><%=lbValue1 %></label>
		</div>
		<div class="form-group col-sm-3">
             <dx:ASPxTextBox runat="server" ID="txtOldValue" CssClass="form-control" ClientInstanceName="txtOldValue" ReadOnly="true" DisplayFormatString="n2"></dx:ASPxTextBox>
        </div>
     <div class="form-group col-sm-2">
        <label for="Input"><%=lbValue2 %></label>
		</div>
		<div class="form-group col-sm-3">
             <dx:ASPxTextBox runat="server" ID="txtNewValue" CssClass="form-control" ClientInstanceName="txtOldValue" ReadOnly="true" DisplayFormatString="n2"></dx:ASPxTextBox>
        </div>
</div>--%>
<div class="form-row">
	<%--	<div class="form-group col-sm-2">
        <label for="InputDEAL_RATE"><%=lbDEAL_RATE %></label>
		</div>
		<div class="form-group col-sm-3">
        <dx:ASPxTextBox runat="server" id="txtDEAL_RATE" CssClass="form-control" DisplayFormatString="n2" /></div>--%>
<div class="form-group col-sm-2">
        <label for="inputAddress"><%=lbDESCIPTION %></label>
		</div>
		<div class="form-group col-sm-8">
        <asp:TextBox runat="server" id="txtDESCIPTION" CssClass="form-control" />
    </div>
</div>
<div class="form-row">
		<div class="form-group col-sm-2">
        <label for="InputTRANS_STATUS"><%=lbTRANS_STATUS %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:DropDownList runat="server" id="cboTRANS_STATUS" CssClass="form-control" Enabled="false" /></div>
</div>
        </div>

<asp:HiddenField runat="server" ID="hdAccount" />
<script>
    $(document).ready(function () {
        var idAccount ='<%=idAccount%>';
      //  ChangeCFINO(idAccount);
    })
    $('#btnSearch').click(function () {
        ChangePayCode();
    })
    function ChangePayCode() {
        var tk_no = txtNO.GetText();
        var cboPayment = document.getElementById('<%= cboPAYMENT_CODE.ClientID %>');
          var vlPayment = cboPayment.options[cboPayment.selectedIndex].value;
          $.ajax({
              type: "GET",
              dataType: "text",
              data: "NO=" + tk_no + "&TYPE=" + vlPayment,
              url: "/Services/GetPaymentCard.ashx",
              success: function (text) {
                  var value = text.split('|')[0];
                  var name = text.split('|')[1];
                  txtDEBIT_AMT.SetText(value);
                  txtNAME.SetText(name);
                 // var vl1 = txtDEBIT_AMT.GetText();
                //  var vl2 = txtOldValue.GetText();
                //  txtNewValue.SetText(parseFloat(vl2.replace(/,/g, '.')) - parseFloat(vl1.replace(/,/g, '.')));
              }
          });
      }
   <%-- function ChangeCFINO(id) {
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
    }--%>
  <%--  function ChangeTK(id) {
        var obj = document.getElementById('<%=cboCUST_ACC.ClientID %>');
        var vl = obj.options[obj.selectedIndex].value;
        if (obj != null) {
            var vl = obj.options[obj.selectedIndex].value;
            $('#<%=hdAccount.ClientID%>').val(vl);
        }
    }    --%>
</script>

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
