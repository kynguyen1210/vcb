<%@ Page Language="VB" AutoEventWireup="false" Inherits="SV.Portal.UI.Modules.CT_PCA.Page_CT_PCA,SV.Portal.UI.Modules" %>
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
                 if (txtDEBIT_AMT_LCY.GetText() == '') {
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
        <label for="inputAddress"><%=lbCLEARING_ID %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:DropDownList runat="server" id="cboCLEARING_ID" CssClass="form-control" onchange="javascript:ChangeCLEARING_ID(0)" />
    </div>
    </div>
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
        <label for="InputDEBIT_AMT_LCY"><%=lbDEBIT_AMT_LCY %></label>
		</div>
		<div class="form-group col-sm-3">
        <dx:ASPxTextBox runat="server" id="txtDEBIT_AMT_LCY" CssClass="form-control" DisplayFormatString="n2" ClientInstanceName="txtDEBIT_AMT_LCY" /></div>
<div class="form-group col-sm-2">
        <label for="inputAddress"><%=lbDEAL_RATE %></label>
		</div>
		<div class="form-group col-sm-3">
         <dx:ASPxTextBox runat="server" id="txtDEAL_RATE" CssClass="form-control" DisplayFormatString="n2" Text="1" Enabled="false"/>
    </div>
</div>
<div class="form-row">
		<div class="form-group col-sm-2">
        <label for="InputCREDIT_ACC"><%=lbCREDIT_ACC %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:DropDownList runat="server" id="cboCREDIT_ACC" CssClass="form-control" /></div>
<div class="form-group col-sm-2">
        <label for="inputAddress"><%=lbCREDIT_CURR %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:TextBox runat="server" id="txtCREDIT_CURR" CssClass="form-control" Enabled="false" />
    </div>
</div>
<div class="form-row">
		<div class="form-group col-sm-2">
        <label for="InputCREDIT_LCY"><%=lbCREDIT_LCY %></label>
		</div>
		<div class="form-group col-sm-3">
         <dx:ASPxTextBox runat="server" id="txtCREDIT_LCY" CssClass="form-control" DisplayFormatString="n2" ClientInstanceName="txtCREDIT_LCY" /></div>
<div class="form-group col-sm-2">
        <label for="inputAddress"><%=lbSEND_INFO %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:TextBox runat="server" id="txtSEND_INFO" CssClass="form-control" />
    </div>
</div>
<div class="form-row">
		<div class="form-group col-sm-2">
        <label for="InputBENIFIT_NAME"><%=lbBENIFIT_NAME %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:TextBox runat="server" id="txtBENIFIT_NAME" CssClass="form-control" /></div>
<div class="form-group col-sm-2">
        <label for="inputAddress"><%=lbBENIFIT_ADDRESS %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:TextBox runat="server" id="txtBENIFIT_ADDRESS" CssClass="form-control" />
    </div>
</div>
<div class="form-row">
		<div class="form-group col-sm-2">
        <label for="InputBENIFIT_PHONE"><%=lbBENIFIT_PHONE %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:TextBox runat="server" id="txtBENIFIT_PHONE" CssClass="form-control" /></div>
<div class="form-group col-sm-2">
        <label for="inputAddress"><%=lbBENIFIT_TAXCODE %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:TextBox runat="server" id="txtBENIFIT_TAXCODE" CssClass="form-control" />
    </div>
</div>
<div class="form-row">
		<div class="form-group col-sm-2">
        <label for="InputIDENT_CARD"><%=lbIDENT_CARD %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:TextBox runat="server" id="txtIDENT_CARD" CssClass="form-control" /></div>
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
        <asp:TextBox runat="server" id="txtTELLER_ID" CssClass="form-control" Enabled="false" /></div>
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
        <asp:HiddenField runat="server" ID="hdAmount" />
        <asp:HiddenField runat="server" ID="hdCURR" Value="USD" />
<script>
    $(document).ready(function () {
        var id ='<%=id%>';
        ChangeCLEARING_ID(id);
    })

    function ChangeCLEARING_ID(id) {
        var obj = document.getElementById('<%= cboCLEARING_ID.ClientID %>');
        if (obj != null) {
            var vl = obj.options[obj.selectedIndex].value;
            $.ajax({
                type: "GET",
                dataType: "json",
                data: "ID=" + vl,
                url: "/Services/GetWithdrawal.ashx",
                success: function (data) {
                    $('#<%=txtCREDIT_LCY.ClientID%>').val(data.AMOUNT);
                }
            });
        }
    }
    function ChangeCURR() {
        var obj = document.getElementById('<%= cboDEBIT_CURR.ClientID %>');
        if (obj != null) {
            var vl = obj.options[obj.selectedIndex].value;
            $('#<%=txtCREDIT_CURR.ClientID%>').val(vl);
             $('#<%=hdCURR.ClientID%>').val(vl);
        }
    }
      $('#<%=txtDEBIT_AMT_LCY.ClientID%>').change(function () {
           setvalue();
       });       
       function setvalue() {
           var vl = txtDEBIT_AMT_LCY.GetText();
           txtCREDIT_LCY.SetText(parseFloat(vl));
           $('#<%= hdAmount.ClientID %>').val(parseFloat(vl));
       }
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
