<%@ Page Language="VB" AutoEventWireup="false" Inherits="SV.Portal.UI.Modules.PRODUCT.Page_PRODUCT,SV.Portal.UI.Modules" %>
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
    <div style="width:95%; background:#fff;">   
    <table>
        <tr>
            <td><%=lbCODE %></td>
            <td>
                <asp:TextBox runat="server" ID="txtCODE" Width="300"></asp:TextBox>
            </td>
        </tr>
        <tr>
            <td><%=lbNAME %></td>
            <td>
                <asp:TextBox runat="server" ID="txtNAME" Width="300"></asp:TextBox>
            </td>
        </tr>
        <tr>
            <td><%=lbCLIENT_TYPE %></td>
            <td>
                <asp:DropDownList runat="server" ID="cboCLIENT_TYPE" Width="300">
                    <asp:ListItem Value="" Text=""></asp:ListItem>
                     <asp:ListItem Value="P" Text="Personal"></asp:ListItem>
                     <asp:ListItem Value="C" Text="Company"></asp:ListItem>
                </asp:DropDownList>
            </td>
        </tr>
        <tr>
            <td><%=lbSUBTYPE %></td>
            <td>
                <asp:DropDownList runat="server" ID="cboSUBTYPE" Width="300">
                    <asp:ListItem Value="" Text=""></asp:ListItem>
                     <asp:ListItem Value="LCK" Text="Lãi cuối kỳ"></asp:ListItem>
                     <asp:ListItem Value="LDK" Text="Lãi định kỳ"></asp:ListItem>
                     <asp:ListItem Value="LTT" Text="Lãi trả trước"></asp:ListItem>
                </asp:DropDownList>
            </td>
        </tr>
        <tr>
            <td><%=lbAMOUNT %></td>
            <td>
                <asp:TextBox runat="server" ID="txtAMOUNT" Width="300"></asp:TextBox>
            </td>
        </tr>
        <tr>
            <td><%=lbINTEREST %></td>
            <td>
                <asp:TextBox runat="server" ID="txtINTEREST" Width="300"></asp:TextBox>
            </td>
        </tr>
         <tr>
            <td>Months</td>
            <td>
                <asp:TextBox runat="server" ID="txtMATURITY" Width="300"></asp:TextBox>
            </td>
        </tr>
         <tr>
            <td><%=lbREQ_INT %></td>
            <td>
                <asp:TextBox runat="server" ID="txtREQ_INT" Width="300"></asp:TextBox>
            </td>
        </tr>
        <tr>
            <td><%=lbDESCRIPTION %></td>
            <td>
                <asp:TextBox runat="server" ID="txtDESCRIPTION" Width="300"></asp:TextBox>
            </td>
        </tr>
       
        <tr>
            <td><%=lbCURR %></td>
            <td>
                <asp:DropDownList runat="server" ID="cboCURR" Width="300"></asp:DropDownList>
            </td>
        </tr>
        <tr>
            <td><%=lbAMOUNT_MIN %></td>
            <td>
                <asp:TextBox runat="server" ID="txtAMOUNT_MIN" Width="300"></asp:TextBox>
            </td>
        </tr>
        <tr>
            <td><%=lbAMOUNT_MAX %></td>
            <td>
                <asp:TextBox runat="server" ID="txtAMOUNT_MAX" Width="300"></asp:TextBox>
            </td>
        </tr>
        <tr>
            <td><%=lbINTEREST_MIN %></td>
            <td>
                <asp:TextBox runat="server" ID="txtINTEREST_MIN" Width="300"></asp:TextBox>
            </td>
        </tr>
        <tr>
            <td><%=lbINTEREST_MAX %></td>
            <td>
                <asp:TextBox runat="server" ID="txtINTEREST_MAX" Width="300"></asp:TextBox>
            </td>
        </tr>  
        <tr>
            <td>UOM</td>
            <td>
                <asp:DropDownList runat="server" ID="cboUOM" Width="300">
                    <asp:ListItem Text="YY" Value="YY"></asp:ListItem>
                    <asp:ListItem Text="MM" Value="MM"></asp:ListItem>
                    <asp:ListItem Text="DD" Value="DD"></asp:ListItem>
                </asp:DropDownList>
            </td>
        </tr>   
        <tr>
            <td></td>
            <td>
                  <dx:ASPxButton ID="btnSave" runat="server" Text="Lưu lại" OnClick="btnSave_Click">                           
                                </dx:ASPxButton>            
                <dx:ASPxButton ID="btnClose" runat="server" Text="Thoát">
                                <ClientSideEvents Click="ReturnToParentPage" />
                                </dx:ASPxButton>
            </td>
        </tr>
    </table>
    </div>
    </form>
</body>
</html>
