<%@ Page Language="VB" AutoEventWireup="false" Inherits="SV.Portal.UI.Modules.LOAN_LIMIT.Page_LOAN_LIMIT3,SV.Portal.UI.Modules" %>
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
    </script>
</head>
<body style="background:#fff;">
    <form id="form1" runat="server">
        <SV:CtlNotification runat="server" ID="CtlNotification" />
        <div style="width:95%; background:#fff;">
               <div class="form-row">    
                   <div class="form-group col-sm-2">          
                   <label for="Input"><%=lbCode %></label>    </div>    
                   <div class="form-group col-sm-4"><asp:DropDownList runat="server" id="cboCode" CssClass="form-control">
                                                       <asp:ListItem Value="A02-GIOI HAN CHO VAY NGAN HAN" Text="A02-GIOI HAN CHO VAY NGAN HAN"></asp:ListItem>
                                                       <asp:ListItem Value="A03-GIOI HAN CHIET KHAU" Text="A03-GIOI HAN CHIET KHAU"></asp:ListItem>
                                                       <asp:ListItem Value="A04-GIOI HAN BAO LANH NGAN HAN" Text="A04-GIOI HAN BAO LANH NGAN HAN "></asp:ListItem>
                                                       <asp:ListItem Value="A05-GIOI HAN L/C NGAN HAN" Text="A05-GIOI HAN L/C NGAN HAN"></asp:ListItem>
                                                       <asp:ListItem Value="A06-GIOI HAN BAO THANH TOAN" Text="A06-GIOI HAN BAO THANH TOAN"></asp:ListItem>
                                                       <asp:ListItem Value="A10-GIOI HAN THAU CHI" Text="A10-GIOI HAN THAU CHI"></asp:ListItem>
                                                       <asp:ListItem Value="A11-GIOI HAN THE TIN DUNG" Text="A11-GIOI HAN THE TIN DUNG"></asp:ListItem>
                                                       <asp:ListItem Value="A12-GIOI HAN NGAN HAN KHAC" Text="A12-GIOI HAN NGAN HAN KHAC"></asp:ListItem>
                                                       <asp:ListItem Value="A14-GIOI HAN TIN DUNG DOI TAC" Text="A14-GIOI HAN TIN DUNG DOI TAC"></asp:ListItem>
                                                       <asp:ListItem Value="B02-GIOI HAN CHO VAY DADT" Text="B02-GIOI HAN CHO VAY DADT"></asp:ListItem>
                                                       <asp:ListItem Value="B03-GIOI HAN CHO VAY TRUNG DAI HAN" Text="B03-GIOI HAN CHO VAY TRUNG DAI HAN "></asp:ListItem>
                                                       <asp:ListItem Value="B04-GIOI HAN BAO LANH DADT" Text="B04-GIOI HAN BAO LANH DADT"></asp:ListItem>
                                                       <asp:ListItem Value="B05-GIOI HAN BAO LANH TRUNG DAI HAN" Text="B05-GIOI HAN BAO LANH TRUNG DAI HAN"></asp:ListItem>
                                                       <asp:ListItem Value="B06-GIOI HAN L/C TRUNG DAI HAN" Text="B06-GIOI HAN L/C TRUNG DAI HAN"></asp:ListItem>
                                                       <asp:ListItem Value="B07-GHTD TRUNG DAI HAN KHAC" Text="B07-GHTD TRUNG DAI HAN KHAC"></asp:ListItem>
                                                       <asp:ListItem Value="T02-GH MUA TRAI PHIEU DOANH NGHIEP" Text="T02-GH MUA TRAI PHIEU DOANH NGHIEP "></asp:ListItem>
                                                       <asp:ListItem Value="T03-GH BAO LANH THANH TOAN TPDN" Text="T03-GH BAO LANH THANH TOAN TPDN"></asp:ListItem>                                                   
                                                    </asp:DropDownList>
                   </div>
                    <div class="form-group col-sm-2"><label for="Input"><%=lbCIFNo %></label></div>    
                   <div class="form-group col-sm-3"><asp:TextBox runat="server" id="txtCIFNo" CssClass="form-control" /></div>
                     <div class="form-group col-sm-1">                        
                  <img src="/images/admin/find.gif" alt="0" border="0" width="16px" id="btnSearch" /> </div>
               </div>
<div class="form-row">    
    <div class="form-group col-sm-2">          <label for="Input"><%=lbApplicantName %></label>    </div>    
    <div class="form-group col-sm-4"><asp:TextBox runat="server" id="txtApplicantName" CssClass="form-control" Enabled="false" /></div>
<div class="form-group col-sm-2">          <label for="Input"><%=lbLimitLevel %></label>    </div>    
    <div class="form-group col-sm-4"><asp:DropDownList runat="server" id="cboLimitLevel" CssClass="form-control">                                     
                                        <asp:ListItem Text="Level 3" Value="3"></asp:ListItem>
                                     </asp:DropDownList></div>

</div>
<div class="form-row">    
    <div class="form-group col-sm-2">          <label for="Input"><%=lbLimitName %></label>    </div>    
    <div class="form-group col-sm-4"><asp:TextBox runat="server" id="txtLimitName" CssClass="form-control" /></div>
<div class="form-group col-sm-2">          <label for="Input"><%=lbLimitType %></label>    </div>    
    <div class="form-group col-sm-4"><asp:TextBox runat="server" id="txtLimitType" CssClass="form-control" /></div>
</div>
<div class="form-row">    
    <div class="form-group col-sm-2">          <label for="Input"><%=lbLimitAmount %></label>    </div>    
    <div class="form-group col-sm-4"><dx:ASPxTextBox runat="server" id="txtLimitAmount" CssClass="form-control" DisplayFormatString="n" /></div>
<div class="form-group col-sm-2">          <label for="Input"><%=lbLimitDescription %></label>    </div>    
    <div class="form-group col-sm-4"><asp:TextBox runat="server" id="txtLimitDescription" CssClass="form-control" /></div>
</div>
<div class="form-row">    
   <%-- <div class="form-group col-sm-2">          <label for="Input"><%=lbCustomerLimit %></label>    </div>    
    <div class="form-group col-sm-4"><dx:ASPxTextBox runat="server" id="txtCustomerLimit" CssClass="form-control" /></div>--%>
<div class="form-group col-sm-2">          <label for="Input"><%=lbCurr %></label>    </div>    
    <div class="form-group col-sm-4"><asp:DropDownList runat="server" id="cboCurr" CssClass="form-control" /></div>
    <div class="form-group col-sm-2">          <label for="Input"><%=lbAppliedDate %></label>    </div>    
    <div class="form-group col-sm-4"><dx:ASPxDateEdit runat="server" id="txtAppliedDate" CssClass="form-control" /></div>
</div>
<div class="form-row">    
  <%--  <div class="form-group col-sm-2">          <label for="Input"><%=lbParentId %></label>    </div>    
    <div class="form-group col-sm-4"><asp:DropDownList runat="server" id="cboParentId" CssClass="form-control" /></div>--%>


</div>
<div class="form-row">    
    <div class="form-group col-sm-2">          <label for="Input"><%=lbApprovedDate %></label>    </div>    
    <div class="form-group col-sm-4"><dx:ASPxDateEdit runat="server" id="txtApprovedDate" CssClass="form-control" /></div>
        <div class="form-group col-sm-2">          <label for="Input"><%=lbStartDate %></label>    </div>    
    <div class="form-group col-sm-4"><dx:ASPxDateEdit runat="server" id="txtStartDate" CssClass="form-control" /></div>
</div>
<div class="form-row">    

    <div class="form-group col-sm-2">          <label for="Input"><%=lbShared %></label>    </div>    
    <div class="form-group col-sm-4"><asp:CheckBox runat="server" id="chkShared" /></div>
<div class="form-group col-sm-2">          <label for="Input"><%=lbRevolving %></label>    </div>    
    <div class="form-group col-sm-4"><asp:CheckBox runat="server" id="chkRevolving" /></div>

</div>
<div class="form-row">    
    <div class="form-group col-sm-2">          <label for="Input"><%=lbSecure %></label>    </div>    
    <div class="form-group col-sm-4"><asp:CheckBox runat="server" id="chkSecure"  /></div>

</div>
<div class="form-row">    
    <div class="form-group col-sm-2">          <label for="Input"><%=lbExpireDate %></label>    </div>    
    <div class="form-group col-sm-4"><dx:ASPxDateEdit runat="server" id="txtExpireDate" CssClass="form-control" /></div>

<%--    <div class="form-group col-sm-2">          <label for="Input"><%=lbApprovedUnit %></label>    </div>    
    <div class="form-group col-sm-4"><asp:TextBox runat="server" id="txtApprovedUnit" CssClass="form-control" /></div>--%>
<div class="form-group col-sm-2">          <label for="Input"><%=lbStatus %></label>    </div>    
    <div class="form-group col-sm-4"><asp:TextBox runat="server" id="txtStatus" CssClass="form-control" /></div>

</div>
<%--<div class="form-row">    
    <div class="form-group col-sm-2">          <label for="Input"><%=lbNextReviewDate %></label>    </div>    
    <div class="form-group col-sm-4"><dx:ASPxDateEdit runat="server" id="txtNextReviewDate" CssClass="form-control" /></div>
<div class="form-group col-sm-2">          <label for="Input"><%=lbRemark %></label>    </div>    
    <div class="form-group col-sm-4"><asp:TextBox runat="server" id="txtRemark" CssClass="form-control" /></div>

</div>--%>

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
  <asp:HiddenField runat="server" ID="hdAccount" />
<asp:HiddenField runat="server" ID="hdAccountName" />
<script>
    $('#btnSearch').click(function () {
        var vl = $('#<%= txtCIFNo.ClientID%>').val();
        $.ajax({
            type: "GET",
            dataType: "json",
            data: "CFINO=" + vl,
            url: "/Services/GetCIFNO.ashx",
            success: function (text) {
                $('#<%=txtApplicantName.ClientID%>').val(text.CFSNME);
                $('#<%=hdAccountName.ClientID%>').val(text.CFSNME);
            }
        });

    }) 
</script>


        <table>
            <tr>
                <td>
                     <dx:ASPxButton ID="btnSave" runat="server" Text="Cập nhật" OnClick="btnSave_Click">                            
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
