<%@ Page Language="VB" AutoEventWireup="false" Inherits="SV.Portal.UI.Modules.WF.History,SV.Portal.UI.Modules" %>
<%@ Register Assembly="DevExpress.Web.v16.1, Version=16.1.2.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.Web" TagPrefix="dx" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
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
                        <dx:ASPxGridView runat="server" AutoGenerateColumns="False" 
    DataSourceID="SQLDataSource" Width="100%" ID="grid" EnableRowsCache="false" 
        KeyFieldName="ID" ClientInstanceName="grid"               PreviewFieldName="Remark" Theme="DevEx">
            <Settings ShowTitlePanel="true" />          
            <Columns>                
                <dx:GridViewDataTextColumn FieldName="ID" VisibleIndex="1" ReadOnly="True" Visible="false"></dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn FieldName="ActionTypeId" VisibleIndex="2" Caption="Loại" Width="100px" Visible="false" />
                <dx:GridViewDataTextColumn FieldName="ActionTypeName" VisibleIndex="2" Caption="Loại" Width="100px" />
                <dx:GridViewDataTextColumn FieldName="ObjectID" VisibleIndex="2" Caption="ObjID" Width="100px" Visible="false" />
                <dx:GridViewDataTextColumn FieldName="ObjectNumber" Caption="Mã số" VisibleIndex="3" Width="100px"/>
                <dx:GridViewDataTextColumn FieldName="ObjectType" Caption="Object Type" VisibleIndex="3"/>
                <dx:GridViewDataTextColumn FieldName="ObjectTitle" Caption="Object Title" VisibleIndex="3" Width="300px" />
                <dx:GridViewDataTextColumn FieldName="UserName" Caption="Người thực hiện" VisibleIndex="6" Width="150px"/>
                <dx:GridViewDataTextColumn FieldName="ReceivedDate" Caption="Ngày nhận" VisibleIndex="6" Width="200px"/>
                <dx:GridViewDataTextColumn FieldName="CurrentWorkflowStepName" Caption="Bước" VisibleIndex="7" Width="200px"/>
                <dx:GridViewDataTextColumn FieldName="WorkflowName" Caption="Quy trình" VisibleIndex="8" Width="200px"/>                
                <dx:GridViewDataTextColumn FieldName="IsReject" Caption="Reject" VisibleIndex="9" Width="150px" Visible="false"/>             
            </Columns> 
            <FormatConditions>
                <dx:GridViewFormatConditionHighlight FieldName="ObjectTitle" Expression="IsReject='True'" Format="LightRedFillWithDarkRedText" /> 
                <dx:GridViewFormatConditionHighlight FieldName="ActionTypeName" Expression="ActionTypeName='Working'" Format="LightRedFillWithDarkRedText" /> 
                <dx:GridViewFormatConditionHighlight FieldName="ActionTypeName" Expression="ActionTypeName='Management'" Format="GreenFillWithDarkGreenText" />
            </FormatConditions>
            <SettingsPager PageSize="14"></SettingsPager>  
        </dx:ASPxGridView>
 
</div>

        <asp:SqlDataSource ID="SQLDataSource" ConnectionString="<%$ ConnectionStrings:PortalConnectionString %>" runat="server" 
    SelectCommand="select * from WF_ObjectAssignedUser where objectId=@objid order by ReceivedDate desc" SelectCommandType="Text">
    <SelectParameters>
        <asp:Parameter Name="objId" Type="String" />
    </SelectParameters>
</asp:SqlDataSource>
    </form>
</body>
</html>
