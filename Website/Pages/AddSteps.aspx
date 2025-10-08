<%@ Page Language="VB" AutoEventWireup="false" Inherits="SV.Portal.UI.Modules.WF.AddSteps,SV.Portal.UI.Modules" %>

<%@ Register Assembly="DevExpress.Web.v16.1, Version=16.1.2.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.Web" TagPrefix="dx" %>

<%@ Register assembly="DevExpress.XtraReports.v16.1.Web, Version=16.1.2.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" namespace="DevExpress.XtraReports.Web" tagprefix="dx" %>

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
    DataSourceID="SQLDataSource" Width="100%" ID="grid" EnableRowsCache="false" Font-Names="Arial" Font-Size="12px" 
        KeyFieldName="ID" ClientInstanceName="grid"               PreviewFieldName="Remark" Theme="DevEx">
            <Settings ShowTitlePanel="true" />
            <SettingsText Title="Các bước trong quy trình" ConfirmDelete="Bạn có muốn xóa bản ghi này không?" />         
            <SettingsBehavior ConfirmDelete="True" />
            <SettingsCommandButton>
            <ShowAdaptiveDetailButton ButtonType="Image"></ShowAdaptiveDetailButton>
            <HideAdaptiveDetailButton ButtonType="Image"></HideAdaptiveDetailButton>
                <NewButton Text="Thêm mới">
                    <Image Url="/images/admin/add.gif">
                    </Image>
                </NewButton>
                <UpdateButton Text="Cập nhật">
                    <Image Url="/images/admin/save.png">
                    </Image>
                </UpdateButton>
                <CancelButton Text="Hủy bỏ">
                    <Image Url="/images/admin/back.png">
                    </Image>
                </CancelButton>
                <EditButton Text="Sửa">
                    <Image Url="/images/admin/edit.png">
                    </Image>
                </EditButton>
                <DeleteButton Text="Xóa">
                    <Image Url="/images/admin/delete.gif">
                    </Image>
                </DeleteButton>
            </SettingsCommandButton>

            <Columns>
                <dx:GridViewCommandColumn ShowNewButtonInHeader="true" ShowEditButton="true" VisibleIndex="0" ShowDeleteButton="true"/>
                <dx:GridViewDataTextColumn FieldName="ID" VisibleIndex="1" ReadOnly="True" Visible="false">
                <EditFormSettings Visible="False" />
                </dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn FieldName="Name" VisibleIndex="2" Caption="Bước" />               
                <dx:GridViewDataTextColumn Caption="Mô tả" FieldName="Description" VisibleIndex="3"/> 
                <dx:GridViewDataTextColumn Caption="Quy trình" FieldName="WorkflowName" VisibleIndex="4">
                    <EditFormSettings Visible="False" />
                </dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn Caption="Dự án" FieldName="ProjectName" VisibleIndex="5">
                    <EditFormSettings Visible="False" />
                </dx:GridViewDataTextColumn>
                <dx:GridViewDataCheckColumn Caption="Is First" FieldName="IsFirst" VisibleIndex="6" />
                <dx:GridViewDataCheckColumn Caption="Can Reject" FieldName="CanReject" VisibleIndex="7" />
             
               
            </Columns>
            <Templates>
                <EditForm>                 
                    <div style="margin-top: 5px; width:500px;">
                     <dx:ASPxGridViewTemplateReplacement ID="Editors" ReplacementType="EditFormEditors"
                                            runat="server">
                     </dx:ASPxGridViewTemplateReplacement>                   
                    <dx:ASPxGridViewTemplateReplacement ID="UpdateButton" ReplacementType="EditFormUpdateButton" Text="Cập nhật"
                        runat="server">
                    </dx:ASPxGridViewTemplateReplacement>
                    <dx:ASPxGridViewTemplateReplacement ID="CancelButton" ReplacementType="EditFormCancelButton" Text="Hủy bỏ"
                        runat="server">
                    </dx:ASPxGridViewTemplateReplacement>           
                    </div>
                </EditForm>               
            </Templates>
            <SettingsPager PageSize="14"></SettingsPager>          
           <SettingsContextMenu Enabled="true" />
           
        </dx:ASPxGridView>
 
</div>
<div style="height:30px">
                            <dx:ASPxButton ID="btnSelect" runat="server" Text="Trở lại">
                                <ClientSideEvents Click="ReturnToParentPage" />
                                </dx:ASPxButton>
 </div>
        <asp:SqlDataSource ID="SQLDataSource" ConnectionString="<%$ ConnectionStrings:PortalConnectionString %>" runat="server" 
            SelectCommand="[WF_WorkflowStep_SelectAll]" SelectCommandType="StoredProcedure"
            InsertCommand="[WF_WorkflowStep_Insert]" InsertCommandType="StoredProcedure" 
            UpdateCommand="[WF_WorkflowStep_Update]" UpdateCommandType="StoredProcedure" 
            DeleteCommand="[WF_WorkflowStep_Delete]" DeleteCommandType="StoredProcedure" >
    <InsertParameters>
     <asp:Parameter Name="WorkflowID" Type="Int32" />
     <asp:Parameter Name="WorkflowName" Type="String" />
     <asp:Parameter Name="Description" Type="String" /> 
     <asp:Parameter Name="Name" Type="String" />   
     <asp:Parameter Name="ProjectID" Type="Int32" />   
     <asp:Parameter Name="ProjectName" Type="String" />
     <asp:Parameter Name="CreatedBy" Type="Int32" />
     <asp:Parameter Name="IsFirst" Type="Boolean" />
     <asp:Parameter Name="CanReject" Type="Boolean" />
    </InsertParameters>
    <DeleteParameters>
      <asp:Parameter Name="ID" Type="Int32" />
    </DeleteParameters>
    <UpdateParameters>
     <asp:Parameter Name="WorkflowID" Type="Int32" />
     <asp:Parameter Name="WorkflowName" Type="String" />
     <asp:Parameter Name="Description" Type="String" /> 
     <asp:Parameter Name="Name" Type="String" />   
     <asp:Parameter Name="ProjectID" Type="Int32" />   
     <asp:Parameter Name="ProjectName" Type="String" />
     <asp:Parameter Name="UpdatedBy" Type="Int32" />
     <asp:Parameter Name="IsFirst" Type="Boolean" />
     <asp:Parameter Name="CanReject" Type="Boolean" />
     <asp:Parameter Name="ID" Type="Int32" />
    </UpdateParameters>
    <SelectParameters>
        <asp:Parameter Name="wfid" Type="Int32" />
    </SelectParameters>
    </asp:SqlDataSource>
    </form>
</body>
</html>
