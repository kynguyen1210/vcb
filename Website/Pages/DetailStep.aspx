<%@ Page Language="VB" AutoEventWireup="false" Inherits="SV.Portal.UI.Modules.WF.DetailStep,SV.Portal.UI.Modules" %>

<%@ Register Assembly="DevExpress.Web.v16.1, Version=16.1.2.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.Web" TagPrefix="dx" %>

<%@ Register assembly="DevExpress.XtraReports.v16.1.Web, Version=16.1.2.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" namespace="DevExpress.XtraReports.Web" tagprefix="dx" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
     <script type="text/javascript">
        function ReturnToParentPage() {
            var parentWindow = window.parent;           
            parentWindow.Refresh();
        }
    </script>
</head>
<body>
    <form id="form1" runat="server">
<div style="height:90%;" >
                        <dx:ASPxGridView runat="server" AutoGenerateColumns="False" 
    DataSourceID="SQLDataSource" Width="100%" ID="grid2" EnableRowsCache="false" OnCustomCallback="grid_CustomCallback"
        KeyFieldName="ID" ClientInstanceName="grid2" Font-Names="Arial" Font-Size="12px"               PreviewFieldName="Remark" Theme="DevEx">
            <Settings ShowTitlePanel="true" />
            <SettingsText Title="Các bước trong quy trình" ConfirmDelete="Bạn có muốn xóa bản ghi này không?" />         
            <SettingsBehavior ConfirmDelete="True" />
            
            <Columns>
                
                <dx:GridViewDataTextColumn FieldName="ID" VisibleIndex="1" ReadOnly="True">
                <EditFormSettings Visible="False" />
                </dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn FieldName="CurrentWorkflowStepName" VisibleIndex="2" Caption="Bước" Width="150px" />               
                <dx:GridViewDataTextColumn Caption="Quy trình" FieldName="WorkflowName" VisibleIndex="3" Width="150px"/> 
                <dx:GridViewDataTextColumn Caption="Dự án" FieldName="ProjectName" VisibleIndex="4" Width="100px" />
                <dx:GridViewDataTextColumn Caption="Trong vòng(ngày)" FieldName="Duration" VisibleIndex="5" Width="80px" />
                <dx:GridViewDataTextColumn Caption="Nhóm thực hiện" FieldName="Recipients" VisibleIndex="6" />
                <dx:GridViewDataCheckColumn Caption="Không tính ngày nghỉ" FieldName="IsOnlyWorkingDay" VisibleIndex="7" />
                <dx:GridViewDataTextColumn Caption="Bước sau" FieldName="NextWorkflowStepName" VisibleIndex="8" Width="150px" />
                <dx:GridViewDataTextColumn Caption="Bước trước" FieldName="RejectWorkflowStepName" VisibleIndex="9" Width="150px" />
                <dx:GridViewDataTextColumn Caption="Chi tiết" UnboundType="String" VisibleIndex="10">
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
 
</div>
<div style="height:30px; padding-top:10px; text-align:right; padding-right:10px;">
                            <dx:ASPxButton ID="ASPxButton1" runat="server" Text="Refresh" OnClick="ASPxButton1_Click">                              
                                </dx:ASPxButton>
                            <dx:ASPxButton ID="btnSelect" runat="server" Text="Trở lại">
                                <ClientSideEvents Click="ReturnToParentPage" />
                                </dx:ASPxButton>
 </div>
        <asp:SqlDataSource ID="SQLDataSource" ConnectionString="<%$ ConnectionStrings:PortalConnectionString %>" runat="server" 
            SelectCommand="[WF_WorkflowDetails_SelectAll]" SelectCommandType="StoredProcedure">
    <SelectParameters>
        <asp:Parameter Name="wfid" Type="Int32" />
    </SelectParameters>
    </asp:SqlDataSource>
         <dx:ASPxPopupControl ID="popupDetail2" runat="server" ClientInstanceName="popupDetail2" 
       CloseAction="CloseButton" Width="800px" Height="500px"
       PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" HeaderText="Cấu hình chi tiết">
			<ContentCollection>
				<dx:PopupControlContentControl runat="server">
                    
				</dx:PopupControlContentControl>
			</ContentCollection>
		</dx:ASPxPopupControl>
   <script type="text/javascript">
        
        function ShowInfoDetail(contentUrl) {
            popupDetail2.SetContentUrl(contentUrl);
            popupDetail2.Show();
        }
        function Refresh() {
            grid2.PerformCallback();          
            popupDetail2.Hide();
        }
    </script>
    </form>
</body>
</html>
