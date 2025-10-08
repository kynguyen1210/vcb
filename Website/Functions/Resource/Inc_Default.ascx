<%@ Control Language="VB" AutoEventWireup="false" CodeFile="Inc_Default.ascx.vb" Inherits="SV.Portal.UI.Functions.Resource.Inc_Default" %>
<%@ Register Assembly="DevExpress.XtraCharts.v16.1.Web, Version=16.1.2.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.XtraCharts.Web" TagPrefix="dx" %>
<%@ Register assembly="DevExpress.Web.v16.1, Version=16.1.2.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" namespace="DevExpress.Web" tagprefix="dx" %>
<%@ Register assembly="DevExpress.XtraCharts.v16.1, Version=16.1.2.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" namespace="DevExpress.XtraCharts" tagprefix="cc1" %>


     <dx:ASPxGridView runat="server" AutoGenerateColumns="False" DataSourceID="SQLDataSource" Width="100%" ID="grid" KeyFieldName="code;Formname" ClientInstanceName="grid" 
             PreviewFieldName="Remark" Theme="DevEx">
             <SettingsText Title="Resources" ConfirmDelete="Would you like delete this record?" />
            <SettingsBehavior ConfirmDelete="True" FilterRowMode="Auto"/>
            <SettingsPager PageSize="20"></SettingsPager>
          <Settings ShowTitlePanel="True" ShowFilterRow="true" AutoFilterCondition="Contains" />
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
                 <dx:GridViewCommandColumn ShowNewButtonInHeader="true" ShowEditButton="true" VisibleIndex="0" ShowDeleteButton="false"/> 
                 <dx:GridViewDataColumn Caption="Code" FieldName="code" VisibleIndex="1"></dx:GridViewDataColumn>
                 <dx:GridViewDataColumn Caption="Tiếng Việt" FieldName="viVN" VisibleIndex="2"></dx:GridViewDataColumn>
                 <dx:GridViewDataColumn Caption="Tiếng Anh" FieldName="enEn" VisibleIndex="3"></dx:GridViewDataColumn>
                 <dx:GridViewDataColumn Caption="Form" FieldName="Formname" VisibleIndex="4"></dx:GridViewDataColumn>                                                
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
    SelectCommand="Select * from Resources" SelectCommandType="Text"
    InsertCommand="Resources_Insert" InsertCommandType="StoredProcedure" 
    UpdateCommand="Resources_Update" UpdateCommandType="StoredProcedure" >   
    <InsertParameters>     
     <asp:Parameter Name="code" Type="String" />
     <asp:Parameter Name="viVN" Type="String" />
     <asp:Parameter Name="enEN" Type="String" />
     <asp:Parameter Name="Formname" Type="String" />   
    </InsertParameters>
    <UpdateParameters>
     <asp:Parameter Name="code" Type="String" />
     <asp:Parameter Name="viVN" Type="String" />
     <asp:Parameter Name="enEN" Type="String" />
     <asp:Parameter Name="Formname" Type="String" />   
    </UpdateParameters>
</asp:SqlDataSource>

  
                   