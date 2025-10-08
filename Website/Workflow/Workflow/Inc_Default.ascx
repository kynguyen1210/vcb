<%@ Control Language="VB" AutoEventWireup="false" CodeFile="Inc_Default.ascx.vb" Inherits="SV.Portal.UI.TCDB.DanhMuc.chuong.Inc_Default" %>
<%@ Register Assembly="DevExpress.Web.v16.1, Version=16.1.2.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.Web" TagPrefix="dx" %>

<div class="pane_input">
        <div style="margin:0px auto;">
        <dx:ASPxGridView runat="server" AutoGenerateColumns="False" 
    DataSourceID="SQLDataSource" Width="100%" ID="grid" OnCustomCallback="grid_CustomCallback" EnableRowsCache="false"
        KeyFieldName="ID" ClientInstanceName="grid" OnRowUpdated="grid_RowUpdated" Font-Names="Arial" Font-Size="12px"               PreviewFieldName="Remark" Theme="DevEx">
            <Settings ShowTitlePanel="true" />
            <SettingsText Title="Danh sách quy trình" ConfirmDelete="Bạn có muốn xóa bản ghi này không?" />         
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
                <dx:GridViewDataTextColumn FieldName="ID" VisibleIndex="1" ReadOnly="True">
                <EditFormSettings Visible="False" />
                </dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn FieldName="Name" VisibleIndex="2" Caption="Tên quy trình" />
                <dx:GridViewDataTextColumn Caption="Mô tả" FieldName="Description" VisibleIndex="3"/>               
                <dx:GridViewDataComboBoxColumn FieldName="ProjectID" Caption="Thuộc chi nhánh"
                        VisibleIndex="3">
                         <PropertiesComboBox DataSourceID="ORGSource" IncrementalFilteringDelay="300" 
                        IncrementalFilteringMode="Contains" TextField="Name" TextFormatString="{0}" 
                        ValueField="ID" NullDisplayText="Chọn trạng thái">
                        <Columns>
                            <dx:ListBoxColumn FieldName="ID" Visible="False" />
                            <dx:ListBoxColumn Caption="Chi nhánh" FieldName="Name" Width="200px" />                          
                        </Columns>                       
                        </PropertiesComboBox>
                     <EditFormSettings Visible="True" Caption="Chi nhánh" />
               </dx:GridViewDataComboBoxColumn>  
               <dx:GridViewDataComboBoxColumn FieldName="ObjectTypeId" Caption="Đối tượng"
                        VisibleIndex="3">
                         <PropertiesComboBox DataSourceID="OBJSource" IncrementalFilteringDelay="300" 
                        IncrementalFilteringMode="Contains" TextField="Name" TextFormatString="{0}" 
                        ValueField="ID" NullDisplayText="Chọn đối tượng">
                        <Columns>
                            <dx:ListBoxColumn FieldName="ID" Visible="False" />
                            <dx:ListBoxColumn Caption="Đối tượng" FieldName="Name" Width="200px" />                          
                        </Columns>                       
                        </PropertiesComboBox>
                     <EditFormSettings Visible="True" Caption="Đối tượng" />
               </dx:GridViewDataComboBoxColumn>    
                  <dx:GridViewDataTextColumn Caption="Steps" UnboundType="String" VisibleIndex="6">
                      <EditFormSettings Visible="False" />
						<DataItemTemplate>
							<dx:ASPxHyperLink ID="hyperLink" runat="server" OnInit="hyperLink_Init" Text="Bước">
                                
							</dx:ASPxHyperLink>
                            
						</DataItemTemplate>
					</dx:GridViewDataTextColumn>  
                <dx:GridViewDataTextColumn Caption="Chi tiết" UnboundType="String" VisibleIndex="6">
                      <EditFormSettings Visible="False" />
						<DataItemTemplate>
							<dx:ASPxHyperLink ID="hyperDetailLink" runat="server" OnInit="hyperDetailLink_Init" Text="Chi tiết">                                
							</dx:ASPxHyperLink>
                            
						</DataItemTemplate>
					</dx:GridViewDataTextColumn>                                    
            </Columns>
            <Templates>
                <EditForm>                 
                    <div style="margin-top: 5px;">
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
<asp:SqlDataSource ID="SQLDataSource" ConnectionString="<%$ ConnectionStrings:PortalConnectionString %>" runat="server" 
    SelectCommand="WF_Workflow_SelectAll" SelectCommandType="StoredProcedure"
    InsertCommand="[WF_Workflow_Insert]" InsertCommandType="StoredProcedure" UpdateCommand="[WF_Workflow_Update]" 
    UpdateCommandType="StoredProcedure" DeleteCommand="[WF_Workflow_Delete]" DeleteCommandType="StoredProcedure" >
    <InsertParameters>
     <asp:Parameter Name="Name" Type="String" />
     <asp:Parameter Name="Description" Type="String" /> 
     <asp:Parameter Name="Projectid" Type="String" />   
     <asp:Parameter Name="Projectname" Type="String" />   
     <asp:Parameter Name="Createdby" Type="Int32" />
     <asp:Parameter Name="ObjectTypeId" Type="Int32" />
     <asp:Parameter Name="ObjectTypeName" Type="String" />   
    </InsertParameters>
    <DeleteParameters>
      <asp:Parameter Name="id" Type="Int32" />
    </DeleteParameters>
    <UpdateParameters>
    <asp:Parameter Name="Name" Type="String" />
     <asp:Parameter Name="Description" Type="String" /> 
     <asp:Parameter Name="Projectid" Type="String" />   
     <asp:Parameter Name="Projectname" Type="String" />        
     <asp:Parameter Name="ObjectTypeId" Type="Int32" />
     <asp:Parameter Name="ObjectTypeName" Type="String" />
     <asp:Parameter Name="Id" Type="Int32" />
    <asp:Parameter Name="Updatedby" Type="Int32" />
    </UpdateParameters>
</asp:SqlDataSource>
     <asp:SqlDataSource ID="ORGSource" ConnectionString="<%$ ConnectionStrings:PortalConnectionString %>" runat="server"
          SelectCommand="Select ID,Name from organizations" SelectCommandType="Text">         
    </asp:SqlDataSource>
     <asp:SqlDataSource ID="OBJSource" ConnectionString="<%$ ConnectionStrings:PortalConnectionString %>" runat="server"
          SelectCommand="Select ID,Name from WF_Objects" SelectCommandType="Text">         
    </asp:SqlDataSource>
   <dx:ASPxPopupControl ID="popupControl" runat="server" ClientInstanceName="popupControl" 
       CloseAction="CloseButton" Height="500px" Modal="True" Width="850px" 
       PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" HeaderText="Chỉnh sửa thông tin">
			<ContentCollection>
				<dx:PopupControlContentControl runat="server">
                    
				</dx:PopupControlContentControl>
			</ContentCollection>
		</dx:ASPxPopupControl>
    <dx:ASPxPopupControl ID="popupDetail" runat="server" ClientInstanceName="popupDetail" 
       CloseAction="CloseButton"
       PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" HeaderText="Cấu hình chi tiết">
			<ContentCollection>
				<dx:PopupControlContentControl runat="server">
                    
				</dx:PopupControlContentControl>
			</ContentCollection>
		</dx:ASPxPopupControl>
</div>
 </div>


<script type="text/javascript">
        function OnContextMenuItemClick(sender, e) {
            if(e.item.name == "CustomExportToXLS") {
                e.processOnServer = true;
                e.usePostBack = true;
            }
        }
        function ShowInfo(contentUrl) {
            popupControl.SetContentUrl(contentUrl);
            popupControl.Show();
        }
        function ShowInfoDetail(contentUrl) {
            popupDetail.SetContentUrl(contentUrl);
            popupDetail.Show();
        }
        function Refresh() {
            grid.PerformCallback();            
            popupControl.Hide();
            popupDetail.Hide();
            window.opener.location.reload();
        }
    </script>