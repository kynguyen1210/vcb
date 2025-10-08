<%@ Control Language="VB" AutoEventWireup="false"
    Inherits="SV.Portal.UI.Admin.ManageUsers.inc_UserList,SV.Portal.UI.Admin" %>
<%@ Register assembly="DevExpress.Web.v16.1, Version=16.1.2.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" namespace="DevExpress.Web" tagprefix="dx" %>
<%@ Register Src="~/Controls/Admin/CtlNotification.ascx" TagPrefix="SV" TagName="CtlNotification" %>
<SV:CtlNotification runat="server" ID="CtlNotification" />

<div class="pane_input">
        <div style="margin:0px auto;">
               <dx:ASPxGridView runat="server" AutoGenerateColumns="False" Font-Names="Arial" Font-Size="12px"
             DataSourceID="UserDataSource" Width="100%" ID="grid"    KeyFieldName="UserID" ClientInstanceName="grid" PreviewFieldName="Remark" Theme="DevEx">
            <SettingsText Title="" ConfirmDelete="Bạn có muốn xóa bản ghi này không?" />
            <SettingsPager PageSize="13">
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
                <dx:GridViewCommandColumn ShowNewButtonInHeader="false" ShowEditButton="true" VisibleIndex="0" ShowDeleteButton="true"/>
                <dx:GridViewDataTextColumn FieldName="UserID" VisibleIndex="1" ReadOnly="True" Visible="false">
                <EditFormSettings Visible="False" />
                </dx:GridViewDataTextColumn>               
                 <dx:GridViewDataTextColumn Caption="Tên người dùng" FieldName="UserName" VisibleIndex="1" Width="200px">
                     <EditFormSettings Visible="False" />
                 </dx:GridViewDataTextColumn>
<%--                <dx:GridViewDataTextColumn Caption="Họ tên" FieldName="FullName" VisibleIndex="2" Width="200px" Visible="false">
                    <EditFormSettings Visible="True" />
                </dx:GridViewDataTextColumn>--%>
                 <dx:GridViewDataTextColumn Caption="Họ tên" VisibleIndex="2" Width="200px" FieldName="FullName">
                     <DataItemTemplate>                        
                         <a href="<%#EditURL(TabId, "action=edituser&userid=" & Eval("UserId")) %>"><%#Eval("Fullname") %></a>
                     </DataItemTemplate>
                     <EditFormSettings Visible="False" />
                 </dx:GridViewDataTextColumn>
                 <dx:GridViewDataDateColumn Caption="Ngày sinh" FieldName="DOB" VisibleIndex="3">                      
                 </dx:GridViewDataDateColumn>  
                 
                 <dx:GridViewDataTextColumn Caption="Địa chỉ"   FieldName  ="Address" VisibleIndex="5" Width="200px"></dx:GridViewDataTextColumn>  
                 <dx:GridViewDataDateColumn Caption="Ngày gia nhập" FieldName="JoinedDate" VisibleIndex="6">
                     <EditFormSettings Visible="False" />
                     <PropertiesDateEdit DisplayFormatString="dd/MM/yyyy"></PropertiesDateEdit>
                 </dx:GridViewDataDateColumn>
                   
                 <dx:GridViewDataDateColumn Caption="Ngày xác thực" FieldName="IsVerifiedDate" VisibleIndex="8">
                     <EditFormSettings Visible="False" />
                      <PropertiesDateEdit DisplayFormatString="dd/MM/yyyy"></PropertiesDateEdit>
                 </dx:GridViewDataDateColumn>  
                
                 <dx:GridViewDataDateColumn Caption="Ngày khóa" FieldName="SuspendedDate" VisibleIndex="10">
                      <EditFormSettings Visible="False" />
                      <PropertiesDateEdit DisplayFormatString="dd/MM/yyyy"></PropertiesDateEdit>
                 </dx:GridViewDataDateColumn>   
                 <dx:GridViewDataCheckColumn Caption="Giới tính" FieldName="Sex" VisibleIndex="11"></dx:GridViewDataCheckColumn>  
                <dx:GridViewDataCheckColumn Caption="Đã xác thực" FieldName="IsVerified" VisibleIndex="12"></dx:GridViewDataCheckColumn>     
                 <dx:GridViewDataCheckColumn Caption="Đã khóa" FieldName="Suspended" VisibleIndex="13"></dx:GridViewDataCheckColumn>                 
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
                                <dx:GridViewDataTextColumn FieldName="UserRoleID" VisibleIndex="1" ReadOnly="True" Visible="false">
                                <EditFormSettings Visible="False" />
                                </dx:GridViewDataTextColumn>
                                <dx:GridViewDataComboBoxColumn FieldName="RoleID" Caption="Nhóm" VisibleIndex="1">
                                         <PropertiesComboBox DataSourceID="RoleDataSource" IncrementalFilteringDelay="300" 
                                        IncrementalFilteringMode="Contains" TextField="RoleName" TextFormatString="{0}" 
                                        ValueField="RoleID" NullDisplayText="">
                                        <Columns>
                                            <dx:ListBoxColumn Caption="Tên nhóm" FieldName="RoleName" Width="200px" />                                                                                                               
                                        </Columns>                       
                                        </PropertiesComboBox>
                                     <EditFormSettings Visible="True" Caption="Tên nhóm" />
                               </dx:GridViewDataComboBoxColumn>
                              <dx:GridViewDataDateColumn FieldName="StartDate" Caption="Từ ngày" VisibleIndex="3"></dx:GridViewDataDateColumn>  
                              <dx:GridViewDataDateColumn FieldName="EndDate" Caption="Tới ngày" VisibleIndex="4"></dx:GridViewDataDateColumn>            
                              <dx:GridViewDataCheckColumn FieldName="Enable" Caption="Hiển thị" VisibleIndex="5"></dx:GridViewDataCheckColumn>
   
                </Columns>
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
                        </Templates>
                        </dx:ASPxGridView>
                </DetailRow>  
                            
            </Templates>
        </dx:ASPxGridView>
        <div>
               
        </div>

<asp:SqlDataSource ID="UserDataSource" ConnectionString="<%$ ConnectionStrings:PortalConnectionString %>" runat="server" 
    SelectCommand="Users_SelectAll" SelectCommandType="StoredProcedure" 
    UpdateCommand="Users_UpdateFromList" UpdateCommandType="StoredProcedure" 
    DeleteCommand="Users_Delete" DeleteCommandType="StoredProcedure" >
    <DeleteParameters>
      <asp:Parameter Name="UserID" Type="Int32" />
    </DeleteParameters>
    <UpdateParameters>       
     <asp:Parameter Name="FullName" dbType="String" />
     <asp:Parameter Name="Address" dbType="String" /> 
     <asp:Parameter Name="IsVerified" dbType="Boolean" />   
     <asp:Parameter Name="Suspended" dbType="Boolean" />   
     <asp:Parameter Name="DOB" dbType="DateTime" />
     <asp:Parameter Name="Sex" dbType="Boolean" />          
     <asp:Parameter Name="UserID" dbType="Int32" />
    </UpdateParameters>
    </asp:SqlDataSource>
    
 <asp:SqlDataSource ID="RoleDataSource" ConnectionString="<%$ ConnectionStrings:PortalConnectionString %>" runat="server"
          SelectCommand="Select * from Roles" SelectCommandType="Text">         
    </asp:SqlDataSource>
 <asp:SqlDataSource ID="UserRoleDataSource" ConnectionString="<%$ ConnectionStrings:PortalConnectionString %>" runat="server" 
    SelectCommand="[UserRole_SelectByUserId]" SelectCommandType="StoredProcedure"
    InsertCommand="UserRole_Insert" InsertCommandType="StoredProcedure" 
    UpdateCommand="UserRole_Update" UpdateCommandType="StoredProcedure" 
    DeleteCommand="UserRole_Delete" DeleteCommandType="StoredProcedure" >
     <SelectParameters>
         <asp:SessionParameter Name="UserID" Type="Int32" SessionField="id" />         
     </SelectParameters>
      <InsertParameters>
         <asp:Parameter Name="RoleID" Type="Int32"/>
         <asp:Parameter Name="StartDate" Type="DateTime" /> 
         <asp:Parameter Name="EndDate" Type="DateTime" />
         <asp:Parameter Name="Enable" Type="Boolean" />          
         <asp:SessionParameter Name="UserID" Type="Int32" SessionField="id" />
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

       <dx:ASPxPopupControl ID="popupDetail" runat="server" ClientInstanceName="popupDetail" 
       CloseAction="CloseButton" Modal="True" Text="Chi tiết" Width="900px" Height="600px"
       PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" HeaderText="Chi tiết người dùng">
              <ContentStyle ForeColor="White" />
                <ModalBackgroundStyle BackColor="Transparent" />
			<ContentCollection>
				<dx:PopupControlContentControl runat="server">                    
				</dx:PopupControlContentControl>
			</ContentCollection>
	</dx:ASPxPopupControl>

<asp:HiddenField runat="server" ID="hdHeight" Value="450" />
<script type="text/javascript">        

        function ShowInfoDetail(contentUrl) {
            popupDetail.SetContentUrl(contentUrl);
            popupDetail.Show();
        }
        function Refresh() {
            grid.PerformCallback();
            popupDetail.Hide();
        }
         $j(document).ready(function () {
             var height = Math.max(0, document.documentElement.clientHeight - 200);            
             $j('#<%=hdHeight.ClientID%>').val(height);
             grid.SetHeight(height);
             if (height != grid.GetHeight())
                 grid.AdjustControl();       
            })  

    </script>