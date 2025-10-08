<%@ Page Language="VB" AutoEventWireup="false" Inherits="SV.Portal.UI.Modules.LOAN_CONTRACT.Page_LOAN_CONTRACT,SV.Portal.UI.Modules" %>
<%@ Register Assembly="DevExpress.XtraCharts.v16.1.Web, Version=16.1.2.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.XtraCharts.Web" TagPrefix="dx" %>
<%@ Register assembly="DevExpress.Web.v16.1, Version=16.1.2.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" namespace="DevExpress.Web" tagprefix="dx" %>
<%@ Register assembly="DevExpress.XtraCharts.v16.1, Version=16.1.2.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" namespace="DevExpress.XtraCharts" tagprefix="cc1" %>
<%@ Register Src="~/Controls/Admin/CtlNotification.ascx" TagPrefix="SV" TagName="CtlNotification" %>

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
    <link href="/Boxdata/Interface/Admin/radstyles.css" type="text/css" rel="stylesheet" /> 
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
         function ShowInfo(contentUrl) {
             popupControl.SetContentUrl(contentUrl);
             popupControl.Show();
         }

         function Refresh() {
             grid.PerformCallback();
           //  popupControl.Hide();
         }
    </script>
</head>
<body style="background:#fff;">
    <form id="form1" runat="server">
        <SV:CtlNotification runat="server" ID="CtlNotification" />
        <div style="width:95%; background:#fff;">
     <%--   <dx:ASPxPageControl ID="Tabs" Width="100%" runat="server" CssClass="dxtcFixed" ActiveTabIndex="0" EnableHierarchyRecreation="True" >
        <TabPages>
            <dx:TabPage Text="Chi tiết">
                <ContentCollection>
                    <dx:ContentControl ID="ContentControl1" runat="server">--%>
                        <div class="form-row">    
                            <div class="form-group col-sm-2">          <label for="Input"><%=lbCode %></label>    </div>    
                            <div class="form-group col-sm-4"><asp:DropDownList runat="server" id="cboCode" CssClass="form-control">
                                                                <asp:ListItem Text="10B-CHO VAY THEO DADT" Value="10B-CHO VAY THEO DADT"></asp:ListItem>
                                                                <asp:ListItem Text="11A-CHO VAY TUNG LAN NH" Value="11A-CHO VAY TUNG LAN NH"></asp:ListItem>
                                                                <asp:ListItem Text="11B-CHO VAY TUNG LAN TDH" Value="11B-CHO VAY TUNG LAN TDH"></asp:ListItem>
                                                                <asp:ListItem Text="14A-CHO VAY HAN MUC NGAN HAN" Value="14A-CHO VAY HAN MUC NGAN HAN"></asp:ListItem>
                                                                <asp:ListItem Text="14B-CHO VAY HAN MUC TDH" Value="14B-CHO VAY HAN MUC TDH"></asp:ListItem>
                                                             </asp:DropDownList></div>
                            <div class="form-group col-sm-2">          
                                <label for="Input"><%=lbCIFNO %></label>    </div>    
                            <div class="form-group col-sm-3"><dx:ASPxTextBox runat="server" id="txtCIFNO" CssClass="form-control" ClientInstanceName="txtCIFNO" /></div>
                            <div class="form-group col-sm-1">
                                 <img src="/images/admin/find.gif" alt="0" border="0" width="16px" id="btnSearch" />
                            </div>
                        </div>
                        <div class="form-row">    
                            <div class="form-group col-sm-2">          
                            <label for="Input"><%=lbName %></label>    </div>    <div class="form-group col-sm-4"><asp:TextBox runat="server" id="txtName" CssClass="form-control" /></div>
                        <div class="form-group col-sm-2">          <label for="Input"><%=lbACFNo %></label>    </div>    
                            <div class="form-group col-sm-4"><asp:TextBox runat="server" id="txtACFNo" CssClass="form-control" /></div>

                        </div>
                        <div class="form-row">    
                            <div class="form-group col-sm-2">          <label for="Input"><%=lbACFStatus %></label>    </div>    
                            <div class="form-group col-sm-4"><asp:TextBox runat="server" id="txtACFStatus" CssClass="form-control" /></div>
                        <div class="form-group col-sm-2">          <label for="Input"><%=lbLimitId %></label>    </div>    
                            <div class="form-group col-sm-4"><asp:DropDownList runat="server" id="cboLimitId" CssClass="form-control" /></div>

                        </div>
                        <div class="form-row">    
                            <div class="form-group col-sm-2">          <label for="Input"><%=lbProductType %></label>    </div>    
                            <div class="form-group col-sm-4"><asp:TextBox runat="server" id="txtProductType" CssClass="form-control" /></div>
                        <div class="form-group col-sm-2">          <label for="Input"><%=lbDateApply %></label>    </div>    
                            <div class="form-group col-sm-4"><dx:ASPxDateEdit runat="server" id="txtDateApply" CssClass="form-control" /></div>

                        </div>
                        <div class="form-row">    
                            <div class="form-group col-sm-2">          <label for="Input"><%=lbCurr %></label>    </div>    
                            <div class="form-group col-sm-4"><asp:DropDownList runat="server" id="cboCurr" CssClass="form-control" /></div>
                        <div class="form-group col-sm-2">          <label for="Input"><%=lbPurpose %></label>    </div>    
                            <div class="form-group col-sm-4"><asp:DropDownList runat="server" id="cboPurpose" CssClass="form-control" /></div>

                        </div>
                        <div class="form-row">    
                            <div class="form-group col-sm-2">          <label for="Input"><%=lbIsRevolving %></label>    </div>    
                            <div class="form-group col-sm-4"><asp:CheckBox runat="server" id="chkIsRevolving"  /></div>
                        <div class="form-group col-sm-2">          <label for="Input"><%=lbSecurity %></label>    </div>    
                            <div class="form-group col-sm-4"><asp:CheckBox runat="server" id="chkSecurity"  /></div>

                        </div>
                        <div class="form-row">    
                            <div class="form-group col-sm-2">          <label for="Input"><%=lbSharelimit %></label>    </div>    
                            <div class="form-group col-sm-4"><asp:CheckBox runat="server" id="chkSharelimit" /></div>
                        <div class="form-group col-sm-2">          <label for="Input"><%=lbAmountApply %></label>    </div>    
                            <div class="form-group col-sm-4"><dx:ASPxTextBox runat="server" id="txtAmountApply" CssClass="form-control" DisplayFormatString="n0"  /></div>

                        </div>
                        <div class="form-row">    
                            <div class="form-group col-sm-2">          <label for="Input"><%=lbAmountApprove %></label>    </div>    
                            <div class="form-group col-sm-4"><dx:ASPxTextBox runat="server" id="txtAmountApprove" CssClass="form-control" DisplayFormatString="n0" /></div>
                        <div class="form-group col-sm-2">          <label for="Input"><%=lbAvaiLimit %></label>    </div>    
                            <div class="form-group col-sm-4"><dx:ASPxTextBox runat="server" id="txtAvaiLimit" CssClass="form-control" DisplayFormatString="n0" /></div>

                        </div>
                        <div class="form-row">    
                            <div class="form-group col-sm-2">          <label for="Input"><%=lbFacilityLimit %></label>    </div>    
                            <div class="form-group col-sm-4"><dx:ASPxTextBox runat="server" id="txtFacilityLimit" CssClass="form-control" DisplayFormatString="n0" /></div>
                        <div class="form-group col-sm-2">          
                            <label for="Input"><%=lbAvailbleBlance %></label>    </div>    
                            <div class="form-group col-sm-4"><dx:ASPxTextBox runat="server" id="txtAvailbleBlance" CssClass="form-control" Enabled="false" DisplayFormatString="n0" />

                            </div>

                        </div>
                        <div class="form-row">
                            <div class="form-group col-sm-2">          
                            <label for="Input">Userd Amount</label>    </div>    
                            <div class="form-group col-sm-4"><dx:ASPxTextBox runat="server" id="txtAmountUsed" CssClass="form-control" Enabled="false" DisplayFormatString="n0" />

                            </div>
                            <div class="form-group col-sm-2">          <label for="Input"><%=lbInterestRate %></label>    </div>    
                            <div class="form-group col-sm-4"><dx:ASPxTextBox runat="server" id="txtInterestRate" CssClass="form-control" /></div>
                       

                        </div>
                        <div class="form-row">    
                            <div class="form-group col-sm-2">          <label for="Input"><%=lbPaymentCode %></label>    </div>    
                            <div class="form-group col-sm-4"><asp:DropDownList runat="server" id="cboPaymentCode" CssClass="form-control" /></div>
                        <div class="form-group col-sm-2">          <label for="Input"><%=lbIntPayment %></label>    </div>    
                            <div class="form-group col-sm-4"><asp:TextBox runat="server" id="txtIntPayment" CssClass="form-control" /></div>

                        </div>
                        <div class="form-row">    
                            <div class="form-group col-sm-2">          <label for="Input"><%=lbLateChargeCode %></label>    </div>    
                            <div class="form-group col-sm-4"><asp:TextBox runat="server" id="txtLateChargeCode" CssClass="form-control" /></div>
                        <div class="form-group col-sm-2">          <label for="Input"><%=lbGracePeriod %></label>    </div>    
                            <div class="form-group col-sm-4"><asp:TextBox runat="server" id="txtGracePeriod" CssClass="form-control" /></div>

                        </div>
                        <div class="form-row">
                             <div class="form-group col-sm-2">          <label for="Input"><%=lbTermCode %></label>    </div>    
                            <div class="form-group col-sm-4"><asp:TextBox runat="server" id="txtTermCode" CssClass="form-control" /></div>
                            <div class="form-group col-sm-2">          <label for="Input"><%=lbExpiryDate %></label>    </div>    
                            <div class="form-group col-sm-4"><dx:ASPxDateEdit runat="server" id="txtExpiryDate" CssClass="form-control" /></div>
                        

                        </div>
               <%--                     </dx:ContentControl>
            </ContentCollection>
            </dx:TabPage>
             
              <dx:TabPage Text="Collateral">
                <ContentCollection>
                    <dx:ContentControl ID="ContentControl3" runat="server">
                        <div style="font-size:11px !important">
                        <dx:ASPxGridView runat="server" AutoGenerateColumns="False" DataSourceID="SQLDataSource" Width="100%" ID="grid" 
        KeyFieldName="Id" ClientInstanceName="grid" PreviewFieldName="Remark" Theme="DevEx" Font-Size="Small">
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
                <dx:GridViewDataComboBoxColumn FieldName="AssetID" VisibleIndex="6" Caption="Asset">
                     <PropertiesComboBox DataSourceID="AssetDataSource" IncrementalFilteringDelay="300" 
                        IncrementalFilteringMode="Contains" TextField="Description" TextFormatString="{0}" 
                        ValueField="Id" NullDisplayText="">
                        <Columns>
                            <dx:ListBoxColumn FieldName="Id" Visible="true" />
                            <dx:ListBoxColumn FieldName="CollateralCode" Visible="true" />  
                            <dx:ListBoxColumn FieldName="Description" Visible="true" />                         
                        </Columns>                    
                        </PropertiesComboBox>
                     <EditFormSettings Visible="True" Caption="Asset" />
                </dx:GridViewDataComboBoxColumn>
                <dx:GridViewDataTextColumn FieldName="AssetName" VisibleIndex="7" Caption="Asset Name" ReadOnly="true" />                                                            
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
                            </div>
                    </dx:ContentControl>
                    </ContentCollection>
                </dx:TabPage>
            </TabPages>
            </dx:ASPxPageControl>
         --%>
            </div>

 <dx:ASPxPopupControl ID="popupControl" runat="server" AllowDragging="True" AllowResize="True"
                        CloseAction="CloseButton"
                        EnableViewState="False" PopupElementID="popupArea" PopupHorizontalAlign="Center"
                        PopupVerticalAlign="Middle" ShowFooter="false" ShowOnPageLoad="false" Width="400px"
                        Height="200px"
                        HeaderText="Attach files" ClientInstanceName="popupControl" EnableHierarchyRecreation="True">
                              <ClientSideEvents CloseUp="function(s, e) {
	                                        grid.PerformCallback(); }" />
                    </dx:ASPxPopupControl>
  <asp:HiddenField runat="server" ID="hdAccount" />
<script>
    $('#btnSearch').click(function () {
        GETCIFNO();
    })
    function GETCIFNO() {
        var account_no = txtCIFNO.GetText();
        $.ajax({
            type: "GET",
            dataType: "json",
            data: "CFINO=" + account_no,
            url: "/Services/GetCIFNO.ashx",
            success: function (text) {               
                $('#<%=txtName.ClientID%>').val(text.CFSNME);
            },
            error: function () {
                alert('Tài khoản này không hợp lệ');
            }
        });
    }
</script>


        <table>
            <tr>
                <td>
                     <dx:ASPxButton ID="btnSave" runat="server" Text="Cập nhật" OnClick="btnSave_Click">                            
                                </dx:ASPxButton>
                </td>
  
                <td>
                     <dx:ASPxButton ID="btnSelect" runat="server" Text="Trở lại">
                                <ClientSideEvents Click="ReturnToParentPage" />
                                </dx:ASPxButton>
                </td>
            </tr>
        </table>

   <asp:SqlDataSource ID="SQLDataSource" ConnectionString="<%$ ConnectionStrings:PortalConnectionString %>" runat="server" 
    SelectCommand="select * from B_LOAN_CONTRACT_ASSET where ContractId=@Id" SelectCommandType="Text"
    InsertCommand="B_LOAN_CONTRACT_ASSET_Insert" InsertCommandType="StoredProcedure" 
    UpdateCommand="B_LOAN_CONTRACT_ASSET_Update" UpdateCommandType="StoredProcedure" 
    DeleteCommand="B_LOAN_CONTRACT_ASSET_Delete" DeleteCommandType="StoredProcedure" >
    <SelectParameters>      
        <asp:Parameter Name="Id" Type="Int32" />
    </SelectParameters>
    <InsertParameters>   
        <asp:Parameter Name="ContractId" Type="Int32" />
        <asp:Parameter Name="AssetID" Type="Int32" /> 
    </InsertParameters>
    <DeleteParameters>
      <asp:Parameter Name="Id" />
    </DeleteParameters>
    <UpdateParameters>
        <asp:Parameter Name="Id"/>      
        <asp:Parameter Name="ContractId" Type="Int32" />
        <asp:Parameter Name="AssetID" Type="Int32" /> 
    </UpdateParameters>
</asp:SqlDataSource>
   <asp:SqlDataSource ID="AssetDataSource" ConnectionString="<%$ ConnectionStrings:PortalConnectionString %>" runat="server" 
    SelectCommand="select Id,CollateralCode, Description from B_LOAN_COLLATERAL" SelectCommandType="Text">
   </asp:SqlDataSource>  
    </form>
</body>
</html>
