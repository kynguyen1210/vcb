<%@ Control Inherits="SV.Portal.UI.Admin.ManageTabs.Tabs,SV.Portal.UI.Admin" Language="vb" AutoEventWireup="false" %>
<%@ Register TagPrefix="SV" TagName="Title" Src="~/Controls/ModuleContainer.ascx" %>
<%@ Register assembly="DevExpress.Web.v16.1, Version=16.1.2.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" namespace="DevExpress.Web" tagprefix="dx" %>

<dx:ASPxGridView runat="server" AutoGenerateColumns="False" 
             Width="100%" ID="grvData" OnCustomCallback="grid_CustomCallback" EnableRowsCache="false" DataSourceID="sqlData"            
        KeyFieldName="TabID" ClientInstanceName="grvData" Styles-RowHotTrack-BackColor="Window" Styles-RowHotTrack-Cursor="pointer"
             SettingsBehavior-EnableRowHotTrack="true" PreviewFieldName="Remark" Theme="DevEx" Font-Names="Arial" Font-Size="12px">
    <Columns>
        <dx:GridViewDataColumn FieldName="TabID" Caption="#" Visible="false"></dx:GridViewDataColumn>
        <dx:GridViewDataColumn FieldName="TabName" Caption="Tên trang"></dx:GridViewDataColumn>
        <dx:GridViewDataColumn FieldName="Description" Caption="Mô tả"></dx:GridViewDataColumn>
         <dx:GridViewDataColumn Caption="Thứ tự" FieldName="TabOrder">
            <DataItemTemplate>
                                <asp:TextBox ID="txtTabOrder" runat="server" MaxLength="3" Text='<%# DataBinder.Eval(Container.DataItem, "TabOrder") %>'
                                Width="60px" cssclass="form-control"></asp:TextBox>
            </DataItemTemplate>
        </dx:GridViewDataColumn>
        <dx:GridViewDataColumn Caption="Hiển thị" FieldName="IsVisible">
            <DataItemTemplate>
                                 <asp:Label ID="lbTabStatus" runat="server">
                                    <%#IIf(DataBinder.Eval(Container.DataItem, "IsVisible"), "Hiển thị", "Ẩn")%>
                                </asp:Label>
            </DataItemTemplate>
        </dx:GridViewDataColumn>
       <dx:GridViewDataColumn Caption="#" Width="5%">
              <DataItemTemplate>             
                <asp:ImageButton runat="server" CommandArgument='<%#Eval("TabId") %>' CommandName="edit" ImageUrl="/Images/admin/edit.gif" />
            </DataItemTemplate>
          
       </dx:GridViewDataColumn>
       <dx:GridViewCommandColumn ShowDeleteButton="true" ButtonType="Button" Width="10%"/>
       
    </Columns>   
    
            <SettingsBehavior AllowGroup="true" AutoExpandAllGroups="true" />         
            <SettingsPager PageSize="10"></SettingsPager>         
            <Settings ShowFilterRow="true" AutoFilterCondition="Contains"  />     
        </dx:ASPxGridView>

<asp:SqlDataSource runat="server" ID="sqlData" ConnectionString="<%$ ConnectionStrings:PortalConnectionString %>" 
     SelectCommand="Tabs_SelectAll" SelectCommandType="StoredProcedure">   
</asp:SqlDataSource>
<div style="float:right; padding-top:5px;">
    <dx:ASPxButton ID="ASPxButton2" runat="server" Text="Cập nhật thứ tự" Image-Url="/images/admin/save.png">
</dx:ASPxButton>
    <dx:ASPxButton ID="ASPxButton1" runat="server" Text="Thêm mới" Image-Url="/images/admin/add.gif">
</dx:ASPxButton>
</div>
           
      