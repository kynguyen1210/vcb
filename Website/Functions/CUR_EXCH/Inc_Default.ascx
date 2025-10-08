<%@ Control Language="VB" AutoEventWireup="false" CodeFile="Inc_Default.ascx.vb" Inherits="SV.Portal.UI.Functions.SETTING.Inc_Category" %>
<%@ Register Assembly="DevExpress.XtraCharts.v16.1.Web, Version=16.1.2.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.XtraCharts.Web" TagPrefix="dx" %>
<%@ Register assembly="DevExpress.Web.v16.1, Version=16.1.2.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" namespace="DevExpress.Web" tagprefix="dx" %>
<%@ Register assembly="DevExpress.XtraCharts.v16.1, Version=16.1.2.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" namespace="DevExpress.XtraCharts" tagprefix="cc1" %>


     <dx:ASPxGridView runat="server" AutoGenerateColumns="False" DataSourceID="SQLDataSource" Width="100%" ID="grid" KeyFieldName="ID" ClientInstanceName="grid" 
             PreviewFieldName="Remark" Theme="DevEx">
             <SettingsText Title="Tỷ giá ngoại tệ" ConfirmDelete="Bạn có muốn xóa bản ghi này không?" />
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
                
                  <dx:GridViewDataComboBoxColumn FieldName="FROMCURR" Caption="Từ (ngoại tệ)"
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
                  <dx:GridViewDataComboBoxColumn FieldName="TOCURR" Caption="Tới (ngoại tệ)"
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
               <dx:GridViewDataDateColumn Caption="Từ ngày" FieldName="FROMDATE"  VisibleIndex="6"></dx:GridViewDataDateColumn>
               <dx:GridViewDataDateColumn Caption="Tới ngày" FieldName="TODATE" VisibleIndex="7"></dx:GridViewDataDateColumn>
               <dx:GridViewDataColumn Caption="Tỷ giá" FieldName="VALUE" VisibleIndex="8"></dx:GridViewDataColumn>
                <dx:GridViewDataComboBoxColumn FieldName="TYPE" Caption="Kiểu"
                        VisibleIndex="9">
                         <PropertiesComboBox DataSourceID="TYPEDataSource" IncrementalFilteringDelay="300" 
                        IncrementalFilteringMode="Contains" TextField="NAME" TextFormatString="{0}" 
                        ValueField="NAME" NullDisplayText="Chọn">
                        <Columns>
                            <dx:ListBoxColumn FieldName="NAME" Visible="true" />                          
                        </Columns>                    
                        </PropertiesComboBox>
                     <EditFormSettings Visible="True" Caption="Kiểu" />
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
    SelectCommand="Select * from B_SIL_SV_CUREXCH" SelectCommandType="Text"
    InsertCommand="B_SIL_SV_CUREXCH_Insert" InsertCommandType="StoredProcedure" 
    UpdateCommand="B_SIL_SV_CUREXCH_Update" UpdateCommandType="StoredProcedure" 
    DeleteCommand="B_SIL_SV_CUREXCH_Delete" DeleteCommandType="StoredProcedure">
    <InsertParameters>     
     <asp:Parameter Name="FROMCURR" Type="String" />
     <asp:Parameter Name="TOCURR" Type="String" />
     <asp:Parameter Name="FROMDATE" Type="DateTime" />
     <asp:Parameter Name="TODATE" Type="DateTime" />
     <asp:Parameter Name="VALUE" Type="Decimal" />
     <asp:Parameter Name="TYPE" Type="String" />
    </InsertParameters>
    <DeleteParameters>
      <asp:Parameter Name="ID" Type="Int32" />
    </DeleteParameters>
    <UpdateParameters>
     <asp:Parameter Name="ID" Type="String" />
     <asp:Parameter Name="FROMCURR" Type="String" />
     <asp:Parameter Name="TOCURR" Type="String" />
     <asp:Parameter Name="FROMDATE" Type="DateTime" />
     <asp:Parameter Name="TODATE" Type="DateTime" />
     <asp:Parameter Name="VALUE" Type="Decimal" />
     <asp:Parameter Name="TYPE" Type="String" />
    </UpdateParameters>
</asp:SqlDataSource>
   <asp:SqlDataSource ID="CURRDataSource" ConnectionString="<%$ ConnectionStrings:PortalConnectionString %>" runat="server" 
    SelectCommand="SELECT NAME from b_lib_code where cate='CURR'" SelectCommandType="Text"></asp:SqlDataSource>  
 <asp:SqlDataSource ID="TYPEDataSource" ConnectionString="<%$ ConnectionStrings:PortalConnectionString %>" runat="server" 
    SelectCommand="SELECT 'DEPOSIT' NAME UNION ALL SELECT 'WITHDRAW' UNION ALL SELECT 'TRANSFER' " SelectCommandType="Text"></asp:SqlDataSource>  
  
                   