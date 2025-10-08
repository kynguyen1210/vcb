<%@ Page Language="VB" AutoEventWireup="false" Inherits="SV.Portal.UI.Modules.CT_ACC.Page_CTACC,SV.Portal.UI.Modules" %>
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
             else
                 if (txtAMOUNT.GetText() == '' || txtAMT_LCY.GetText() == '') {
                     alert('Hãy nhập đầy đủ số liệu');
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
        <dx:ASPxTextBox runat="server" id="txtSCT" CssClass="form-control" ClientInstanceName="txtSCT" /></div>
<div class="form-group col-sm-2">
        <label for="inputAddress"><%=lbNCT %></label>
		</div>
		<div class="form-group col-sm-3">
        <dx:ASPxDateEdit runat="server" id="txtNCT" CssClass="form-control" Enabled="false" />
    </div>
</div>
<div class="form-row">
		<div class="form-group col-sm-2">
        <label for="InputPRODUCT"><%=lbPRODUCT %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:DropDownList runat="server" id="cboPRODUCT" CssClass="form-control" /></div>
<div class="form-group col-sm-2">
        <label for="inputAddress"><%=lbNT4 %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:DropDownList runat="server" id="cboNT4" CssClass="form-control" />
    </div>
</div>
<div class="form-row">
		<div class="form-group col-sm-2">
        <label for="InputBEN_COM"><%=lbBEN_COM %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:DropDownList runat="server" id="cboBEN_COM" CssClass="form-control" /></div>
<div class="form-group col-sm-2">
        <label for="inputAddress"><%=lbCREDIT_ACC %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:DropDownList runat="server" id="cboCREDIT_ACC" CssClass="form-control" />
    </div>
</div>
<div class="form-row">
		<div class="form-group col-sm-2">
        <label for="InputDEBIT_ACC"><%=lbDEBIT_ACC %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:DropDownList runat="server" id="cboDEBIT_ACC" CssClass="form-control" /></div>
<div class="form-group col-sm-2">
        <label for="inputAddress"><%=lbCASH_ACC %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:DropDownList runat="server" id="cboCASH_ACC" CssClass="form-control" />
    </div>
</div>
<div class="form-row">
		<div class="form-group col-sm-2">
        <label for="InputAMOUNT"><%=lbAMOUNT %></label>
		</div>
		<div class="form-group col-sm-3">
        <dx:ASPxTextBox runat="server" id="txtAMOUNT" CssClass="form-control" DisplayFormatString="n2" /></div>
<div class="form-group col-sm-2">
        <label for="inputAddress"><%=lbSEND_NAME %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:TextBox runat="server" id="txtSEND_NAME" CssClass="form-control" />
    </div>
</div>
<div class="form-row">
		<div class="form-group col-sm-2">
        <label for="InputSEND_ADDRESS"><%=lbSEND_ADDRESS %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:TextBox runat="server" id="txtSEND_ADDRESS" CssClass="form-control" /></div>
<div class="form-group col-sm-2">
        <label for="inputAddress"><%=lbSEND_PHONE %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:TextBox runat="server" id="txtSEND_PHONE" CssClass="form-control" />
    </div>
</div>
<div class="form-row">		
		<div class="form-group col-sm-2">
        <label for="Input"><%=lbSEND_TAXCODE %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:TextBox runat="server" id="txtSEND_TAXCODE" CssClass="form-control" /></div>

		<div class="form-group col-sm-2">
        <label for="inputAddress"><%=lbRECEIVER_NAME %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:TextBox runat="server" id="txtRECEIVER_NAME" CssClass="form-control" />
    </div>
</div>
<div class="form-row">
		<div class="form-group col-sm-2">
        <label for="InputBEN_ACC"><%=lbBEN_ACC %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:TextBox runat="server" id="txtBEN_ACC" CssClass="form-control" /></div>
<div class="form-group col-sm-2">
        <label for="inputAddress"><%=lbPROVINCE %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:DropDownList runat="server" id="cboPROVINCE" CssClass="form-control" />
    </div>
</div>
<div class="form-row">
		<div class="form-group col-sm-2">
        <label for="InputBANK_CODE"><%=lbBANK_CODE %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:DropDownList runat="server" id="cboBANK_CODE" CssClass="form-control" /></div>
<div class="form-group col-sm-2">
        <label for="inputAddress"><%=lbIDENT_CARD %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:TextBox runat="server" id="txtIDENT_CARD" CssClass="form-control" />
    </div>
</div>
<div class="form-row">
		<div class="form-group col-sm-2">
        <label for="InputISSUE_DATE"><%=lbISSUE_DATE %></label>
		</div>
		<div class="form-group col-sm-3">
        <dx:ASPxDateEdit runat="server" id="txtISSUE_DATE" CssClass="form-control" /></div>
<div class="form-group col-sm-2">
        <label for="inputAddress"><%=lbISSUE_PLACE %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:TextBox runat="server" id="txtISSUE_PLACE" CssClass="form-control" />
    </div>
</div>
<div class="form-row">
		<div class="form-group col-sm-2">
        <label for="InputPHONE"><%=lbPHONE %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:TextBox runat="server" id="txtPHONE" CssClass="form-control" /></div>
<div class="form-group col-sm-2">
        <label for="inputAddress"><%=lbTELLER_ID %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:TextBox runat="server" id="txtTELLER_ID" CssClass="form-control" Enabled="false" />
    </div>
</div>
<div class="form-row">
		<div class="form-group col-sm-2">
        <label for="InputDESCRIPTION"><%=lbDESCRIPTION %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:TextBox runat="server" id="txtDESCRIPTION" CssClass="form-control" /></div>
<div class="form-group col-sm-2">
        <label for="inputAddress"><%=lbVAT_SERIAL %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:TextBox runat="server" id="txtVAT_SERIAL" CssClass="form-control" />
    </div>
</div>
<div class="form-row">
  <%-- <div class="form-group col-sm-2">
     <label for="InputIS_WAIVE_CHARGE"><%=lbIS_WAIVE_CHARGE %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:DropDownList runat="server" id="cboIS_WAIVE_CHARGE" CssClass="form-control" /></div>--%>

		<div class="form-group col-sm-2">
        <label for="InputAMT_LCY"><%=lbAMT_LCY %></label>
		</div>
		<div class="form-group col-sm-3">
        <dx:ASPxTextBox runat="server" id="txtAMT_LCY" CssClass="form-control" DisplayFormatString="n2" ClientInstanceName="txtAMT_LCY" /></div>
    <div class="form-group col-sm-2">
        <label for="inputAddress"><%=lbVAT_AMT %></label>
		</div>
		<div class="form-group col-sm-3">
        <dx:ASPxTextBox runat="server" id="txtVAT_AMT" CssClass="form-control"  DisplayFormatString="n2" ClientInstanceName="txtVAT_AMT" Enabled="false"/>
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

<asp:HiddenField runat="server" ID="hdLCY" />
<asp:HiddenField runat="server" ID="hdAmount" />
           <script>       
       $('#<%=txtAMT_LCY.ClientID%>').change(function () {
           setvalue();
       });       
       function setvalue() {
           var vl1 = txtAMT_LCY.GetText();          
           txtVAT_AMT.SetText(parseFloat(vl1) * 0.1);
           $('#<%= hdLCY.ClientID %>').val(parseFloat(vl1));
       }
    </script>
    </form>
</body>
</html>
