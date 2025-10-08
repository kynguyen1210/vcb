<%@ Control Language="VB" AutoEventWireup="false" Inherits="SV.Portal.UI.Admin.Roles.Inc_RoleList,SV.Portal.UI.Admin" %>
<%@ Register TagPrefix="SV" TagName="Title" Src="~/Controls/ModuleContainer.ascx"%>
<%@ Register assembly="DevExpress.Web.v16.1, Version=16.1.2.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" namespace="DevExpress.Web" tagprefix="dx" %>


<div class="pane_input">
        <div style="margin:0px auto;">
               <dx:ASPxGridView runat="server" AutoGenerateColumns="False" Font-Names="Arial" Font-Size="12px"
             DataSourceID="SQLDataSource" Width="100%" ID="grid"    KeyFieldName="RoleID" ClientInstanceName="grid" PreviewFieldName="Remark" Theme="DevEx">
            <SettingsText Title="Danh sách nhóm người dùng" ConfirmDelete="Bạn có muốn xóa bản ghi này không?" />
            <SettingsPager PageSize="20">
            </SettingsPager>
            <Settings ShowTitlePanel="True" ShowFilterRow="true" AutoFilterCondition="Contains" />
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
                <dx:GridViewDataTextColumn FieldName="RoleID" VisibleIndex="1" ReadOnly="True" Visible="false">
                <EditFormSettings Visible="False" />
                </dx:GridViewDataTextColumn>               
                 <dx:GridViewDataTextColumn Caption="Tên nhóm" FieldName="RoleName" VisibleIndex="1" Width="200px"/> 
                 <dx:GridViewDataTextColumn Caption="Mô tả" FieldName="Descriptions" VisibleIndex="2" Width="400px"></dx:GridViewDataTextColumn>
                 <dx:GridViewDataDateColumn Caption="Từ ngày" FieldName="StartDate" VisibleIndex="3"></dx:GridViewDataDateColumn>  
                 <dx:GridViewDataDateColumn Caption="Tới ngày" FieldName="EndDate" VisibleIndex="4"></dx:GridViewDataDateColumn>                            
            </Columns>
              <SettingsDetail ShowDetailRow="True" AllowOnlyOneMasterRowExpanded="false" />
            <Templates>
                <EditForm>                 
                    <div style="margin-top: 5px; width:600px">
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
                <DetailRow>
                    <dx:ASPxGridView runat="server" AutoGenerateColumns="False" 
                DataSourceID="UserRoleDataSource" Width="100%" ID="gridDetail" KeyFieldName="UserRoleID" ClientInstanceName="gridDetail" 
                        PreviewFieldName="Remark" OnBeforePerformDataSelect="gridDetail_BeforePerformDataSelect"
                Theme="DevEx" Font-Names="Arial" Font-Size="12px">
                        <SettingsCommandButton>
            <ShowAdaptiveDetailButton ButtonType="Image"></ShowAdaptiveDetailButton>
            <HideAdaptiveDetailButton ButtonType="Image"></HideAdaptiveDetailButton>
                <NewButton Text="Add User">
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
                                <dx:GridViewDataTextColumn FieldName="UserRoleID" VisibleIndex="1" ReadOnly="True" Visible="false">
                                <EditFormSettings Visible="False" />
                                </dx:GridViewDataTextColumn>
                                <dx:GridViewDataComboBoxColumn FieldName="UserID" Caption="User Name" VisibleIndex="1">
                                         <PropertiesComboBox DataSourceID="UserDataSource" IncrementalFilteringDelay="300" 
                                        IncrementalFilteringMode="Contains" TextField="FullName" TextFormatString="{0}" 
                                        ValueField="UserID" NullDisplayText="">
                                        <Columns>
                                            <dx:ListBoxColumn Caption="FullName" FieldName="FullName" Width="200px" />  
                                            <dx:ListBoxColumn FieldName="UserName" />                                                                    
                                        </Columns>                       
                                        </PropertiesComboBox>
                                     <EditFormSettings Visible="True" Caption="User name" />
                               </dx:GridViewDataComboBoxColumn>
                              <dx:GridViewDataDateColumn FieldName="StartDate" Caption="From Date" VisibleIndex="3"></dx:GridViewDataDateColumn>  
                              <dx:GridViewDataDateColumn FieldName="EndDate" Caption="To Date" VisibleIndex="4"></dx:GridViewDataDateColumn>            
                              <dx:GridViewDataCheckColumn FieldName="Enable" Caption="Visible" VisibleIndex="5"></dx:GridViewDataCheckColumn>
   
                </Columns>
                        <Templates>
                    <EditForm>                 
                    <div style="margin-top: 5px; width:600px">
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
                        </dx:ASPxGridView>
                </DetailRow>  
                            
            </Templates>
        </dx:ASPxGridView>

<asp:SqlDataSource ID="SQLDataSource" ConnectionString="<%$ ConnectionStrings:PortalConnectionString %>" runat="server" 
    SelectCommand="Roles_SelectAll" SelectCommandType="StoredProcedure"
    InsertCommand="Roles_Insert" InsertCommandType="StoredProcedure" 
    UpdateCommand="Roles_Update" UpdateCommandType="StoredProcedure" 
    DeleteCommand="Roles_Delete" DeleteCommandType="StoredProcedure" >
    <InsertParameters>
     <asp:Parameter Name="TypeRole" Type="Int32" DefaultValue="0" />
     <asp:Parameter Name="RoleName" Type="String" />
     <asp:Parameter Name="Descriptions" Type="String" /> 
     <asp:Parameter Name="StartDate" Type="DateTime" />   
     <asp:Parameter Name="EndDate" Type="DateTime" />   
     <asp:Parameter Name="AutoAssign" Type="Boolean" />
     <asp:Parameter Name="Image" Type="String" />     
    </InsertParameters>
    <DeleteParameters>
      <asp:Parameter Name="RoleID" Type="Int32" />
    </DeleteParameters>
    <UpdateParameters>   
      <asp:Parameter Name="TypeRole" Type="Int32" DefaultValue="0" />
     <asp:Parameter Name="RoleName" Type="String" />
     <asp:Parameter Name="Descriptions" Type="String" /> 
     <asp:Parameter Name="StartDate" Type="DateTime" />   
     <asp:Parameter Name="EndDate" Type="DateTime" />   
     <asp:Parameter Name="AutoAssign" Type="Boolean" />
     <asp:Parameter Name="Image" Type="String" />          
     <asp:Parameter Name="RoleID" Type="Int32" />
    </UpdateParameters>
    </asp:SqlDataSource>
    
 <asp:SqlDataSource ID="UserDataSource" ConnectionString="<%$ ConnectionStrings:PortalConnectionString %>" runat="server"
          SelectCommand="Select * from Users" SelectCommandType="Text">         
    </asp:SqlDataSource>
 <asp:SqlDataSource ID="UserRoleDataSource" ConnectionString="<%$ ConnectionStrings:PortalConnectionString %>" runat="server" 
    SelectCommand="UserRole_SelectAllByRoleID" SelectCommandType="StoredProcedure"
    InsertCommand="UserRole_Insert" InsertCommandType="StoredProcedure" 
    UpdateCommand="UserRole_Update" UpdateCommandType="StoredProcedure" 
    DeleteCommand="UserRole_Delete" DeleteCommandType="StoredProcedure" >
     <SelectParameters>
         <asp:SessionParameter Name="RoleID" Type="Int32" SessionField="id" />         
     </SelectParameters>
      <InsertParameters>
         <asp:Parameter Name="UserID" Type="Int32"/>
         <asp:Parameter Name="StartDate" Type="DateTime" /> 
         <asp:Parameter Name="EndDate" Type="DateTime" />
         <asp:Parameter Name="Enable" Type="Boolean" />          
         <asp:SessionParameter Name="RoleID" Type="Int32" SessionField="id" />
        </InsertParameters>
    <DeleteParameters>
      <asp:Parameter Name="UserRoleID" Type="Int32" />
    </DeleteParameters>
        <UpdateParameters>        
         <asp:Parameter Name="StartDate" Type="DateTime" /> 
         <asp:Parameter Name="EndDate" Type="DateTime" />
         <asp:Parameter Name="Enable" Type="Boolean" />  
         <asp:Parameter Name="UserRoleID" Type="Int32" />         
        </UpdateParameters>
    </asp:SqlDataSource>





</div>
 </div>

