<%@ Page Language="VB" AutoEventWireup="false" Inherits="SV.Portal.UI.Modules.WF.CompleteMoveNext,SV.Portal.UI.Modules" %>

<%@ Register Assembly="DevExpress.Web.v16.1, Version=16.1.2.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.Web" TagPrefix="dx" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <link href="/BoxData/Interface/Admin/radstyles.css" rel="stylesheet" type="text/css" />  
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
      
        <div style="width: 100%">
            <ul style="list-style-type: none">
                <div class="qlcbFormItem">
                    <div class="dnnFormMessage dnnFormInfo">
                        <div class="dnnFormItem dnnFormHelp dnnClear">
                            <p class="dnnFormRequired" style="float: left;">
                                <span style="text-decoration: underline;">Notes</span>: All fields marked with a red are required.
                            </p>
                            <br />
                        </div>
                    </div>
                </div>
            </ul>
        </div>

        <div style="width: 100%" runat="server" ID="divContent">
            <ul style="list-style-type: none">
                <li style="width: 500px;">
                    <div>
                        <label style="width: 75px; float: left; padding-top: 5px; padding-right: 10px; text-align: right;">
                            <span style="color: #2E5689; text-align: right; "><%=lbWorkflow %>
                            </span>
                        </label>
                        <div style="float: left; padding-top: 5px;" class="qlcbFormItem">
                            <asp:TextBox ID="txtWorkflow" runat="server" Style="width: 390px;" CssClass="min25Percent" ReadOnly="True"/>
                        </div>
                    </div>
                    <div style="clear: both; font-size: 0;"></div>
                </li>
                
                <li style="width: 500px;">
                    <div>
                        <label style="width: 75px; float: left; padding-top: 5px; padding-right: 10px; text-align: right;">
                            <span style="color: #2E5689; text-align: right; "><%= lbCurrentStep %>
                            </span>
                        </label>
                        <div style="float: left; padding-top: 5px;" class="qlcbFormItem">
                            <asp:TextBox ID="txtCurrentStep" runat="server" Style="width: 390px;" CssClass="min25Percent" ReadOnly="True"/>
                        </div>
                    </div>
                    <div style="clear: both; font-size: 0;"></div>
                </li>
                
                <li style="width: 500px;">
                    <div>
                        <label style="width: 75px; float: left; padding-top: 5px; padding-right: 10px; text-align: right;">
                            <span style="color: #2E5689; text-align: right; "><%= lbNextStep %>
                            </span>
                        </label>
                        <div style="float: left; padding-top: 5px;" class="qlcbFormItem">
                          <asp:DropDownList ID="cboNextSteps" runat="server" CssClass="min25Percent qlcbFormRequired" Width="405px"
                                 AutoPostBack="True"/>
                        </div>
                    </div>
                    <div style="clear: both; font-size: 0;"></div>
                </li>               

                
                <li style="width: 500px;">
                    <div>
                        <label style="width: 75px; float: left; padding-top: 5px; padding-right: 10px; text-align: right;">
                            <span style="color: #2E5689; text-align: right; "><%=lbGroupName %>
                            </span>
                        </label>
                        <div style="float: left; padding-top: 5px;" class="qlcbFormItem">
                            <asp:DropDownList ID="ddlRole" runat="server" CssClass="min25Percent qlcbFormRequired" Width="405px"
                                OnSelectedIndexChanged="ddlRole_OnSelectedIndexChanged" AutoPostBack="True"/>
                        </div>
                    </div>
                    <div style="clear: both; font-size: 0;"></div>
                </li>
               <%-- 
                <li style="width: 500px;">
                    <div>
                        <label style="width: 75px; float: left; padding-top: 5px; padding-right: 10px; text-align: right;">
                            <span style="color: #2E5689; text-align: right; ">Assign To User
                            </span>
                        </label>
                        <div style="float: left; padding-top: 5px;" class="qlcbFormItem">
                            <asp:DropDownList ID="ddlUser" runat="server" CssClass="min25Percent qlcbFormRequired" Width="405px"/>
                        </div>
                    </div>
                    <div style="clear: both; font-size: 0;"></div>
                </li>--%>

                
                <div class="qlcbFormItem" runat="server" ID="CreatedInfo" Visible="False">
                    <div class="dnnFormMessage dnnFormInfo">
                        <div class="dnnFormItem dnnFormHelp dnnClear">
                            <p class="dnnFormRequired" style="float: left;">
                                    <asp:Label ID="lblCreated" runat="server" ></asp:Label>
                                    <asp:Label ID="lblUpdated" runat="server" ></asp:Label>
                            </p>
                            <br />
                        </div>
                    </div>
                </div>
            </ul>
        </div>
                <div>
             <dx:ASPxGridView runat="server" AutoGenerateColumns="False" DataSourceID="SQLDataSource" Width="100%" ID="grid" 
        KeyFieldName="ID" ClientInstanceName="grid" PreviewFieldName="Remark" Theme="DevEx">
             <SettingsText Title="Transactions" ConfirmDelete="Bạn có muốn xóa bản ghi này không?" />
            <SettingsBehavior ConfirmDelete="True" />
            <SettingsPager PageSize="5"></SettingsPager>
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
                <dx:GridViewDataComboBoxColumn FieldName="DR_ACCOUNT" VisibleIndex="6" Caption="Debit Account">
                     <PropertiesComboBox DataSourceID="COADataSource" IncrementalFilteringDelay="300" 
                        IncrementalFilteringMode="Contains" TextField="DESCR" TextFormatString="{0}" 
                        ValueField="NAME" NullDisplayText="">
                        <Columns>
                            <dx:ListBoxColumn FieldName="NAME" Visible="true" />  
                            <dx:ListBoxColumn FieldName="DESCR" Visible="true" />                         
                        </Columns>                    
                        </PropertiesComboBox>
                     <EditFormSettings Visible="True" Caption="Debit Account" />
                </dx:GridViewDataComboBoxColumn>
                <dx:GridViewDataTextColumn FieldName="DR_VALUE" VisibleIndex="7" Caption="Value" />
                <dx:GridViewDataComboBoxColumn FieldName="CR_ACCOUNT" VisibleIndex="8" Caption="Credit Account">
                     <PropertiesComboBox DataSourceID="COADataSource" IncrementalFilteringDelay="300" 
                        IncrementalFilteringMode="Contains" TextField="DESCR" TextFormatString="{0}" 
                        ValueField="NAME" NullDisplayText="">
                        <Columns>
                            <dx:ListBoxColumn FieldName="NAME" Visible="true" />  
                            <dx:ListBoxColumn FieldName="DESCR" Visible="true" />                         
                        </Columns>                    
                        </PropertiesComboBox>
                     <EditFormSettings Visible="True" Caption="Credit Account" />
                </dx:GridViewDataComboBoxColumn>
                <dx:GridViewDataTextColumn FieldName="CR_VALUE" VisibleIndex="9" Caption="Value" />
                <dx:GridViewDataTextColumn FieldName="DESCRIPTION" VisibleIndex="14" Caption="Description" />
                <dx:GridViewDataComboBoxColumn FieldName="CIF" VisibleIndex="15" Caption="Customer">
                     <PropertiesComboBox DataSourceID="CIFDataSource" IncrementalFilteringDelay="300" 
                        IncrementalFilteringMode="Contains" TextField="CFSNME" TextFormatString="{0}" 
                        ValueField="CFCIFN" NullDisplayText="Select">
                        <Columns>
                            <dx:ListBoxColumn FieldName="CFCIFN" Visible="true" />  
                            <dx:ListBoxColumn FieldName="CFSNME" Visible="true" />                         
                        </Columns>                    
                        </PropertiesComboBox>
                     <EditFormSettings Visible="True" Caption="CIF" />
                </dx:GridViewDataComboBoxColumn>
                <dx:GridViewDataComboBoxColumn FieldName="CUST_ACC" VisibleIndex="16" Caption="Customer Account">
                     <PropertiesComboBox DataSourceID="ACCDataSource" IncrementalFilteringDelay="300" 
                        IncrementalFilteringMode="Contains" TextField="ACCOUNT_TITLE" TextFormatString="{0}" 
                        ValueField="TK" NullDisplayText="Select">
                        <Columns>
                            <dx:ListBoxColumn FieldName="TK" Visible="true" />  
                            <dx:ListBoxColumn FieldName="ACCOUNT_TITLE" Visible="true" />                         
                        </Columns>                    
                        </PropertiesComboBox>
                     <EditFormSettings Visible="True" Caption="Debit Account" />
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
    SelectCommand="select * from B_SIL_BT where SOURCE_CODE=@sourcecode and cast(SOURCE as nvarchar(36))=@source" SelectCommandType="Text"
    InsertCommand="B_SIL_BT_Insert" InsertCommandType="StoredProcedure" 
    UpdateCommand="B_SIL_BT_Update" UpdateCommandType="StoredProcedure" 
    DeleteCommand="Delete B_SIL_BT where id=@ID" DeleteCommandType="Text" >
    <SelectParameters>
        <asp:Parameter Name="sourcecode" Type="String" />
        <asp:Parameter Name="source" Type="String" />
    </SelectParameters>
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
         <div style="width: 100%">
            <ul style="list-style-type: none; padding-left:125px">
                <li>
                    <dx:ASPxButton ID="btnSave" runat="server" Text="Move Next" OnClick="btnSave_Click" Width="70px">
                         <ClientSideEvents Click="ReturnToParentPage" />
                    </dx:ASPxButton>
          
                </li>
                      
            </ul>
        </div>
       
    </form>
</body>
</html>
