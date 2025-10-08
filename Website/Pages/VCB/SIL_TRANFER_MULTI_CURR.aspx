<%@ Page Language="VB" AutoEventWireup="false" Inherits="SV.Portal.UI.Modules.TRANFER_MULTICURR.Page_TRANFER_MULTICURR,SV.Portal.UI.Modules" %>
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
                 alert('Hãy nhập đầy đủ số liệu Debit amount');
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
        <label for="InputCFNAME"><%=lbCFNAME %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:TextBox runat="server" id="txtCFNAME" CssClass="form-control" /></div>
<div class="form-group col-sm-2">
        <label for="inputAddress"><%=lbADDRESS %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:TextBox runat="server" id="txtADDRESS" CssClass="form-control" />
    </div>
</div>
<div class="form-row">
		<div class="form-group col-sm-2">
        <label for="InputPHONE"><%=lbPHONE %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:TextBox runat="server" id="txtPHONE" CssClass="form-control" /></div>
<div class="form-group col-sm-2">
        <label for="inputAddress"><%=lbTELLER1_ID %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:DropDownList runat="server" id="cboTELLER1_ID" CssClass="form-control" />
    </div>
</div>
<div class="form-row">
		<div class="form-group col-sm-2">
        <label for="InputDEBIT_CURR"><%=lbDEBIT_CURR %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:DropDownList runat="server" id="cboDEBIT_CURR" CssClass="form-control" onchange="javascript:ChangeCURR()" /></div>
<div class="form-group col-sm-2">
        <label for="inputAddress"><%=lbDEBIT_ACC %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:DropDownList runat="server" id="cboDEBIT_ACC" CssClass="form-control" />
    </div>
</div>
<div class="form-row">
		<div class="form-group col-sm-2">
        <label for="InputDEBIT_AMOUNT"><%=lbDEBIT_AMOUNT %></label>
		</div>
		<div class="form-group col-sm-3">
        <dx:ASPxTextBox runat="server" id="txtDEBIT_AMOUNT" CssClass="form-control" DisplayFormatString="n2" ClientInstanceName="txtDEBIT_AMOUNT"/></div>
<div class="form-group col-sm-2">
        <label for="inputAddress"><%=lbDESCRIPTION %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:TextBox runat="server" id="txtDESCRIPTION" CssClass="form-control" />
    </div>
</div>
<div class="form-row">
		<div class="form-group col-sm-2">
        <label for="InputTELLER2_ID"><%=lbTELLER2_ID %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:DropDownList runat="server" id="cboTELLER2_ID" CssClass="form-control" /></div>
<div class="form-group col-sm-2">
        <label for="inputAddress"><%=lbCREDIT_ACC %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:DropDownList runat="server" id="cboCREDIT_ACC" CssClass="form-control" />
    </div>
</div>
<div class="form-row">
		<div class="form-group col-sm-2">
        <label for="InputEXCH_RATE"><%=lbEXCH_RATE %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:TextBox runat="server" id="txtEXCH_RATE" CssClass="form-control" Text="1" /></div>
  <div class="form-group col-sm-2">
        <label for="InputDENOMINATION"><%=lbDEBIT_CURR %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:DropDownList runat="server" id="cboCREDIT_CURR" CssClass="form-control" onchange="javascript:ChangeCURR()" /></div>
</div>
<%--<div class="form-row">
		<div class="form-group col-sm-2">
        <label for="InputDENOMINATION"><%=lbDENOMINATION %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:DropDownList runat="server" id="cboDENOMINATION" CssClass="form-control" /></div>
  

</div>--%>
<div class="form-row">
		<div class="form-group col-sm-2">
        <label for="InputCURR1_QTY"><%=lbCURR1_QTY %></label>
		</div>
		<div class="form-group col-sm-2">
       <dx:ASPxTextBox runat="server" id="txtCURR1_QTY" ClientInstanceName="txtCURR1_QTY" CssClass="form-control" /></div>
<div class="form-group col-sm-1">
        <label for="inputAddress"><%=lbCURR1_RATE %></label>
		</div>
		<div class="form-group col-sm-2">
        <dx:ASPxTextBox runat="server" id="txtCURR1_RATE" ClientInstanceName="txtCURR1_RATE" CssClass="form-control"  DisplayFormatString="n2" />
    </div>
		<div class="form-group col-sm-1">
        <label for="InputCURR1_TOTAL"><%=lbCURR1_TOTAL %></label>
		</div>
		<div class="form-group col-sm-2">
        <dx:ASPxTextBox runat="server" id="txtCURR1_TOTAL" ClientInstanceName="txtCURR1_TOTAL" CssClass="form-control" Enabled="false"  DisplayFormatString="n2" /></div>
    </div>
<div class="form-row">
<div class="form-group col-sm-2">
        <label for="inputAddress"><%=lbCURR2_QTY %></label>
		</div>
		<div class="form-group col-sm-2">
        <dx:ASPxTextBox runat="server" id="txtCURR2_QTY" ClientInstanceName="txtCURR2_QTY" CssClass="form-control" />
    </div>
		<div class="form-group col-sm-1">
        <label for="InputCURR2_RATE"><%=lbCURR2_RATE %></label>
		</div>
		<div class="form-group col-sm-2">
        <dx:ASPxTextBox runat="server" id="txtCURR2_RATE" ClientInstanceName="txtCURR2_RATE" CssClass="form-control"  DisplayFormatString="n2" /></div>

<div class="form-group col-sm-1">
        <label for="inputAddress"><%=lbCURR2_TOTAL %></label>
		</div>
		<div class="form-group col-sm-2">
        <dx:ASPxTextBox runat="server" id="txtCURR2_TOTAL" ClientInstanceName="txtCURR2_TOTAL" CssClass="form-control" Enabled="false"  DisplayFormatString="n2" />
    </div>
</div>
<div class="form-row">
		<div class="form-group col-sm-2">
        <label for="InputCURR3_QTY"><%=lbCURR3_QTY %></label>
		</div>
		<div class="form-group col-sm-2">
        <dx:ASPxTextBox runat="server" id="txtCURR3_QTY" ClientInstanceName="txtCURR3_QTY" CssClass="form-control" /></div>
<div class="form-group col-sm-1">
        <label for="inputAddress"><%=lbCURR3_RATE %></label>
		</div>
		<div class="form-group col-sm-2">
        <dx:ASPxTextBox runat="server" id="txtCURR3_RATE" ClientInstanceName="txtCURR3_RATE" CssClass="form-control"  DisplayFormatString="n2" />
    </div>

		<div class="form-group col-sm-1">
        <label for="InputCURR3_TOTAL"><%=lbCURR3_TOTAL %></label>
		</div>
		<div class="form-group col-sm-2">
        <dx:ASPxTextBox runat="server" id="txtCURR3_TOTAL" ClientInstanceName="txtCURR3_TOTAL" CssClass="form-control"  Enabled="false"  DisplayFormatString="n2" /></div>
</div>
<div class="form-row">
<div class="form-group col-sm-2">
        <label for="inputAddress"><%=lbCURR4_QTY %></label>
		</div>
		<div class="form-group col-sm-2">
        <dx:ASPxTextBox runat="server" id="txtCURR4_QTY" ClientInstanceName="txtCURR4_QTY" CssClass="form-control" />
    </div>
		<div class="form-group col-sm-1">
        <label for="InputCURR4_RATE"><%=lbCURR4_RATE %></label>
		</div>
		<div class="form-group col-sm-2">
        <dx:ASPxTextBox runat="server" id="txtCURR4_RATE" ClientInstanceName="txtCURR4_RATE" CssClass="form-control"  DisplayFormatString="n2" /></div>
<div class="form-group col-sm-1">
        <label for="inputAddress"><%=lbCURR4_TOTAL %></label>
		</div>
		<div class="form-group col-sm-2">
        <dx:ASPxTextBox runat="server" id="txtCURR4_TOTAL" ClientInstanceName="txtCURR4_TOTAL" CssClass="form-control" Enabled="false"  DisplayFormatString="n2" />
    </div>
</div>
<div class="form-row">
		<div class="form-group col-sm-2">
        <label for="InputCURR5_QTY"><%=lbCURR5_QTY %></label>
		</div>
		<div class="form-group col-sm-2">
        <dx:ASPxTextBox runat="server" id="txtCURR5_QTY" ClientInstanceName="txtCURR5_QTY" CssClass="form-control" /></div>
<div class="form-group col-sm-1">
        <label for="inputAddress"><%=lbCURR5_RATE %></label>
		</div>
		<div class="form-group col-sm-2">
        <dx:ASPxTextBox runat="server" id="txtCURR5_RATE" ClientInstanceName="txtCURR5_RATE" CssClass="form-control"  DisplayFormatString="n2" />
    </div>

		<div class="form-group col-sm-1">
        <label for="InputCURR5_TOTAL"><%=lbCURR5_TOTAL %></label>
		</div>
		<div class="form-group col-sm-2">
        <dx:ASPxTextBox runat="server" id="txtCURR5_TOTAL" ClientInstanceName="txtCURR5_TOTAL" CssClass="form-control" Enabled="false"  DisplayFormatString="n2" /></div>
</div>
<div class="form-row">
<div class="form-group col-sm-2">
        <label for="inputAddress"><%=lbCURR6_QTY %></label>
		</div>
		<div class="form-group col-sm-2">
        <dx:ASPxTextBox runat="server" id="txtCURR6_QTY" ClientInstanceName="txtCURR6_QTY"  CssClass="form-control"  />
    </div>
		<div class="form-group col-sm-1">
        <label for="InputCURR6_RATE"><%=lbCURR6_RATE %></label>
		</div>
		<div class="form-group col-sm-2">
        <dx:ASPxTextBox runat="server" id="txtCURR6_RATE" ClientInstanceName="txtCURR6_RATE" CssClass="form-control"  DisplayFormatString="n2" /></div>
    <div class="form-group col-sm-1">
        <label for="inputAddress"><%=lbCURR6_TOTAL %></label>
		</div>
		<div class="form-group col-sm-2">
        <dx:ASPxTextBox runat="server" id="txtCURR6_TOTAL" ClientInstanceName="txtCURR6_TOTAL" CssClass="form-control" Enabled="false"  DisplayFormatString="n2" />
    </div>
</div>
<div class="form-row">
		<div class="form-group col-sm-2">
        <label for="InputCURR7_QTY"><%=lbCURR7_QTY %> </label>
		</div>
		<div class="form-group col-sm-2">
        <dx:ASPxTextBox runat="server" id="txtCURR7_QTY" ClientInstanceName="txtCURR7_QTY" CssClass="form-control" /></div>
<div class="form-group col-sm-1">
        <label for="inputAddress"><%=lbCURR7_RATE %></label>
		</div>
		<div class="form-group col-sm-2">
        <dx:ASPxTextBox runat="server" id="txtCURR7_RATE" ClientInstanceName="txtCURR7_RATE" CssClass="form-control" DisplayFormatString="n2" />
    </div>
		<div class="form-group col-sm-1">
        <label for="InputCURR7_TOTAL"><%=lbCURR7_TOTAL %></label>
		</div>
		<div class="form-group col-sm-2">
       <dx:ASPxTextBox runat="server" id="txtCURR7_TOTAL" ClientInstanceName="txtCURR7_TOTAL" CssClass="form-control" Enabled="false"  DisplayFormatString="n2" /></div>
    </div>
   <div class="form-row">
        <div class="form-group col-sm-2">
        <label for="inputAddress"></label>
		</div>
		<div class="form-group col-sm-3">        
       </div>
		<div class="form-group col-sm-2">
        <label for="InputCURR7_TOTAL"><%=lbCURR7_TOTAL %></label>
		</div>
		<div class="form-group col-sm-3">
       <dx:ASPxTextBox runat="server" id="txtAmount" ClientInstanceName="txtAmount" CssClass="form-control" Enabled="false"  DisplayFormatString="n2" /></div>
    </div>
           

<div class="form-row">
		<div class="form-group col-sm-2">
        <label for="InputSTATUS"><%=lbSTATUS %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:DropDownList runat="server" id="cboSTATUS" CssClass="form-control" Enabled="false" /></div>
    <div class="form-group col-sm-2">
        <label for="inputAddress"><%=lbAMT_PAY_CUST %></label>
		</div>
		<div class="form-group col-sm-3">
        <dx:ASPxTextBox runat="server" id="txtAMT_PAY_CUST" ClientInstanceName="txtAMT_PAY_CUST" CssClass="form-control" DisplayFormatString="n2" Enabled="false" />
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
<asp:HiddenField runat="server" ID="hdExchange" />
   <script>
       $('#<%=txtCURR1_QTY.ClientID%>').change(function () {
           SetValue();
       });
       $('#<%=txtCURR1_RATE.ClientID%>').change(function () {
           SetValue();
       });
       $('#<%=txtCURR2_QTY.ClientID%>').change(function () {
           SetValue();
       });
       $('#<%=txtCURR2_RATE.ClientID%>').change(function () {
           SetValue();
       });
       $('#<%=txtCURR3_QTY.ClientID%>').change(function () {
           SetValue();
       });
       $('#<%=txtCURR3_RATE.ClientID%>').change(function () {
           SetValue();
       });
       $('#<%=txtCURR4_QTY.ClientID%>').change(function () {
           SetValue();
       });
       $('#<%=txtCURR4_RATE.ClientID%>').change(function () {
           SetValue();
       });
       $('#<%=txtCURR5_QTY.ClientID%>').change(function () {
           SetValue();
       });
       $('#<%=txtCURR5_RATE.ClientID%>').change(function () {
           SetValue();
       });
       $('#<%=txtCURR6_QTY.ClientID%>').change(function () {
           SetValue();
       });
       $('#<%=txtCURR6_RATE.ClientID%>').change(function () {
           SetValue();
       });
       $('#<%=txtCURR7_QTY.ClientID%>').change(function () {
           SetValue();
       });
       $('#<%=txtCURR7_RATE.ClientID%>').change(function () {
           SetValue();
       });
       function ChangeCURR() {
           var cboSource = document.getElementById('<%= cboDEBIT_CURR.ClientID %>');
           var vlSource = cboSource.options[cboSource.selectedIndex].value;          
           var cboDesti = document.getElementById('<%= cboCREDIT_CURR.ClientID %>');
           var vlDesti = cboDesti.options[cboDesti.selectedIndex].value;       
           $.ajax({
               type: "GET",
               dataType: "text",
               data: "CURR=" + vlSource + "&CURR0=" + vlDesti + "&code=D2",
               url: "/Services/GetExchange.ashx",
               success: function (text) {                
                   $('#<%= txtEXCH_RATE.ClientID%>').val(text.split('|')[0]);
                   $('#<%= hdExchange.ClientID%>').val(text.split('|')[0]);
                   SetValue();
               }
           });
       }
       function SetValue() {
           var vl1 = parseInt("0" + txtCURR1_QTY.GetText());
           var vl2 = parseInt("0" + txtCURR1_RATE.GetText());
           txtCURR1_TOTAL.SetText(vl1 * vl2);

           var vl3 = parseInt("0" + txtCURR2_QTY.GetText());
           var vl4 = parseInt("0" + txtCURR2_RATE.GetText());
           txtCURR2_TOTAL.SetText(vl3 * vl4);

           var vl5 = parseInt("0" + txtCURR3_QTY.GetText());
           var vl6 = parseInt("0" + txtCURR3_RATE.GetText());
           txtCURR3_TOTAL.SetText(vl5 * vl6);

           var vl7 = parseInt("0" + txtCURR4_QTY.GetText());
           var vl8 = parseInt("0" + txtCURR4_RATE.GetText());
           txtCURR4_TOTAL.SetText(vl7 * vl8);

           var vl9 = parseInt("0" + txtCURR5_QTY.GetText());
           var vl10 = parseInt("0" + txtCURR5_RATE.GetText());
           txtCURR5_TOTAL.SetText(vl9 * vl10);

           var vl11 = parseInt("0" + txtCURR6_QTY.GetText());
           var vl12 = parseInt("0" + txtCURR6_RATE.GetText());
           txtCURR6_TOTAL.SetText(vl11 * vl12);

           var vl13 = parseInt("0" + txtCURR7_QTY.GetText());
           var vl14 = parseInt("0" + txtCURR7_RATE.GetText());
           txtCURR7_TOTAL.SetText(vl13 * vl14);
           var exchange = parseFloat("0" + $('#<%= txtEXCH_RATE.ClientID%>').val().replace(',','.'));
           txtAmount.SetText(vl1 * vl2 + vl3 * vl4 + vl5 * vl6 + vl7 * vl8 + vl9 * vl10 + vl11 * vl12 + vl13 * vl14);
           txtAMT_PAY_CUST.SetText((vl1 * vl2 + vl3 * vl4 + vl5 * vl6 + vl7 * vl8 + vl9 * vl10 + vl11 * vl12 + vl13 * vl14) * exchange);


       }

   </script>
    </form>
</body>
</html>
