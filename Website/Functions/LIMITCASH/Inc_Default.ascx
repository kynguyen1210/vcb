<%@ Control Language="VB" AutoEventWireup="false" CodeFile="Inc_Default.ascx.vb" Inherits="SV.Portal.UI.Functions.SETTING.Inc_Category" %>
<%@ Register Assembly="DevExpress.XtraCharts.v16.1.Web, Version=16.1.2.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.XtraCharts.Web" TagPrefix="dx" %>
<%@ Register assembly="DevExpress.Web.v16.1, Version=16.1.2.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" namespace="DevExpress.Web" tagprefix="dx" %>
<%@ Register assembly="DevExpress.XtraCharts.v16.1, Version=16.1.2.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" namespace="DevExpress.XtraCharts" tagprefix="cc1" %>


     <dx:ASPxGridView runat="server" AutoGenerateColumns="False" DataSourceID="SQLDataSource" Width="100%" ID="grid" KeyFieldName="Id" ClientInstanceName="grid" 
             PreviewFieldName="Remark" Theme="DevEx">
             <SettingsText Title="Hạn mức tài khoản" ConfirmDelete="Bạn có muốn xóa bản ghi này không?" />
            <SettingsBehavior ConfirmDelete="True" />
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
                
                  <dx:GridViewDataComboBoxColumn FieldName="RoleId" Caption="Nhóm"
                        VisibleIndex="5">
                         <PropertiesComboBox DataSourceID="RoleDataSource" IncrementalFilteringDelay="300" 
                        IncrementalFilteringMode="Contains" TextField="RoleName" TextFormatString="{0}" 
                        ValueField="RoleId" NullDisplayText="Chọn ">
                        <Columns>
                            <dx:ListBoxColumn FieldName="RoleName" Visible="true" /> 
                        </Columns>                    
                        </PropertiesComboBox>
                     <EditFormSettings Visible="True" Caption="" />
               </dx:GridViewDataComboBoxColumn>
                  <dx:GridViewDataComboBoxColumn FieldName="Curr" Caption="Ngoại tệ"
                        VisibleIndex="5">
                         <PropertiesComboBox DataSourceID="CURRDataSource" IncrementalFilteringDelay="300" 
                        IncrementalFilteringMode="Contains" TextField="NAME" TextFormatString="{0}" 
                        ValueField="NAME" NullDisplayText="Chọn ngoại tệ">
                        <Columns>
                            <dx:ListBoxColumn FieldName="NAME" Visible="true" /> 
                        </Columns>                    
                        </PropertiesComboBox>
                     <EditFormSettings Visible="True" Caption="Ngoại tệ" />
               </dx:GridViewDataComboBoxColumn>  
                  <dx:GridViewDataComboBoxColumn FieldName="ACCType" Caption="Loại"
                        VisibleIndex="5">
                         <PropertiesComboBox DataSourceID="AccTypeDataSource" IncrementalFilteringDelay="300" 
                        IncrementalFilteringMode="Contains" TextField="NAME" TextFormatString="{0}" 
                        ValueField="NAME" NullDisplayText="Chọn">
                        <Columns>
                            <dx:ListBoxColumn FieldName="NAME" Visible="true" /> 
                        </Columns>                    
                        </PropertiesComboBox>
                     <EditFormSettings Visible="True" Caption="Chọn" />
               </dx:GridViewDataComboBoxColumn>  
                  <dx:GridViewDataColumn Caption="Hạn mức" FieldName="Limit" VisibleIndex="8"></dx:GridViewDataColumn>
                  <dx:GridViewDataCheckColumn Caption="Bỏ qua hạn mức" FieldName="IsNotCheck" VisibleIndex="9"></dx:GridViewDataCheckColumn>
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
    SelectCommand="Select * from B_SIL_LIMITCASH" SelectCommandType="Text"
    InsertCommand="B_SIL_LIMITCASH_Insert" InsertCommandType="StoredProcedure" 
    UpdateCommand="B_SIL_LIMITCASH_Update" UpdateCommandType="StoredProcedure" 
    DeleteCommand="B_SIL_LIMITCASH_Delete" DeleteCommandType="StoredProcedure">
    <InsertParameters>     
     <asp:Parameter Name="RoleId" Type="String" />
     <asp:Parameter Name="Curr" Type="String" />
     <asp:Parameter Name="ACCType" Type="String" />
     <asp:Parameter Name="IsNotCheck" Type="Boolean" />
     <asp:Parameter Name="Limit" Type="Decimal" />    
    </InsertParameters>
    <DeleteParameters>
      <asp:Parameter Name="Id" Type="Int32" />
    </DeleteParameters>
    <UpdateParameters>
     <asp:Parameter Name="Id" Type="String" />
     <asp:Parameter Name="RoleId" Type="String" />
     <asp:Parameter Name="Curr" Type="String" />
     <asp:Parameter Name="ACCType" Type="String" />
     <asp:Parameter Name="IsNotCheck" Type="Boolean" />
     <asp:Parameter Name="Limit" Type="Decimal" /> 
    </UpdateParameters>
</asp:SqlDataSource>
   <asp:SqlDataSource ID="CURRDataSource" ConnectionString="<%$ ConnectionStrings:PortalConnectionString %>" runat="server" 
    SelectCommand="SELECT NAME from b_lib_code where cate='CURR'" SelectCommandType="Text"></asp:SqlDataSource>  
  <asp:SqlDataSource ID="AccTypeDataSource" ConnectionString="<%$ ConnectionStrings:PortalConnectionString %>" runat="server" 
    SelectCommand="SELECT NAME from b_lib_code where cate='TKTYPE1'" SelectCommandType="Text"></asp:SqlDataSource> 
 <asp:SqlDataSource ID="RoleDataSource" ConnectionString="<%$ ConnectionStrings:PortalConnectionString %>" runat="server" 
    SelectCommand="SELECT RoleId,RoleName from Roles " SelectCommandType="Text"></asp:SqlDataSource>  
  
                   