<%@ Page Language="VB" AutoEventWireup="false" Inherits="SV.Portal.UI.Modules.WF.EditStepInfor,SV.Portal.UI.Modules" %>

<%@ Register Assembly="DevExpress.Web.v16.1, Version=16.1.2.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.Web" TagPrefix="dx" %>

<%@ Register assembly="DevExpress.XtraReports.v16.1.Web, Version=16.1.2.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" namespace="DevExpress.XtraReports.Web" tagprefix="dx" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <link href="/BoxData/Interface/Admin/adminstyle.css" rel="stylesheet" />
     <script type="text/javascript">
        function ReturnToParentPage() {
            var parentWindow = window.parent;
            // parentWindow.SelectAndClosePopup(ASPxTextBox1.GetValue());
           // alert('hihi');
            parentWindow.Refresh();
        }
    </script>
</head>
<body>
    <form id="form1" runat="server">
<div style="height:400px;" >
<table class="admintable">
    <tr>
        <td>Quy trình</td><td><asp:Label runat="server" ID="lbQuytrinh"></asp:Label></td>
        <td></td><td></td>
    </tr>
    <tr>
        <td>Bước</td><td><asp:Label runat="server" ID="lbBuoc"></asp:Label></td>
        <td></td><td></td>
    </tr>
    <tr>
       <td>Bước sau</td>
        <td colspan="3">
            <dx:ASPxCheckBoxList ID="chkNextSteps" runat="server" ValueType="System.String" Width="500px" Height="60px" RepeatColumns="3"></dx:ASPxCheckBoxList>
       </td>
   </tr>
    
    <tr>
        <td>
            Bước trước</td>
        <td colspan="3">          
            <dx:ASPxCheckBoxList ID="chkPrevSteps" runat="server" ValueType="System.String" Width="500px" Height="60px" RepeatColumns="3"></dx:ASPxCheckBoxList>
        </td>
        
    </tr>
    <tr>
        <td>Nhóm thực hiện</td><td colspan="3">

            <dx:ASPxCheckBoxList ID="chkRoles" runat="server" ValueType="System.String" Width="500px" Height="60px" RepeatColumns="3"></dx:ASPxCheckBoxList>
                           </td>
    </tr>
    <tr>
        <td>
            Duration
        </td>
        <td>
            <asp:TextBox ID="txtDuration" runat="server" Width="170px"></asp:TextBox>
        </td>
        <td>
            Không kể ngày nghỉ
        </td>
        <td>
            <asp:CheckBox ID="IsOnlyWorking" runat="server"></asp:CheckBox>
        </td>
    </tr>
    <tr>
        <td>
            &nbsp;</td>
        <td>
            <dx:ASPxButton ID="btnSave" runat="server" Text="Lưu lại" OnClick="btnSave_Click">
                
            </dx:ASPxButton>
         <dx:ASPxButton ID="btnSelect" runat="server" Text="Trở lại">
                                <ClientSideEvents Click="ReturnToParentPage" />
                                </dx:ASPxButton></td>
    </tr>
</table>
 
</div>
<div style="height:30px">
 </div>
        
    </form>
</body>
</html>
