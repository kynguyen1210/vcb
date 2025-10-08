<%@ Control Language="VB" AutoEventWireup="false" CodeFile="Inc_Category.ascx.vb" Inherits="SV.Portal.UI.Functions.SETTING.Inc_Category" %>
<%@ Register Assembly="DevExpress.XtraCharts.v16.1.Web, Version=16.1.2.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.XtraCharts.Web" TagPrefix="dx" %>
<%@ Register assembly="DevExpress.Web.v16.1, Version=16.1.2.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" namespace="DevExpress.Web" tagprefix="dx" %>
<%@ Register assembly="DevExpress.XtraCharts.v16.1, Version=16.1.2.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" namespace="DevExpress.XtraCharts" tagprefix="cc1" %>


     <dx:ASPxGridView runat="server" AutoGenerateColumns="False" 
    DataSourceID="SQLDataSource" Width="100%" ID="grid" 
        KeyFieldName="CODE" ClientInstanceName="grid" 
             PreviewFieldName="Remark"
    Theme="DevEx">
         <Settings AutoFilterCondition="Contains" ShowTitlePanel="True" ShowFilterRow="true" />
             <SettingsText Title="Danh mục hệ thống" ConfirmDelete="Bạn có muốn xóa bản ghi này không?" />
            <SettingsBehavior ConfirmDelete="True"  FilterRowMode="Auto" />
            <SettingsPager PageSize="20"></SettingsPager>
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
                <dx:GridViewDataTextColumn FieldName="CODE" VisibleIndex="1" ReadOnly="True">
                <EditFormSettings Visible="False" />
                </dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn Caption="Mã" FieldName="NAME" VisibleIndex="2"  />
                <dx:GridViewDataTextColumn Caption="Tên danh mục" FieldName="DESCR" VisibleIndex="3"/>
                <dx:GridViewDataTextColumn Caption="STT" FieldName="STT" VisibleIndex="4"/>
                  <dx:GridViewDataComboBoxColumn FieldName="PARENT" Caption="Danh mục cha"
                        VisibleIndex="5">
                         <PropertiesComboBox DataSourceID="ParentDataSource" IncrementalFilteringDelay="300" 
                        IncrementalFilteringMode="Contains" TextField="DESCR" TextFormatString="{0}" 
                        ValueField="CODE" NullDisplayText="Chọn mục cha">
                        <Columns>
                            <dx:ListBoxColumn FieldName="NAME" Visible="true" />  
                            <dx:ListBoxColumn FieldName="DESCR" Visible="true" />                         
                        </Columns>                    
                        </PropertiesComboBox>
                     <EditFormSettings Visible="True" Caption="Danh mục cha" />
               </dx:GridViewDataComboBoxColumn>
                <dx:GridViewDataComboBoxColumn FieldName="STATUS" Caption="Trạng thái"
                        VisibleIndex="6">
                         <PropertiesComboBox DataSourceID="StatusDataSource" IncrementalFilteringDelay="300" 
                        IncrementalFilteringMode="Contains" TextField="NAME" TextFormatString="{0}" 
                        ValueField="NAME" NullDisplayText="Chọn">
                        <Columns>
                            <dx:ListBoxColumn FieldName="NAME" Visible="true" />                          
                        </Columns>                    
                        </PropertiesComboBox>
                     <EditFormSettings Visible="True" Caption="Trạng thái" />
               </dx:GridViewDataComboBoxColumn>
                      
                                                
            </Columns>
            <Templates>
                <EditForm>                 
                    <div style="margin-top: 5px;">
                     <dx:ASPxGridViewTemplateReplacement ID="Editors" ReplacementType="EditFormEditors" runat="server">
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
    <asp:SqlDataSource ID="SQLDataSource" ConnectionString="<%$ ConnectionStrings:PortalConnectionString %>" runat="server" 
    SelectCommand="SELECT * FROM B_LIB_CODE WHERE CATE=@code" SelectCommandType="Text"
    InsertCommand="B_LIB_CODE_Insert" InsertCommandType="StoredProcedure" 
    UpdateCommand="B_LIB_CODE_Update" UpdateCommandType="StoredProcedure" 
    DeleteCommand="B_LIB_CODE_Delete" DeleteCommandType="StoredProcedure">
    <SelectParameters>
        <asp:Parameter Name="code" Type="String" />
    </SelectParameters>
    <InsertParameters>     
     <asp:Parameter Name="NAME" Type="String" />
     <asp:Parameter Name="DESCR" Type="String" />
     <asp:Parameter Name="CATE" Type="String" />
     <asp:Parameter Name="STT" Type="Int16" />
     <asp:Parameter Name="STATUS" Type="String" />
     <asp:Parameter Name="PARENT" Type="String" />
    </InsertParameters>
    <DeleteParameters>
      <asp:Parameter Name="CODE" Type="Int32" />
    </DeleteParameters>
    <UpdateParameters>
     <asp:Parameter Name="CODE" Type="Int32" />
     <asp:Parameter Name="CATE" Type="String" />
     <asp:Parameter Name="NAME" Type="String" />
     <asp:Parameter Name="DESCR" Type="String" />
     <asp:Parameter Name="STT" Type="Int16" />
     <asp:Parameter Name="STATUS" Type="String" />
     <asp:Parameter Name="PARENT" Type="String" />
    </UpdateParameters>
</asp:SqlDataSource>
   <asp:SqlDataSource ID="StatusDataSource" ConnectionString="<%$ ConnectionStrings:PortalConnectionString %>" runat="server" 
    SelectCommand="SELECT 'OPEN' NAME union all select 'DISABLE' name" SelectCommandType="Text"></asp:SqlDataSource>  
<asp:SqlDataSource ID="ParentDataSource" ConnectionString="<%$ ConnectionStrings:PortalConnectionString %>" runat="server" 
    SelectCommand="SELECT * from B_LIB_CODE where cate=@code or (@code='QUAN' and cate='CITY') or (@code='CITY' and cate='QT') or (@code='SUBSP' and cate='TKTYPE1') or (@code='SANPHAM' and cate='SUBSP') or (@code='LIMIT' and cate='TKTYPE1')" SelectCommandType="Text">
    <SelectParameters>
         <asp:Parameter Name="code" Type="String" />
    </SelectParameters>
</asp:SqlDataSource>        
   

     
   <dx:ASPxPopupControl ID="popupControl" runat="server" ClientInstanceName="popupControl" 
       CloseAction="CloseButton" Height="800px" Modal="True" Width="1000px" 
       PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" HeaderText="Import data">
			<ContentCollection>
				<dx:PopupControlContentControl runat="server">                    
				</dx:PopupControlContentControl>
			</ContentCollection>      
		</dx:ASPxPopupControl>

<script type="text/javascript">    
    function ShowInfo(contentUrl) {
        popupControl.SetContentUrl(contentUrl);       
        popupControl.Show();
    }
    function Refresh() {
        grid.PerformCallback();
        popupControl.Hide();      
    }
</script>                