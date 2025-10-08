<%@ Page Language="VB" AutoEventWireup="false" Inherits="SV.Portal.UI.Modules.TRANFER_CURR.Page_TRANFER_CURR,SV.Portal.UI.Modules" %>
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
             if (txtSCT.GetText() == '') {
                 alert('Hãy nhập đầy đủ SCT');
                 e.processOnServer = false;
             }
             if (txtDEBIT_AMT_LCY.GetText() == '' || txtDEBIT_AMT_FCY.GetText() == '') {
                 alert('Hãy nhập đầy đủ số liệu Debit AMT LCY và FCY');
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
		<div class="form-group col-sm-8">
        <dx:ASPxTextBox runat="server" id="txtSCT" CssClass="form-control" ClientInstanceName="txtSCT" />
    </div>
</div>
<div class="form-row">
		<div class="form-group col-sm-2">
        <label for="InputNCT"><%=lbNCT %></label>
		</div>
		<div class="form-group col-sm-3">
        <dx:ASPxDateEdit runat="server" id="txtNCT" CssClass="form-control" Enabled="false" /></div>
<div class="form-group col-sm-2">
        <label for="inputAddress"><%=lbCFNAME %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:TextBox runat="server" id="txtCFNAME" CssClass="form-control" />
    </div>
</div>
<div class="form-row">
		<div class="form-group col-sm-2">
        <label for="InputADDRESS"><%=lbADDRESS %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:TextBox runat="server" id="txtADDRESS" CssClass="form-control" /></div>
<div class="form-group col-sm-2">
        <label for="inputAddress"><%=lbPHONE %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:TextBox runat="server" id="txtPHONE" CssClass="form-control" />
    </div>
</div>
<div class="form-row">
		<div class="form-group col-sm-2">
        <label for="InputTELLER_ID"><%=lbTELLER_ID %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:DropDownList runat="server" id="cboTELLER_ID" CssClass="form-control" /></div>
<div class="form-group col-sm-2">
        <label for="inputAddress"><%=lbDEBIT_CURR %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:DropDownList runat="server" id="cboDEBIT_CURR" CssClass="form-control" />
    </div>
</div>
<div class="form-row">
		<div class="form-group col-sm-2">
        <label for="InputDEBIT_ACC"><%=lbDEBIT_ACC %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:DropDownList runat="server" id="cboDEBIT_ACC" CssClass="form-control" /></div>
    		<div class="form-group col-sm-2">
        <label for="InputCREDIT_ACC"><%=lbCREDIT_ACC %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:DropDownList runat="server" id="cboCREDIT_ACC" CssClass="form-control" /></div>

</div>
<div class="form-row">
    <div class="form-group col-sm-2">
        <label for="inputAddress"><%=lbDEBIT_AMT_LCY %></label>
		</div>
		<div class="form-group col-sm-3">
        <dx:ASPxTextBox runat="server" id="txtDEBIT_AMT_LCY" CssClass="form-control" DisplayFormatString="n2" ClientInstanceName="txtDEBIT_AMT_LCY" />
    </div>
		<div class="form-group col-sm-2">
        <label for="InputDEBIT_AMT_FCY"><%=lbDEBIT_AMT_FCY %></label>
		</div>
		<div class="form-group col-sm-3">
        <dx:ASPxTextBox runat="server" id="txtDEBIT_AMT_FCY" CssClass="form-control" DisplayFormatString="n2" ClientInstanceName="txtDEBIT_AMT_FCY" /></div>

</div>
<div class="form-row">
    <div class="form-group col-sm-2">
        <label for="inputAddress"><%=lbCURR_PAID %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:DropDownList runat="server" id="cboCURR_PAID" CssClass="form-control" />
    </div>
<div class="form-group col-sm-2">
        <label for="inputAddress"><%=lbDEAL_RATE %></label>
		</div>
		<div class="form-group col-sm-3">
        <dx:ASPxTextBox runat="server" id="txtDEAL_RATE" CssClass="form-control" DisplayFormatString="n2" Text="1" Enabled="false" />
    </div>
</div>
<div class="form-row">
		<div class="form-group col-sm-2">
        <label for="InputAMOUNT_TO_CUST"><%=lbAMOUNT_TO_CUST %></label>
		</div>
		<div class="form-group col-sm-3">
        <dx:ASPxTextBox runat="server" id="txtAMOUNT_TO_CUST" CssClass="form-control" DisplayFormatString="n2" Enabled="false" ClientInstanceName="txtAMOUNT_TO_CUST"  /></div>
<div class="form-group col-sm-2">
        <label for="inputAddress"><%=lbDESCRIPTION %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:TextBox runat="server" id="txtDESCRIPTION" CssClass="form-control" />
    </div>
</div>
<div class="form-row">
		<div class="form-group col-sm-2">
        <label for="InputSTATUS"><%=lbSTATUS %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:DropDownList runat="server" id="cboSTATUS" CssClass="form-control" Enabled="false" /></div>
</div>
        </div>
        <asp:HiddenField ID="hdLCY" runat="server" />
        <asp:HiddenField ID="hdFCY" runat="server" />
        <asp:HiddenField ID="hdTotal" runat="server" />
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

   <script>       
       $('#<%=txtDEBIT_AMT_FCY.ClientID%>').change(function () {
           setvalue();
       });
       $('#<%=txtDEBIT_AMT_LCY.ClientID%>').change(function () {
           setvalue();
       });
       function setvalue() {
           var vl1 = txtDEBIT_AMT_FCY.GetText();
           var vl2 = txtDEBIT_AMT_LCY.GetText();
           txtAMOUNT_TO_CUST.SetText(parseFloat(vl1) + parseFloat(vl2));
           $('#<%= hdTotal.ClientID %>').val(parseFloat(parseFloat(vl1) + parseFloat(vl2)));
           $('#<%= hdFCY.ClientID %>').val(parseFloat(vl1));
           $('#<%= hdLCY.ClientID %>').val(parseFloat(vl2));
       }
    </script>
    </form>
</body>
</html>
