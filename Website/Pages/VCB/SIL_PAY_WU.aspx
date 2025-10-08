<%@ Page Language="VB" AutoEventWireup="false" Inherits="SV.Portal.UI.Modules.PAY_WU.Page_PAY_WU,SV.Portal.UI.Modules" %>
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
            
             if (txtAMT_LCY.GetText() == '') {
                 alert('Hãy nhập đầy đủ số liệu AMT LCY');
                 e.processOnServer = false;
             }  
             if (txtAMT_FCY.GetText() == '') {
                 alert('Hãy nhập đầy đủ số liệu AMT FCY');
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
        Ref No.
		</div>
		<div class="form-group col-sm-3">
        <asp:TextBox runat="server" id="txtRef_No" CssClass="form-control" />
        </div>
</div>
<div class="form-row">
		<div class="form-group col-sm-2">
        <label for="InputNCT"><%=lbNCT %></label>
		</div>
		<div class="form-group col-sm-3">
        <dx:ASPxDateEdit runat="server" id="txtNCT" CssClass="form-control" Enabled="false"/></div>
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
        <label for="inputAddress"><%=lbPASSPORT %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:TextBox runat="server" id="txtPASSPORT" CssClass="form-control" />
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
</div>
<hr />
<div class="form-row">
<div class="form-group col-sm-2">
        <label for="inputAddress"><%=lbDR_CURR %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:DropDownList runat="server" id="cboDR_CURR" CssClass="form-control" onchange="javascript:ChangeCURR()">
            <asp:ListItem Text="VND" Value="VND"></asp:ListItem>
            <asp:ListItem Text="USD" Value="USD"></asp:ListItem>
        </asp:DropDownList>
    </div>
</div>
<div class="form-row">
		<div class="form-group col-sm-2">
        <label for="InputDR_ACC"><%=lbDR_ACC %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:TextBox runat="server" id="txtDR_ACC" CssClass="form-control" Text="GLTamungMoneyGram" Enabled="false" /></div>
<div class="form-group col-sm-2">
        <label for="inputAddress"><%=lbAMT_LCY %></label>
		</div>
		<div class="form-group col-sm-3">
        <dx:ASPxTextBox  runat="server" id="txtAMT_LCY" CssClass="form-control" DisplayFormatString="n2" ClientInstanceName="txtAMT_LCY" />
    </div>
</div>
<hr />
<div class="form-row">
<div class="form-group col-sm-2">
        <label for="inputAddress"><%=lbCR_CURR %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:DropDownList runat="server" id="cboCR_CURR" CssClass="form-control" onchange="javascript:ChangeCURR()">
            <asp:ListItem Text="VND" Value="VND"></asp:ListItem>
            <asp:ListItem Text="USD" Value="USD"></asp:ListItem>
        </asp:DropDownList>
    </div>
		<div class="form-group col-sm-2">
        <label for="InputAMT_FCY"><%=lbAMT_FCY %></label>
		</div>
		<div class="form-group col-sm-3">
        <dx:ASPxTextBox  runat="server" id="txtAMT_FCY" CssClass="form-control" DisplayFormatString="n2" ClientInstanceName="txtAMT_FCY" Enabled="false" /></div>

</div>
<div class="form-row">
		<div class="form-group col-sm-2">
        <label for="InputCR_ACC"><%=lbCR_ACC %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:TextBox runat="server" id="txtCR_ACC" CssClass="form-control" Text="GLTienMatTTV" Enabled="false" /></div>
<div class="form-group col-sm-2">
        <label for="inputAddress"><%=lbEXCH_RATE %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:TextBox  runat="server" id="txtEXCH_RATE" CssClass="form-control" Enabled="false" Text="1"></asp:TextBox>
    </div>
</div>
<div class="form-row">
		<div class="form-group col-sm-2">
        <label for="InputAMOUNT_TO_CUST"><%=lbAMOUNT_TO_CUST %></label>
		</div>
		<div class="form-group col-sm-3">
        <dx:ASPxTextBox  runat="server" id="txtAMOUNT_TO_CUST" CssClass="form-control" DisplayFormatString="n2" ClientInstanceName="txtAMOUNT_TO_CUST" Enabled="false"/></div>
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
        <asp:HiddenField ID="hdExchange" runat="server" />
           <script>       
            
               $('#<%=txtAMT_LCY.ClientID%>').change(function () {
                   var deposit = txtAMT_LCY.GetText();
                   txtAMT_FCY.SetText(deposit);
                   setvalue();
               });
               function setvalue() {                  
                   var vl2 = parseFloat("0" + txtAMT_LCY.GetText());
                   var vl3 = parseFloat("0" + $('#<%= txtEXCH_RATE.ClientID %>').val().replace(',','.'));
                  // alert(vl3 * vl2);
                   txtAMOUNT_TO_CUST.SetText(vl2*vl3);
                   $('#<%= hdTotal.ClientID %>').val(vl2*vl3);
                   $('#<%= hdFCY.ClientID %>').val(parseFloat(vl2));
                   $('#<%= hdLCY.ClientID %>').val(parseFloat(vl2));
               }
               function ChangeCURR() {
                   var cboSource = document.getElementById('<%= cboDR_CURR.ClientID %>');
                   var vlSource = cboSource.options[cboSource.selectedIndex].value;
                   var cboDesti = document.getElementById('<%= cboCR_CURR.ClientID %>');
                   var vlDesti = cboDesti.options[cboDesti.selectedIndex].value;
                   if (vlSource == 'VND' && vlDesti=='USD')
                   {
                       alert('Không cho phép nhận USD');
                       $('#<%= cboCR_CURR.ClientID %>').val('VND');
                       return false;
                   }
                   $.ajax({
                       type: "GET",
                       dataType: "text",
                       data: "CURR=" + vlSource + "&CURR0=" + vlDesti + "&code=D2",
                       url: "/Services/GetExchange.ashx",
                       success: function (text) {                          
                           $('#<%= txtEXCH_RATE.ClientID%>').val(text.split('|')[0]);
                           $('#<%= hdExchange.ClientID%>').val(text.split('|')[0]);
                           setvalue();
               }
           });
               }
    </script>
   
    </form>
</body>
</html>
