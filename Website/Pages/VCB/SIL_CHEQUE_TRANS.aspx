<%@ Page Language="VB" AutoEventWireup="false" Inherits="SV.Portal.UI.Modules.CHEQUE_TRANS.Page_CHEQUE_TRANS,SV.Portal.UI.Modules" %>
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

             if (txtCHEQUE_NO.GetText() == '') {
                 alert('Hãy nhập đầy đủ Cheque number');
                 e.processOnServer = false;
             } 
                 if (txtAMOUNT.GetText()=='') {
                     alert('Hãy nhập đầy đủ số liệu debit' );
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
		<div class="form-group col-sm-2">
        <label for="InputCUST_ACC"><%=lbCUST_ACC %></label>
		</div>
		<div class="form-group col-sm-2">
        <dx:ASPxTextBox runat="server" id="txtCUST_ACC" CssClass="form-control" ClientInstanceName="txtCUST_ACC" /></div>
         <div class="form-group col-sm-1">                        
            <img src="/images/admin/find.gif" alt="0" border="0" width="16px" id="btnSearch" />                                 
        </div>
        <div class="form-group col-sm-2">
        <label for="inputAddress"><%=lbCFINO %></label>
		</div>
		<div class="form-group col-sm-3">
        <dx:ASPxTextBox runat="server" id="txtCFINO" CssClass="form-control" ClientInstanceName="txtCFINO" />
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
        <label for="inputAddress"><%=lbNT4 %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:TextBox runat="server" ID="txtNT4" CssClass="form-control" ReadOnly="true"  />
    </div>
<div class="form-group col-sm-2">
        <label for="inputAddress"><%=lbOLD_BLANCE %></label>
		</div>
		<div class="form-group col-sm-3">
         <dx:ASPxTextBox runat="server" id="txtOLD_BLANCE" CssClass="form-control" DisplayFormatString="n2" ClientInstanceName="txtOLD_BLANCE"  Enabled="false" />
    </div>
</div>
<div class="form-row">
		<div class="form-group col-sm-2">
        <label for="InputAMOUNT"><%=lbAMOUNT %></label>
		</div>
		<div class="form-group col-sm-3">
        <dx:ASPxTextBox runat="server" id="txtAMOUNT" CssClass="form-control" DisplayFormatString="n2" ClientInstanceName="txtAMOUNT" /></div>
    		<div class="form-group col-sm-2">
        <label for="InputNEW_BLANCE"><%=lbNEW_BLANCE %></label>
		</div>
		<div class="form-group col-sm-3">
         <dx:ASPxTextBox runat="server" id="txtNEW_BLANCE" CssClass="form-control" DisplayFormatString="n2"  Enabled="false" ClientInstanceName="txtNEW_BLANCE"/></div>
</div>
<div class="form-row">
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
        <label for="InputCHEQUE_NO"><%=lbCHEQUE_NO %>(*)</label>
		</div>
		<div class="form-group col-sm-3">
        <dx:aspxTextBox runat="server" id="txtCHEQUE_NO" CssClass="form-control" ClientInstanceName="txtCHEQUE_NO" /></div>
<div class="form-group col-sm-2">
        <label for="inputAddress"><%=lbTELLER_ID %></label>
		</div>
		<div class="form-group col-sm-3">
         <dx:ASPxTextBox runat="server" id="txtTELLER_ID" CssClass="form-control" Enabled="false" />
    </div>
</div>
<div class="form-row">
		<div class="form-group col-sm-2">
        <label for="InputCURR_PAID"><%=lbCURR_PAID %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:TextBox runat="server" id="txtCURR_PAID" CssClass="form-control" ReadOnly="true" /></div>
<div class="form-group col-sm-2">
        <label for="inputAddress"><%=lbACC_PAID %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:DropDownList runat="server" id="cboACC_PAID" CssClass="form-control" />
    </div>
</div>
<div class="form-row">
		<div class="form-group col-sm-2">
        <label for="InputDEAL_RATE"><%=lbDEAL_RATE %></label>
		</div>
		<div class="form-group col-sm-3">
         <dx:ASPxTextBox runat="server" id="txtDEAL_RATE" CssClass="form-control" DisplayFormatString="n2" Text="1" Enabled="false" /></div>
<div class="form-group col-sm-2">
        <label for="inputAddress"><%=lbAMT_PAID_TO_CUST %></label>
		</div>
		<div class="form-group col-sm-3">
         <dx:ASPxTextBox runat="server" id="txtAMT_PAID_TO_CUST" CssClass="form-control" DisplayFormatString="n2" Enabled="false" />
    </div>
</div>
<%--<div class="form-row">
		<div class="form-group col-sm-2">
        <label for="InputWAIVE_CHARGE"><%=lbWAIVE_CHARGE %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:DropDownList runat="server" id="cboWAIVE_CHARGE" CssClass="form-control" /></div>

</div>--%>
<div class="form-row">
		<div class="form-group col-sm-2">
        <label for="InputBENEFIT_NAME"><%=lbBENEFIT_NAME %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:TextBox runat="server" id="txtBENEFIT_NAME" CssClass="form-control" /></div>
<div class="form-group col-sm-2">
        <label for="inputAddress"><%=lbADDRESS %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:TextBox runat="server" id="txtADDRESS" CssClass="form-control" />
    </div>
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
        <label for="inputAddress"><%=lbDESCRIPTION %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:TextBox runat="server" id="txtDESCRIPTION" CssClass="form-control" />
    </div>
</div>
<asp:HiddenField runat="server" ID="hdAccount" />
<asp:HiddenField runat="server" ID="hdCIF" />
<asp:HiddenField runat="server" ID="hdNT4" />
<asp:HiddenField runat="server" ID="hdAmount" />
<asp:HiddenField runat="server" ID="hdOldAmount" />
<asp:HiddenField runat="server" ID="hdNewAmount" />
<script>

    $('#<%=txtAMOUNT.ClientID%>').change(function () {       
        var vl1 = txtOLD_BLANCE.GetText();
        var vl2 = txtAMOUNT.GetText();
        txtNEW_BLANCE.SetText(parseFloat(vl1) - parseFloat(vl2));
        txtAMT_PAID_TO_CUST.SetText(vl2);

        $('#<%= hdNewAmount.ClientID %>').val(parseFloat(vl1) - parseFloat(vl2));
        $('#<%= hdAmount.ClientID %>').val(parseFloat(vl2));
    });
    
     $('#btnSearch').click(function () {        
         var vl = txtCUST_ACC.GetText();
            $.ajax({
                type: "GET",
                dataType: "json",
                data: "TK=" + vl,
                url: "/Services/GetTKInfor.ashx",
                success: function (text) {
                    if (text.TKTYPE == 'D') {
                        txtCFINO.SetText(text.CFNO);
                        $('#<%= hdCIF.ClientID %>').val(text.CFNO);
                        $('#<%=hdNT4.ClientID%>').val(text.NT4);
                        $('#<%=hdAccount.ClientID%>').val(vl);
                        $('#<%=hdOldAmount.ClientID%>').val(text.Value);
                        // txtNT4.SetText(text.NT4);
                        $('#<%=txtNT4.ClientID%>').val(text.NT4);
                        $('#<%=txtCURR_PAID.ClientID%>').val(text.NT4);
                        txtOLD_BLANCE.SetText(text.Value);
                        $('#<%=txtCustName.ClientID%>').val(text.CUSTNAME);
                        $('#<%=txtCustAddress.ClientID%>').val(text.ADDRESS);

                        // txtCustName.SetText(text.CUSTNAME);
                        // txtCustAddress.SetText(text.ADDRESS);   
                    }
                    else {
                        alert('Không phải tài khoản loại D');
                    }
                }
            });
     })     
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
