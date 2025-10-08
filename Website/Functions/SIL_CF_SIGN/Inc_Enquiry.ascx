<%@ Control Language="VB" AutoEventWireup="false" Inherits="SV.Portal.UI.Modules.SIL_CF_SIGN.List_Enquiry,SV.Portal.UI.Modules" %>
<%@ Register Assembly="DevExpress.XtraCharts.v16.1.Web, Version=16.1.2.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.XtraCharts.Web" TagPrefix="dx" %>
<%@ Register assembly="DevExpress.Web.v16.1, Version=16.1.2.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" namespace="DevExpress.Web" tagprefix="dx" %>
<%@ Register assembly="DevExpress.XtraCharts.v16.1, Version=16.1.2.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" namespace="DevExpress.XtraCharts" tagprefix="cc1" %>


<div>
    <table>
        <tr>
            <td>
                <%=lbCIF %>
            </td>
            <td>
                <asp:TextBox runat="server" ID="txtCIF"></asp:TextBox>
            </td>
            <td>
                <%=lbACC_NO %>
            </td>
            <td>
                <asp:TextBox runat="server" ID="txtAcc_No"></asp:TextBox>
            </td>
        </tr>
        <tr>
            <td>
                <%=lbType %>
            </td>
            <td>
                <asp:DropDownList runat="server" ID="cboType">
                    <asp:ListItem Text="" Value=""></asp:ListItem>
                    <asp:ListItem Text="Chủ tài khoản" Value="CTK"></asp:ListItem>               
                    <asp:ListItem Text="Chủ tài khoản Ủy quyền" Value="CTKUQ"></asp:ListItem>
                    <asp:ListItem Text="KTT" Value="KTT"></asp:ListItem>
                    <asp:ListItem Text="KTUC" Value="KTUC"></asp:ListItem>
                    <asp:ListItem Text="Khác" Value="KHAC"></asp:ListItem>
                </asp:DropDownList>
            </td>
            <td>
                
            </td>
            <td>               
                <asp:Button runat="server" ID="btnSearch" Text="Search" OnClick="btnSearch_Click" />
            </td>
        </tr>
    </table>
</div>
<div style="margin:0px auto;">
      <dx:ASPxGridView runat="server" AutoGenerateColumns="False" 
             Width="100%" ID="grid" OnCustomCallback="grid_CustomCallback" EnableRowsCache="false" DataSourceID="SQLDataSource"            
        KeyFieldName="ID" ClientInstanceName="grid" Styles-RowHotTrack-BackColor="Window" Styles-RowHotTrack-Cursor="pointer"
             SettingsBehavior-EnableRowHotTrack="true" PreviewFieldName="Remark" Theme="DevEx" Font-Names="Arial" Font-Size="12px">
            <SettingsText ConfirmDelete="Bạn có muốn xóa bản ghi này không?" />
           <SettingsBehavior ConfirmDelete="True" />
            <SettingsCommandButton>           
            <HideAdaptiveDetailButton ButtonType="Image"></HideAdaptiveDetailButton>              
                <DeleteButton Text="Delete">
                    <Image Url="/images/admin/delete.gif">
                    </Image>
                </DeleteButton>
            </SettingsCommandButton>
            <Columns>
                <dx:GridViewCommandColumn VisibleIndex="0" ShowDeleteButton="true" Width="100px"/>
                 <dx:GridViewDataTextColumn FieldName="IsInWFProcess" VisibleIndex="0" Visible="false" />   
                 <dx:GridViewDataTextColumn FieldName="ID" VisibleIndex="1" Visible="false" /> 
                   <dx:GridViewDataTextColumn Caption="#" VisibleIndex="2" Width="60px">
                       <DataItemTemplate>
                           <dx:ASPxHyperLink ID="hyperNextLink" runat="server" OnInit="hyperAssignLink_Init">
                           </dx:ASPxHyperLink>
                       </DataItemTemplate>
                    </dx:GridViewDataTextColumn>
                 <dx:GridViewDataTextColumn FieldName="CIF" VisibleIndex="3" Caption="CIFNO">
                     <DataItemTemplate>
                           <a href='#' onClick="ShowInfo('/Pages/VCB/SIL_CF_SIGN.aspx?CIF=<%# Eval("CIF")%>&TabId=<%= TabId %>&ObjId=<%#Eval("ID")%>'); return false;">
                                <%#Eval("CIF") %>
                            </a>
                     </DataItemTemplate>
                 </dx:GridViewDataTextColumn> 
                <dx:GridViewDataTextColumn FieldName="Acc_No" VisibleIndex="4" Caption="Acc_No" /> 
                 <dx:GridViewDataTextColumn FieldName="DOCID" VisibleIndex="4" Caption="DOCID" /> 
                 <dx:GridViewDataTextColumn FieldName="DOCTYPE" VisibleIndex="5" Caption="DOCTYPE" /> 
                 <dx:GridViewDataTextColumn FieldName="CFSNME" VisibleIndex="6" Caption="CFSNME" />                  
                <dx:GridViewDataTextColumn FieldName="Description" VisibleIndex="8" Caption="Description" /> 
            </Columns>                  
                  <SettingsBehavior AllowGroup="true" AutoExpandAllGroups="true" />         
            <SettingsPager PageSize="15"></SettingsPager>         
            <Settings ShowFilterRow="true" AutoFilterCondition="Contains"  />     
        </dx:ASPxGridView>
         
 
   <dx:ASPxPopupControl ID="popupControl" runat="server" ClientInstanceName="popupControl" 
       CloseAction="CloseButton" Height="600px" Modal="True" Width="800px" 
       PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" HeaderText="Approver">
			<ContentCollection>
				<dx:PopupControlContentControl runat="server">                    
				</dx:PopupControlContentControl>
			</ContentCollection>     
		</dx:ASPxPopupControl>
    
</div>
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

    <asp:SqlDataSource ID="SQLDataSource" ConnectionString="<%$ ConnectionStrings:PortalConnectionString %>" runat="server" 
    SelectCommand="SELECT a.*, b.CFSNME, b.DOCID,b.DOCTYPE FROM B_SIL_CF_SIGN a inner join b_sil_cf b on a.CIF=b.CFCIFN where (a.CIF=@CIFNO or @CIFNO='1') and (a.ACC_NO=@ACC_NO or @ACC_NO='1') and (a.Type=@Type or @Type='1')" SelectCommandType="Text"  
    DeleteCommand="DELETE B_SIL_CF_SIGN WHERE ID=@ID" DeleteCommandType="Text">
        <SelectParameters>
            <asp:Parameter Name="CIFNO" DbType="String" DefaultValue="1" />
            <asp:Parameter Name="ACC_NO" DbType="String" DefaultValue="1" />
            <asp:Parameter Name="Type" DbType="String" DefaultValue="1" />
        </SelectParameters>
    <DeleteParameters>
      <asp:Parameter Name="ID" DbType="Guid" />
    </DeleteParameters>
    </asp:SqlDataSource>    