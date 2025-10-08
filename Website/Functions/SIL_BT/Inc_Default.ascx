<%@ Control Language="VB" AutoEventWireup="false" CodeFile="Inc_Default.ascx.vb" Inherits="SV.Portal.UI.Functions.SIL_CF.Inc_Default" %>


<%@ Register Assembly="DevExpress.XtraCharts.v16.1.Web, Version=16.1.2.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.XtraCharts.Web" TagPrefix="dx" %>
<%@ Register assembly="DevExpress.Web.v16.1, Version=16.1.2.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" namespace="DevExpress.Web" tagprefix="dx" %>
<%@ Register assembly="DevExpress.XtraCharts.v16.1, Version=16.1.2.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" namespace="DevExpress.XtraCharts" tagprefix="cc1" %>
  
 <div>
             <dx:ASPxGridView runat="server" AutoGenerateColumns="False" DataSourceID="SQLDataSource" Width="100%" ID="grid" 
        KeyFieldName="ID" ClientInstanceName="grid" PreviewFieldName="Remark" Theme="DevEx">
             <SettingsText Title="Danh mục hệ thống" ConfirmDelete="Bạn có muốn xóa bản ghi này không?" />
            <SettingsBehavior ConfirmDelete="True" />
            <SettingsPager PageSize="15"></SettingsPager>
            <Settings ShowFilterRow="true" AutoFilterCondition="Contains" />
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
                <dx:GridViewDataComboBoxColumn FieldName="DR_ACCOUNT" VisibleIndex="6" Caption="TK Nợ" Settings-AllowAutoFilter="True">
                     <PropertiesComboBox DataSourceID="COADataSource" IncrementalFilteringDelay="300" 
                        IncrementalFilteringMode="Contains" TextField="DESCR" TextFormatString="{0}" 
                        ValueField="NAME" NullDisplayText="">
                        <Columns>
                            <dx:ListBoxColumn FieldName="NAME" Visible="true" />  
                            <dx:ListBoxColumn FieldName="DESCR" Visible="true" />                         
                        </Columns>                    
                        </PropertiesComboBox>
                     <EditFormSettings Visible="True" Caption="Tài khoản Nợ" />
                </dx:GridViewDataComboBoxColumn>
                <dx:GridViewDataTextColumn FieldName="DR_VALUE" VisibleIndex="7" Caption="Giá trị" />
                <dx:GridViewDataComboBoxColumn FieldName="CR_ACCOUNT" VisibleIndex="8" Caption="TK Có">
                     <PropertiesComboBox DataSourceID="COADataSource" IncrementalFilteringDelay="300" 
                        IncrementalFilteringMode="Contains" TextField="DESCR" TextFormatString="{0}" 
                        ValueField="NAME" NullDisplayText="">
                        <Columns>
                            <dx:ListBoxColumn FieldName="NAME" Visible="true" />  
                            <dx:ListBoxColumn FieldName="DESCR" Visible="true" />                         
                        </Columns>                    
                        </PropertiesComboBox>
                     <EditFormSettings Visible="True" Caption="Tài khoản Có" />
                </dx:GridViewDataComboBoxColumn>
                <dx:GridViewDataTextColumn FieldName="CR_VALUE" VisibleIndex="9" Caption="Giá trị" />
                <dx:GridViewDataTextColumn FieldName="DESCRIPTION" VisibleIndex="14" Caption="Diễn giải" Settings-AllowAutoFilter="True" />
                <dx:GridViewDataComboBoxColumn FieldName="CIF" VisibleIndex="15" Caption="Khách hàng" Settings-AllowAutoFilter="True">
                     <PropertiesComboBox DataSourceID="CIFDataSource" IncrementalFilteringDelay="300" 
                        IncrementalFilteringMode="Contains" TextField="CFSNME" TextFormatString="{0}" 
                        ValueField="CFCIFN" NullDisplayText="Chọn khách hàng">
                        <Columns>
                            <dx:ListBoxColumn FieldName="CFCIFN" Visible="true" />  
                            <dx:ListBoxColumn FieldName="CFSNME" Visible="true" />                         
                        </Columns>                    
                        </PropertiesComboBox>
                     <EditFormSettings Visible="True" Caption="CIF" />
                </dx:GridViewDataComboBoxColumn>
                <dx:GridViewDataComboBoxColumn FieldName="CUST_ACC" VisibleIndex="16" Caption="TK Khách hàng" Settings-AllowAutoFilter="True">
                     <PropertiesComboBox DataSourceID="ACCDataSource" IncrementalFilteringDelay="300" 
                        IncrementalFilteringMode="Contains" TextField="ACCOUNT_TITLE" TextFormatString="{0}" 
                        ValueField="TK" NullDisplayText="Chọn tài khoản">
                        <Columns>
                            <dx:ListBoxColumn FieldName="TK" Visible="true" />  
                            <dx:ListBoxColumn FieldName="ACCOUNT_TITLE" Visible="true" />                         
                        </Columns>                    
                        </PropertiesComboBox>
                     <EditFormSettings Visible="True" Caption="Chọn tài khoản" />
                </dx:GridViewDataComboBoxColumn>                                                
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
        </dx:ASPxGridView>
   <asp:SqlDataSource ID="SQLDataSource" ConnectionString="<%$ ConnectionStrings:PortalConnectionString %>" runat="server" 
    SelectCommand="select * from B_SIL_BT" SelectCommandType="Text"
    InsertCommand="B_SIL_BT_Insert" InsertCommandType="StoredProcedure" 
    UpdateCommand="B_SIL_BT_Update" UpdateCommandType="StoredProcedure" 
    DeleteCommand="Delete B_SIL_BT where id=@ID" DeleteCommandType="Text" >
    <InsertParameters>   
        <asp:Parameter Name="SOURCE" Type="String" />
        <asp:Parameter Name="SOURCE_CODE" Type="String" />                
        <asp:Parameter Name="CREATED_DATE" Type="Datetime" DefaultValue="1/1/2000" />
        <asp:Parameter Name="UPDATED_DATE" Type="Datetime" DefaultValue="1/1/2000" />
        <asp:Parameter Name="DR_VALUE" Type="decimal" />
        <asp:Parameter Name="CR_VALUE" Type="decimal" />
        <asp:Parameter Name="IS_DRAFT" Type="Boolean"  />
        <asp:Parameter Name="IS_CLOSE" Type="Boolean" />        
        <asp:Parameter Name="DR_ACCOUNT" Type="String" />
        <asp:Parameter Name="CR_ACCOUNT" Type="String" />
        <asp:Parameter Name="CREATED" Type="String" />
        <asp:Parameter Name="UPDATED" Type="String" />
        <asp:Parameter Name="DESCRIPTION" Type="String" />
        <asp:Parameter Name="CIF" Type="String" />
        <asp:Parameter Name="CUST_ACC" Type="String" />
    </InsertParameters>
    <DeleteParameters>
      <asp:Parameter Name="ID" />
    </DeleteParameters>
    <UpdateParameters>
         <asp:Parameter Name="ID"/>      
        <asp:Parameter Name="CREATED_DATE" Type="Datetime" DefaultValue="1/1/2000" />
        <asp:Parameter Name="UPDATED_DATE" Type="Datetime" DefaultValue="1/1/2000" />
        <asp:Parameter Name="DR_VALUE" Type="decimal" />
        <asp:Parameter Name="CR_VALUE" Type="decimal" />
        <asp:Parameter Name="IS_DRAFT" Type="Boolean"  />
        <asp:Parameter Name="IS_CLOSE" Type="Boolean"  />       
        <asp:Parameter Name="DR_ACCOUNT" Type="String" />
        <asp:Parameter Name="CR_ACCOUNT" Type="String" />
        <asp:Parameter Name="CREATED" Type="String" />
        <asp:Parameter Name="UPDATED" Type="String" />
        <asp:Parameter Name="DESCRIPTION" Type="String" />
        <asp:Parameter Name="CIF" Type="String" />
        <asp:Parameter Name="CUST_ACC" Type="String" />
    </UpdateParameters>
</asp:SqlDataSource>
   <asp:SqlDataSource ID="ACCDataSource" ConnectionString="<%$ ConnectionStrings:PortalConnectionString %>" runat="server" 
    SelectCommand="select a.TK, a.ACCOUNT_TITLE from B_SIL_TL a" SelectCommandType="Text">
   </asp:SqlDataSource>  
   <asp:SqlDataSource ID="COADataSource" ConnectionString="<%$ ConnectionStrings:PortalConnectionString %>" runat="server" 
    SelectCommand="SELECT * from B_LIB_CODE where cate='COA'" SelectCommandType="Text">
</asp:SqlDataSource> 
   <asp:SqlDataSource ID="CIFDataSource" ConnectionString="<%$ ConnectionStrings:PortalConnectionString %>" runat="server" 
    SelectCommand="select a.CFCIFN,a.CFSNME from B_SIL_CF a" SelectCommandType="Text">
   </asp:SqlDataSource>       
        </div>