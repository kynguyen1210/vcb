<%@ Control Language="VB" AutoEventWireup="false" Inherits="SV.Portal.UI.Admin.ManageModuleDefinitions.EditModuleDef, SV.Portal.UI.Admin"  %>
<%@ Register assembly="DevExpress.Web.v16.1, Version=16.1.2.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" namespace="DevExpress.Web" tagprefix="dx" %>




 <dx:ASPxGridView runat="server" AutoGenerateColumns="False" 
    DataSourceID="SQLDataSource" Width="100%" ID="grid" EnableRowsCache="false" 
        KeyFieldName="ModuleDefID" ClientInstanceName="grid" Font-Names="Arial" Font-Size="12px"              PreviewFieldName="Remark" Theme="DevEx">
            <Settings ShowTitlePanel="true" />
            <SettingsText Title="Danh sách modules" ConfirmDelete="Bạn có muốn xóa bản ghi này không?" />         
            <SettingsBehavior ConfirmDelete="True" />
            <SettingsCommandButton>
            <ShowAdaptiveDetailButton ButtonType="Image"></ShowAdaptiveDetailButton>
            <HideAdaptiveDetailButton ButtonType="Image"></HideAdaptiveDetailButton>
                <NewButton Text="Add">
                    <Image Url="/images/admin/add.gif">
                    </Image>
                </NewButton>
                <UpdateButton Text="Save">
                    <Image Url="/images/admin/save.png">
                    </Image>
                </UpdateButton>
                <CancelButton Text="Cancel">
                    <Image Url="/images/admin/back.png">
                    </Image>
                </CancelButton>
                <EditButton Text="Edit">
                    <Image Url="/images/admin/edit.png">
                    </Image>
                </EditButton>
                <DeleteButton Text="Delete">
                    <Image Url="/images/admin/delete.gif">
                    </Image>
                </DeleteButton>
            </SettingsCommandButton>

            <Columns>
                <dx:GridViewCommandColumn ShowNewButtonInHeader="true" ShowEditButton="true" VisibleIndex="0" ShowDeleteButton="true"/>
                <dx:GridViewDataTextColumn FieldName="ModuleDefID" VisibleIndex="1" ReadOnly="True">
                <EditFormSettings Visible="False" />
                </dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn FieldName="FriendlyName" VisibleIndex="2" Caption="Tên module" />              
                <dx:GridViewDataTextColumn Caption="Mô tả" FieldName="Description" VisibleIndex="3"/>               
              <dx:GridViewDataTextColumn Caption="Đường dẫn" FieldName="DesktopSrc" VisibleIndex="4"/>
            </Columns>
            <Templates>
                <EditForm>                 
                    <div style="margin-top: 5px; width:900px">
                     <dx:ASPxGridViewTemplateReplacement ID="Editors" ReplacementType="EditFormEditors"
                                            runat="server">
                     </dx:ASPxGridViewTemplateReplacement>                   
                    <dx:ASPxGridViewTemplateReplacement ID="UpdateButton" ReplacementType="EditFormUpdateButton" Text="Save"
                        runat="server">
                    </dx:ASPxGridViewTemplateReplacement>
                    <dx:ASPxGridViewTemplateReplacement ID="CancelButton" ReplacementType="EditFormCancelButton" Text="Cancel"
                        runat="server">
                    </dx:ASPxGridViewTemplateReplacement>           
                    </div>
                </EditForm>               
            </Templates>
            <SettingsPager PageSize="18"></SettingsPager>          
           <SettingsContextMenu Enabled="true" />
           
        </dx:ASPxGridView>

<asp:SqlDataSource runat="server" ID="SQLDataSource" ConnectionString="<%$ ConnectionStrings:PortalConnectionString %>" 
     SelectCommand="ModuleDefinitions_SelectAll" SelectCommandType="StoredProcedure"
     DeleteCommand="ModuleDefinitions_Delete" DeleteCommandType="StoredProcedure"
     InsertCommand="ModuleDefinitions_Insert" InsertCommandType="StoredProcedure"
     UpdateCommand="ModuleDefinitions_Update"  UpdateCommandType="StoredProcedure"
    >
    <DeleteParameters>
        <asp:Parameter Name="ModuleDefID" DbType="Int16" />
    </DeleteParameters>
    <InsertParameters>
        <asp:Parameter Name="FriendlyName" DbType="String" />
        <asp:Parameter Name="DesktopSrc" DbType="String" />
        <asp:Parameter Name="Description" DbType="String" />
        <asp:Parameter Name="ControlClass" DbType="String" />
        <asp:Parameter Name="ModuleDefinitionTypeId" DbType="Int32" DefaultValue="0"/>
    </InsertParameters>
    <UpdateParameters>
        <asp:Parameter Name="FriendlyName" DbType="String" />
        <asp:Parameter Name="DesktopSrc" DbType="String" />
        <asp:Parameter Name="Description" DbType="String" />
        <asp:Parameter Name="ControlClass" DbType="String" />
        <asp:Parameter Name="ModuleDefinitionTypeId" DbType="Int32" DefaultValue="0"/>
        <asp:Parameter Name="ModuleDefID" DbType="Int32" />
    </UpdateParameters>
</asp:SqlDataSource>




