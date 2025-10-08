<%@ Page Language="VB" AutoEventWireup="false" Inherits="SV.Portal.UI.Modules.SIL_TL.Inc_Page_CLOSE,SV.Portal.UI.Modules" %>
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
    </script>
</head>
<body style="background:#fff;">
    <form id="form1" runat="server">
        
<SV:CtlNotification runat="server" ID="CtlNotification" />
    <div style="width:95%;">    

         <table width="100%">
             <tr>
                 <td colspan="3">
                     <div class="form-row"> 
                        <div class="form-group col-sm-2">          
                            <label for="Input"><%=lbSCT %></label>    </div>    
                         <div class="form-group col-sm-4"><asp:TextBox runat="server" id="txtSCT" CssClass="form-control" ReadOnly="true" /></div>
                    
                            <div class="form-group col-sm-2">          <label for="Input"><%=lbCTDATE %></label>    </div>    
                            <div class="form-group col-sm-4"><dx:ASPxDateEdit runat="server" id="txtCTDATE" CssClass="form-control" ReadOnly="true" Enabled="false" /></div>
                      
                        </div>
                        <div class="form-row">    
                            <div class="form-group col-sm-2">          <label for="Input"><%=lbCFINO %></label>    </div>    
                            <div class="form-group col-sm-4"><asp:TextBox runat="server" id="txtCFINO" CssClass="form-control" ReadOnly="true" /></div>
                        <div class="form-group col-sm-2">          <label for="Input"><%=lbCUST_ACC %></label>    </div>   
                            <div class="form-group col-sm-4"><asp:TextBox runat="server" id="txtCUST_ACC" CssClass="form-control" ReadOnly="true" /></div>
                        </div>
                        <div class="form-row">    
                            <div class="form-group col-sm-2">          <label for="Input"><%=lbAMOUNT_GOC %></label>    </div>    
                            <div class="form-group col-sm-4"><dx:ASPxTextBox runat="server" id="txtAMOUNT_GOC" CssClass="form-control" ReadOnly="true" /></div>
                        <div class="form-group col-sm-2">          <label for="Input"><%=lbAMOUNT_LAI %></label>    </div>    
                            <div class="form-group col-sm-4"><dx:ASPxTextBox runat="server" id="txtAMOUNT_LAI" CssClass="form-control" ReadOnly="true" /></div>
                        </div>
                        <div class="form-row">    
                            <div class="form-group col-sm-2">          <label for="Input"><%=lbAMOUNT %></label>    </div>    
                            <div class="form-group col-sm-4"><dx:ASPxTextBox runat="server" id="txtAMOUNT" CssClass="form-control" /></div>
                        <div class="form-group col-sm-2">          <label for="Input"><%=lbCURR_DEP %></label>    </div>    
                            <div class="form-group col-sm-4"><asp:TextBox runat="server" id="txtCURR_DEP" CssClass="form-control" ReadOnly="true" /></div>

                        </div>
                        <div class="form-row">    
                            <div class="form-group col-sm-2">          <label for="Input"><%=lbRECV_METHOD %></label>    </div>    
                            <div class="form-group col-sm-4">
                                <asp:DropDownList runat="server" id="cboRECV_METHOD" CssClass="form-control" onchange="javascript:ChangeMethod()">
                                    <asp:ListItem Text="" Value=""></asp:ListItem>
                                    <asp:ListItem Text="Tiền mặt" Value="Cash"></asp:ListItem>
                                    <asp:ListItem Text="Chuyển khoản" Value="Transfer"></asp:ListItem>
                                    <asp:ListItem Text="GL" Value="GL"></asp:ListItem>
                                </asp:DropDownList>
                                
                                </div>
                        <div class="form-group col-sm-2">          <label for="Input"><%=lbRECV_ACC %></label>    </div>    
                            <div class="form-group col-sm-4"><asp:DropDownList runat="server" id="cboRECV_ACC" CssClass="form-control">
                                                                <asp:ListItem Text="" Value=""></asp:ListItem>
                                                                <asp:ListItem Text="GL Tiền mặt TTV" Value="TTV"></asp:ListItem>
                                                                <asp:ListItem Text="Số TK DD" Value="DD"></asp:ListItem>
                                                                <asp:ListItem Text="Số TK GL" Value="GL"></asp:ListItem>
                                                             </asp:DropDownList></div>

                        </div>
                        <div class="form-row">    
                            <div class="form-group col-sm-2">          <label for="Input"><%=lbACC_NO %></label>    </div>    
                            <div class="form-group col-sm-4"><asp:TextBox runat="server" id="txtACC_NO" CssClass="form-control"/></div>
                       
                        <div class="form-group col-sm-2">          <label for="Input"><%=lbNOTE %></label>    </div>    
                            <div class="form-group col-sm-4"><asp:TextBox runat="server" id="txtNOTE" CssClass="form-control" /></div>

                        </div>
                        
                 
                 </td>
             </tr>
            <tr>
                <td>
                     &nbsp;</td>              
              
                <td>
                     <dx:ASPxButton ID="btnClose" runat="server" Text="Close Account" OnClick="btnClose_Click">                            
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
            function ChangeMethod() {               
                var cbo = document.getElementById('<%= cboRECV_METHOD.ClientID %>');       
                var vl = cbo.options[cbo.selectedIndex].value;
                if (vl == 'Cash' || vl == 'GL')
                {                   
                    $('#<%=txtACC_NO.ClientID%>').attr("disabled", 'disabled');
                }
                else
                {
                    $('#<%=txtACC_NO.ClientID%>').removeAttr('disabled');                   
                }
            }
        </script>
    </div>
    </form>
</body>
</html>
