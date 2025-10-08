<%@ Page Language="VB" AutoEventWireup="false" Inherits="SV.Portal.UI.Modules.SIL_Contract.Page_Contract,SV.Portal.UI.Modules" %>
<%@ Register Assembly="DevExpress.XtraCharts.v16.1.Web, Version=16.1.2.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.XtraCharts.Web" TagPrefix="dx" %>
<%@ Register assembly="DevExpress.Web.v16.1, Version=16.1.2.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" namespace="DevExpress.Web" tagprefix="dx" %>
<%@ Register assembly="DevExpress.XtraCharts.v16.1, Version=16.1.2.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" namespace="DevExpress.XtraCharts" tagprefix="cc1" %>
<%@ Register Src="~/Controls/Admin/CtlNotification.ascx" TagPrefix="SV" TagName="CtlNotification" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
     <!-- Global stylesheets -->
	<link href="https://fonts.googleapis.com/css?family=Roboto:400,300,100,500,700,900" rel="stylesheet" type="text/css" />
    <link href="/Template/global_assets/css/icons/icomoon/styles.css" rel="stylesheet" type="text/css" />
    <link href="/Template/layout_1/LTR/default/full/assets/css/bootstrap.min.css" rel="stylesheet" type="text/css" />
    <link href="/Template/layout_1/LTR/default/full/assets/css/bootstrap_limitless.min.css" rel="stylesheet" type="text/css" />
    <link href="/Template/layout_1/LTR/default/full/assets/css/layout.min.css" rel="stylesheet" type="text/css" />
    <link href="/Template/layout_1/LTR/default/full/assets/css/colors.min.css" rel="stylesheet" type="text/css" />
	<!-- /global stylesheets -->
     <link href="~/BoxData/Interface/Admin/adminstyle.css" rel="stylesheet" />
    <!-- Core JS files -->
	<script src="/Template/global_assets/js/main/jquery.min.js" type="text/javascript"></script>
	<script src="/Template/global_assets/js/main/bootstrap.bundle.min.js" type="text/javascript"></script>
	<script src="/Template/global_assets/js/plugins/loaders/blockui.min.js" type="text/javascript"></script>
	<!-- /core JS files -->
     <script type="text/javascript">
         function ReturnToParentPage() {                   
            var parentWindow = window.parent
            parentWindow.Refresh();
         }
         function CloseScript() {
             if (window.opener != null) {
                 window.opener.focus();
                 window.opener.grid.Refresh();
             }
             window.close();
         }
    </script>
</head>
<body style="background:#fff;">
    <form id="form1" runat="server">
        <SV:CtlNotification runat="server" ID="CtlNotification" />
    <div style="width:95%; background:#fff;">   
    <table width="100%">
        <tr>
            <td><%=lbCode %></td>
            <td>
                <asp:TextBox runat="server" ID="txtCode" Width="300"></asp:TextBox>
            </td>
        </tr>
        <tr>
            <td><%=lbName %></td>
            <td>
                <asp:TextBox runat="server" ID="txtName" Width="300"></asp:TextBox>
            </td>
        </tr>
        <tr>
            <td><%=lbCIF %></td>
            <td>
               <asp:DropDownList runat="server" ID="cboCIF"></asp:DropDownList>
            </td>
        </tr>        
         <tr>
            <td><%=lbPurpose %></td>
            <td>
                <asp:TextBox runat="server" ID="txtPurpose" Width="300"></asp:TextBox>
            </td>
        </tr>
         <tr>
            <td><%=lbContractDate %></td>
            <td>
                <dx:ASPxDateEdit runat="server" ID="txtContractDate" Width="300"></dx:ASPxDateEdit>
            </td>
        </tr>
        <tr>
            <td><%=lbAmount %></td>
            <td>
               <dx:ASPxTextBox runat="server" ID="txtAmount" DisplayFormatString="n" Width="200px"></dx:ASPxTextBox>
            </td>
        </tr>
        <tr>
            <td><%=lbRate %></td>
            <td>
               <dx:ASPxTextBox runat="server" ID="txtRate" DisplayFormatString="n" Width="200px"></dx:ASPxTextBox>
            </td>
        </tr>
        <tr>
            <td><%=lbMonths %></td>
            <td>
               <dx:ASPxTextBox runat="server" ID="txtMonths" DisplayFormatString="n" Width="200px"></dx:ASPxTextBox>
            </td>
        </tr>
          <tr>
            <td><%=lbStatus %></td>
            <td>
                <asp:TextBox runat="server" ID="txtStatus" Width="200" ReadOnly="true"></asp:TextBox>
            </td>
        </tr>
        <tr>
            <td colspan="2">
                <b>Tài sản đảm bảo / Collateral  List</b><br/>
               <dx:ASPxGridView runat="server" AutoGenerateColumns="False" DataSourceID="SQLDataSource" Width="100%" ID="grid" KeyFieldName="ID" ClientInstanceName="grid" 
             PreviewFieldName="Remark" Theme="DevEx">
             <SettingsText Title="Collateral" ConfirmDelete="Would do you like delete this record?" />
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
                <dx:GridViewDataTextColumn FieldName="NAME" Caption="Asset Name" VisibleIndex="1"></dx:GridViewDataTextColumn>
                <dx:GridViewDataComboBoxColumn FieldName="Type" Caption="Asset Type"
                        VisibleIndex="5">
                         <PropertiesComboBox DataSourceID="ASSTDataSource" IncrementalFilteringDelay="300" 
                        IncrementalFilteringMode="Contains" TextField="NAME" TextFormatString="{0}" 
                        ValueField="NAME" NullDisplayText="Select">
                        <Columns>
                            <dx:ListBoxColumn FieldName="NAME" Visible="true" /> 
                        </Columns>                    
                        </PropertiesComboBox>
                     <EditFormSettings Visible="True" Caption="" />
               </dx:GridViewDataComboBoxColumn>
                 <dx:GridViewDataTextColumn FieldName="NUMBER" Caption="Quantity" VisibleIndex="2"></dx:GridViewDataTextColumn>
                 <dx:GridViewDataTextColumn FieldName="PRICE" Caption="Price" VisibleIndex="3" PropertiesTextEdit-DisplayFormatString="n2"></dx:GridViewDataTextColumn>
                 <dx:GridViewDataTextColumn FieldName="AMOUNT" Caption="Amount" VisibleIndex="4" ReadOnly="true" PropertiesTextEdit-DisplayFormatString="n2"></dx:GridViewDataTextColumn>
                  
                               
                                                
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

            </td>
        </tr>
        <tr>
            <td colspan="2">
                <b>Lịch giải ngân /Disbursement Schedule  </b><br/>
               <dx:ASPxGridView runat="server" AutoGenerateColumns="False" DataSourceID="GiaiNganDataSource" Width="100%" ID="grid2" KeyFieldName="ID" ClientInstanceName="grid2" 
             PreviewFieldName="Remark" Theme="DevEx">
             <SettingsText Title="Collateral" ConfirmDelete="Would do you like delete this record?" />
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
                <dx:GridViewDataDateColumn FieldName="ISSUEDATE" Caption="Issue date" VisibleIndex="1" PropertiesDateEdit-DisplayFormatString="dd/MM/yyyy"></dx:GridViewDataDateColumn>
                <dx:GridViewDataTextColumn FieldName="TOTAL" Caption="Amount" VisibleIndex="2" PropertiesTextEdit-DisplayFormatString="n2"></dx:GridViewDataTextColumn>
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

            </td>
        </tr>
        <tr>
            <td></td>
            <td>
                  <dx:ASPxButton ID="btnSave" runat="server" Text="Lưu lại" OnClick="btnSave_Click">
                              <%--  <ClientSideEvents Click="ReturnToParentPage" />--%>
                                </dx:ASPxButton>
                 <dx:ASPxButton ID="btnTKV" runat="server" Text="Tạo tài khoản" OnClick="btnTKV_Click">                              
                                </dx:ASPxButton>
                <dx:ASPxButton ID="btnRefresh" runat="server" Text="Refresh" OnClick="btnRefresh_Click">                              
                                </dx:ASPxButton>
                <dx:ASPxButton ID="btnClose" runat="server" Text="Thoát">
                                <ClientSideEvents Click="ReturnToParentPage" />
                                </dx:ASPxButton>
            </td>
        </tr>
    </table>
    </div>
                    <asp:SqlDataSource ID="SQLDataSource" ConnectionString="<%$ ConnectionStrings:PortalConnectionString %>" runat="server" 
    SelectCommand="select * from B_SIL_TL_ASSET where acc=cast(@acc as nvarchar(36))" SelectCommandType="Text"
    InsertCommand="B_SIL_TL_ASSET_Insert" InsertCommandType="StoredProcedure" 
    UpdateCommand="B_SIL_TL_ASSET_UPDATE" UpdateCommandType="StoredProcedure" 
    DeleteCommand="B_SIL_TL_ASSET_Delete" DeleteCommandType="StoredProcedure">
    <SelectParameters>
        <asp:Parameter Name="acc" DbType="Guid" /> 
    </SelectParameters>
    <InsertParameters>        
     <asp:Parameter Name="ACC" Type="String" />     
     <asp:Parameter Name="NAME" Type="String" />
     <asp:Parameter Name="AMOUNT" Type="Decimal" />
     <asp:Parameter Name="NUMBER" Type="Decimal" />
     <asp:Parameter Name="PRICE" Type="Decimal" />
     <asp:Parameter Name="Type" Type="String" />
     <asp:Parameter Name="Created" Type="String" />
     <asp:Parameter Name="CreatedDate" Type="DateTime" />
    </InsertParameters>
    <DeleteParameters>
      <asp:Parameter Name="ID" dbType="Guid" />
    </DeleteParameters>
    <UpdateParameters>
     <asp:Parameter Name="ID" DbType="Int32" />   
     <asp:Parameter Name="ACC" Type="String" />     
     <asp:Parameter Name="NAME" Type="String" />
     <asp:Parameter Name="AMOUNT" Type="Decimal" />
     <asp:Parameter Name="NUMBER" Type="Decimal" />
     <asp:Parameter Name="PRICE" Type="Decimal" />
     <asp:Parameter Name="Type" Type="String" />
     <asp:Parameter Name="Created" Type="String" />
     <asp:Parameter Name="CreatedDate" Type="DateTime" />
    </UpdateParameters>
</asp:SqlDataSource>
   <asp:SqlDataSource ID="ASSTDataSource" ConnectionString="<%$ ConnectionStrings:PortalConnectionString %>" runat="server" 
    SelectCommand="SELECT NAME from b_lib_code where cate='AST'" SelectCommandType="Text"></asp:SqlDataSource>

        <asp:SqlDataSource ID="GiaiNganDataSource" ConnectionString="<%$ ConnectionStrings:PortalConnectionString %>" runat="server" 
    SelectCommand="select * from B_SIL_SCHEDULE_GN where CONTRACTID=@acc" SelectCommandType="Text"
    InsertCommand="B_SIL_SCHEDULE_GN_Insert" InsertCommandType="StoredProcedure" 
    UpdateCommand="B_SIL_SCHEDULE_GN_UPDATE" UpdateCommandType="StoredProcedure" 
    DeleteCommand="B_SIL_SCHEDULE_GN_Delete" DeleteCommandType="StoredProcedure">
    <SelectParameters>
        <asp:Parameter Name="acc" DbType="Guid" /> 
    </SelectParameters>
    <InsertParameters> 
     <asp:Parameter Name="CONTRACTID" DbType="Guid" />
     <asp:Parameter Name="ISSUEDATE" Type="DateTime" />
     <asp:Parameter Name="TOTAL" Type="Decimal" />    
    </InsertParameters>
    <DeleteParameters>
      <asp:Parameter Name="ID" dbType="Int32" />
    </DeleteParameters>
    <UpdateParameters>
      <asp:Parameter Name="ID" Type="Int32" />     
     <asp:Parameter Name="CONTRACTID" DbType="Guid" />
     <asp:Parameter Name="ISSUEDATE" Type="DateTime" />
     <asp:Parameter Name="TOTAL" Type="Decimal" />    
    </UpdateParameters>
</asp:SqlDataSource>

    </form>
</body>
</html>
