<%@ Page Language="VB" AutoEventWireup="false" Inherits="SV.Portal.UI.Modules.FEE_CASH.Page_FEE_CASH,SV.Portal.UI.Modules" %>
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
             //if (txtSCT.GetText() == '') {
             //    alert('Hãy nhập đầy đủ SCT');
             //    e.processOnServer = false;
             //}
             //if (txtCHRGAMT_FCY.GetText() == '') {
             //    alert('Hãy nhập đầy đủ số liệu CHRGAMT FCY');
             //    e.processOnServer = false;
             //}
             if (txtCHRGAMT_LCY.GetText() == '') {
                 alert('Hãy nhập đầy đủ số liệu CHRGAMT LCY');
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
        <dx:ASPxTextBox runat="server" id="txtSCT" CssClass="form-control" ClientInstanceName="txtSCT" Enabled="false" />
    </div>
		<div class="form-group col-sm-2">
        <label for="InputNCT"><%=lbNCT %></label>
		</div>
		<div class="form-group col-sm-3">
        <dx:ASPxDateEdit runat="server" id="txtNCT" CssClass="form-control" Enabled="false" /></div>
<%--<div class="form-group col-sm-2">
        <label for="inputAddress"><%=lbCFINO %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:DropDownList runat="server" id="cboCFINO" CssClass="form-control" />
    </div>--%>
</div>
<div class="form-row">
		<div class="form-group col-sm-2">
        <label for="InputCURR"><%=lbCURR %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:DropDownList runat="server" id="cboCURR" CssClass="form-control" /></div>
<div class="form-group col-sm-2">
        <label for="inputAddress"><%=lbTELLER_ID %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:TextBox runat="server" id="txtTELLER_ID" CssClass="form-control" Enabled="false" />
    </div>
</div>
<div class="form-row">
		<div class="form-group col-sm-2">
        <label for="InputCASH_ACC"><%=lbCASH_ACC %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:DropDownList runat="server" id="cboCASH_ACC" CssClass="form-control" /></div>
    <div class="form-group col-sm-2">
        <label for="inputAddress"><%=lbCategry_PL %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:DropDownList runat="server" id="cboCATEGRY_PL" CssClass="form-control" />
    </div>
</div>
<div class="form-row">
    <div class="form-group col-sm-2">
        <label for="inputAddress"><%=lbChrgAmt_LCY %></label>
		</div>
		<div class="form-group col-sm-3">
        <dx:ASPxTextBox runat="server" id="txtCHRGAMT_LCY" CssClass="form-control" DisplayFormatString="n2" ClientInstanceName="txtCHRGAMT_LCY" />
    </div>
		<%--<div class="form-group col-sm-2">
        <label for="InputChrgAmt_FCY"><%=lbChrgAmt_FCY %></label>
		</div>
		<div class="form-group col-sm-3">
       <dx:ASPxTextBox runat="server" id="txtCHRGAMT_FCY" CssClass="form-control" DisplayFormatString="n2" ClientInstanceName="txtCHRGAMT_FCY" /></div>--%>

</div>
<div class="form-row">

<div class="form-group col-sm-2">
        <label for="inputAddress"><%=lbVAT_LCY %></label>
		</div>
		<div class="form-group col-sm-3">
        <dx:ASPxTextBox runat="server" id="txtVAT_LCY" Enabled="false" CssClass="form-control" DisplayFormatString="n2" ClientInstanceName="txtVAT_LCY" />
    </div>
   <%-- <div class="form-group col-sm-2">
        <label for="InputVAT_FCY"><%=lbVAT_FCY %></label>
		</div>
		<div class="form-group col-sm-3">
        <dx:ASPxTextBox runat="server" id="txtVAT_FCY" Enabled="false" CssClass="form-control" DisplayFormatString="n2" ClientInstanceName="txtVAT_FCY" /></div>--%>
</div>
<div class="form-row">
		
<div class="form-group col-sm-2">
        <label for="inputAddress"><%=lbTOTAL_LCY %></label>
		</div>
		<div class="form-group col-sm-3">
        <dx:ASPxTextBox runat="server" id="txtTOTAL_LCY" Enabled="false" CssClass="form-control" DisplayFormatString="n2" ClientInstanceName="txtTOTAL_LCY" />
    </div>
    <%--	<div class="form-group col-sm-2">
        <label for="InputTOTAL_FCY"><%=lbTOTAL_FCY %></label>
		</div>
		<div class="form-group col-sm-3">
        <dx:ASPxTextBox runat="server" id="txtTOTAL_FCY" Enabled="false" CssClass="form-control" DisplayFormatString="n2" ClientInstanceName="txtTOTAL_FCY"/></div>--%>
</div>
<div class="form-row">
	
    		<div class="form-group col-sm-2">
        <label for="InputDEAL_RATE"><%=lbDEAL_RATE %></label>
		</div>
		<div class="form-group col-sm-3">
        <dx:ASPxTextBox runat="server" id="txtDEAL_RATE" CssClass="form-control" DisplayFormatString="n2" Enabled="false" Text="1" /></div>
<%--<div class="form-group col-sm-2">
        <label for="inputAddress"><%=lbVAT_SERIAL_NO %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:TextBox runat="server" id="txtVAT_SERIAL_NO" CssClass="form-control" />
    </div>--%>
</div>
<div class="form-row">
		<div class="form-group col-sm-2">
        <label for="InputDESCRIPTION"><%=lbDESCRIPTION %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:TextBox runat="server" id="txtDESCRIPTION" CssClass="form-control" /></div>
<div class="form-group col-sm-2">
        <label for="inputAddress"><%=lbSTATUS %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:DropDownList runat="server" id="cboSTATUS" CssClass="form-control" Enabled="false" />
    </div>
</div>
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
        <asp:HiddenField ID="hdLCY" runat="server" />
        <asp:HiddenField ID="hdFCY" runat="server" />
        <asp:HiddenField ID="hdTotal" runat="server" />
   <script>       
       <%--$('#<%=txtCHRGAMT_FCY.ClientID%>').change(function () {
           setvalue();
       });--%>
       $('#<%=txtCHRGAMT_LCY.ClientID%>').change(function () {
           setvalue();
       });
       function setvalue() {
         //  var vl1 = txtCHRGAMT_FCY.GetText();
           var vl2 = txtCHRGAMT_LCY.GetText();
         //  txtVAT_FCY.SetText(parseFloat(vl1) * 0.1);
           txtVAT_LCY.SetText(parseFloat(vl2) * 0.1);
         //  txtTOTAL_FCY.SetText(parseFloat(vl1) * 1.1);
           txtTOTAL_LCY.SetText(parseFloat(vl2) * 1.1);
         //  $('#<%= hdFCY.ClientID %>').val(parseFloat(vl1));
           $('#<%= hdLCY.ClientID %>').val(parseFloat(vl2));
       }
    </script>
    </form>
</body>
</html>
