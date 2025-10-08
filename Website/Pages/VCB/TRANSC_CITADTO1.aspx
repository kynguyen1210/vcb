<%@ Page Language="VB" AutoEventWireup="false" Inherits="SV.Portal.UI.Modules.TRANSC_CITAD_TO.Inc_Default1,SV.Portal.UI.Modules" %>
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
             if (txtAMT_DEBIT.GetText() == '') {
                 alert('Hãy nhập đầy đủ số liệu tiền');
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
        <div class="form-group col-sm-2">          <label for="Input"><%=lbSCT %></label>    </div>    
        <div class="form-group col-sm-4"><asp:TextBox runat="server" id="txtSCT" CssClass="form-control" Enabled="false" /></div>
<div class="form-group col-sm-2">          <label for="Input"><%=lbCTDATE %></label>    </div>    
        <div class="form-group col-sm-4"><dx:ASPxDateEdit runat="server" id="txtCTDATE" CssClass="form-control" Enabled="false" /></div>

    </div>
<div class="form-row">    
    <div class="form-group col-sm-2">          <label for="Input"><%=lbREF_NO %></label>    </div>    
    <div class="form-group col-sm-4"><asp:TextBox runat="server" id="txtREF_NO" CssClass="form-control" /></div>
    <div class="form-group col-sm-1">                        
            <img src="/images/admin/find.gif" alt="0" border="0" width="16px" id="btnSearch" />                                 
        </div>
<%--<div class="form-group col-sm-2">          <label for="Input"><%=lbCURR %></label>    </div>    
    <div class="form-group col-sm-4"><asp:TextBox runat="server" id="txtCURR" CssClass="form-control" /></div>--%>

</div>
<div class="form-row">    
    <div class="form-group col-sm-2">          <label for="Input"><%=lbNT4_DEBIT %></label>    </div>    
    <div class="form-group col-sm-4"><asp:TextBox runat="server" id="txtNT4_DEBIT" CssClass="form-control" Enabled="false" /></div>
<div class="form-group col-sm-2">          <label for="Input"><%=lbAMT_DEBIT %></label>    </div>    
    <div class="form-group col-sm-4"><dx:ASPxTextBox runat="server" id="txtAMT_DEBIT" CssClass="form-control" Enabled="false" ClientInstanceName="txtAMT_DEBIT" DisplayFormatString="n2" /></div>

</div>
<div class="form-row">    
    <div class="form-group col-sm-2">          <label for="Input"><%=lbACC_DEBIT %></label>    </div>    
    <div class="form-group col-sm-4"><asp:TextBox runat="server" id="txtACC_DEBIT" CssClass="form-control" Text="GLChitratienCMND" /></div>
<div class="form-group col-sm-2">          <label for="Input"><%=lbTELLER_ID %></label>    </div>    
    <div class="form-group col-sm-4"><asp:TextBox runat="server" id="txtTELLER_ID" CssClass="form-control" Enabled="false" /></div>

</div>
<div class="form-row">    
    <div class="form-group col-sm-2">          <label for="Input"><%=lbACC_CREDIT %></label>    </div>    
    <div class="form-group col-sm-4"><asp:TextBox runat="server" id="txtACC_CREDIT" CssClass="form-control" Text="GLTienmat" Enabled="false"/></div>
<div class="form-group col-sm-2">          <label for="Input"><%=lbNT4_CREDIT %></label>    </div>    
    <div class="form-group col-sm-4"><asp:TextBox runat="server" id="txtNT4_CREDIT" CssClass="form-control" Enabled="false" /></div>

</div>
<div class="form-row">    
    <div class="form-group col-sm-2">          <label for="Input"><%=lbAMT_CREDIT %></label>    </div>    
    <div class="form-group col-sm-4"><dx:ASPxTextBox runat="server" id="txtAMT_CREDIT" CssClass="form-control" ClientInstanceName="txtAMT_CREDIT" Enabled="false" DisplayFormatString="n2"  /></div>
<div class="form-group col-sm-2">          <label for="Input"><%=lbPAYER_NAME %></label>    </div>    
    <div class="form-group col-sm-4"><asp:TextBox runat="server" id="txtPAYER_NAME" CssClass="form-control" Enabled="false" /></div>

</div>
<div class="form-row">    
    <div class="form-group col-sm-2">          <label for="Input"><%=lbPAYEE_NAME %></label>    </div>    
    <div class="form-group col-sm-4"><asp:TextBox runat="server" id="txtPAYEE_NAME" CssClass="form-control" Enabled="false" /></div>
<div class="form-group col-sm-2">          <label for="Input"><%=lbID_NO %></label>    </div>    
    <div class="form-group col-sm-4"><asp:TextBox runat="server" id="txtID_NO" CssClass="form-control" Enabled="false" /></div>

</div>
<div class="form-row">    
    <div class="form-group col-sm-2">          <label for="Input"><%=lbPHONE %></label>    </div>    
    <div class="form-group col-sm-4"><asp:TextBox runat="server" id="txtPHONE" CssClass="form-control" /></div>
<div class="form-group col-sm-2">          <label for="Input"><%=lbISSUE_DATE %></label>    </div>    
    <div class="form-group col-sm-4"><dx:ASPxDateEdit runat="server" id="txtISSUE_DATE" CssClass="form-control" /></div>

</div>
<div class="form-row">    
    <div class="form-group col-sm-2">          <label for="Input"><%=lbISSUE_PLACE %></label>    </div>    
    <div class="form-group col-sm-4"><asp:TextBox runat="server" id="txtISSUE_PLACE" CssClass="form-control" Enabled="false" /></div>
<div class="form-group col-sm-2">          <label for="Input"><%=lbDESCIPTION %></label>    </div>    
    <div class="form-group col-sm-4"><asp:TextBox runat="server" id="txtDESCIPTION" CssClass="form-control" /></div>

</div>
<div class="form-row">    
    <div class="form-group col-sm-2">          <label for="Input"><%=lbTRANS_STATUS %></label>    </div>    
    <div class="form-group col-sm-4"><asp:TextBox runat="server" id="txtTRANS_STATUS" CssClass="form-control" Enabled="false" />
</div>
</div>
        <center>
           <table>
            <tr>
                <td>
                     <dx:ASPxButton ID="btnSave" runat="server" Text="Submit" OnClick="btnSave_Click">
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
     </center>

<asp:HiddenField runat="server" ID="hdAccount1" />
<asp:HiddenField runat="server" ID="hdAccount2" />
<asp:HiddenField runat="server" ID="hdACCTYPE" />
<asp:HiddenField runat="server" ID="hdCURR" />
<asp:HiddenField runat="server" ID="hdTYPECHARGE" />
<asp:HiddenField runat="server" ID="hdCUST_BAL" />
<asp:HiddenField runat="server" ID="hdNEW_CUST_BAL" />
<script>    

    $('#btnSearch').click(function () {             
        var ref = $('#<%= txtREF_NO.ClientID %>').val();
            $.ajax({
            type: "GET",
            dataType: "json",
            data: "code=" + ref,
            url: "/Services/GetCITADTO_Data.ashx",
            success: function (text) {
                $('#<%= txtID_NO.ClientID %>').val(text.ID_NO);
                $('#<%= txtNT4_DEBIT.ClientID %>').val(text.NT4_DEBIT);              
                txtAMT_DEBIT.SetText(text.AMT_DEBIT);
                txtAMT_CREDIT.SetText(text.AMT_DEBIT);
                $('#<%= txtNT4_CREDIT.ClientID %>').val(text.NT4_DEBIT);
                $('#<%= txtPAYER_NAME.ClientID %>').val(text.PAYER_NAME);
                $('#<%= txtPAYEE_NAME.ClientID %>').val(text.PAYEE_NAME);
                $('#<%= txtISSUE_DATE.ClientID %>').val(text.ISSUE_DATE);
                $('#<%= txtISSUE_PLACE.ClientID %>').val(text.ISSUE_PLACE);     
                $('#<%= txtPHONE.ClientID %>').val(text.PHONE);     
                },
                error: function () {
                    alert('Not found!');
                }

        });
    })
    
    
</script>

    </form>
</body>
</html>
