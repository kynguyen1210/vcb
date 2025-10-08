<%@ Control Language="VB" AutoEventWireup="false" Inherits="SV.Portal.UI.Modules.SIL_CF.Inc_List_Person,SV.Portal.UI.Modules" %>
<%@ Register Assembly="DevExpress.Web.v16.1, Version=16.1.2.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.Web" TagPrefix="dx" %>

<div style="margin:0px auto;">
        <dx:ASPxGridView runat="server" AutoGenerateColumns="False" 
            DataSourceID="SQLDataSource" Width="100%" ID="grid" OnCustomCallback="grid_CustomCallback" EnableRowsCache="false" 
             
        KeyFieldName="CFCIFN" ClientInstanceName="grid" Styles-RowHotTrack-BackColor="Window" Styles-RowHotTrack-Cursor="pointer" 
            SettingsBehavior-EnableRowHotTrack="true" PreviewFieldName="Remark" Theme="DevEx" Font-Names="Arial" Font-Size="12px">            
             <Columns>
                    <dx:GridViewDataTextColumn FieldName="CFCIFN" VisibleIndex="1" Caption="Mã khách hàng" />
                    <dx:GridViewDataTextColumn FieldName="CFSNME" VisibleIndex="2" Caption="Tên khách hàng" Width="250px">
                        <DataItemTemplate>
                            <a href='#' onClick="ShowInfo('/Pages/VCB/SIL_CF_P.aspx?TabId=<%= TabId %>&ObjId=<%#Eval("CFCIFN")%>'); return false;">
                                <%#Eval("CFSNME") %>
                            </a>
                        </DataItemTemplate>
                    </dx:GridViewDataTextColumn>               
                    <dx:GridViewDataTextColumn FieldName="BIRTHDAY" VisibleIndex="3" Caption="Ngày sinh" PropertiesTextEdit-DisplayFormatString="dd/MM/yyyy" />
                    <dx:GridViewDataTextColumn FieldName="ADDRESS" VisibleIndex="4" Caption="Địa chỉ" Width="250px" />                   
                    <dx:GridViewDataTextColumn FieldName="DOCID" VisibleIndex="9" Caption="Số căn cước" Width="100px" />  
                    <dx:GridViewDataTextColumn FieldName="DOCTYPE" VisibleIndex="9" Caption="Loại căn cước" Width="100px" />                  
            </Columns> 
            <SettingsBehavior AllowGroup="true" AutoExpandAllGroups="true" EnableRowHotTrack="true"  />         
            <SettingsPager PageSize="15"></SettingsPager> 
            <Styles>
                <RowHotTrack BackColor="LightBlue"></RowHotTrack>
            </Styles>        
            <Settings HorizontalScrollBarMode="Auto" ShowFilterRow="true" AutoFilterCondition="Contains"  />     
        </dx:ASPxGridView>
<asp:SqlDataSource ID="SQLDataSource" ConnectionString="<%$ ConnectionStrings:PortalConnectionString %>" runat="server" 
    SelectCommand="select * from B_SIL_CF where type=@type order by created_date desc" SelectCommandType="Text">
    <SelectParameters>
        <asp:Parameter Name="type" Type="Int32" DefaultValue="1" />
    </SelectParameters>
</asp:SqlDataSource>
     
     
   <dx:ASPxPopupControl ID="popupControl" runat="server" ClientInstanceName="popupControl" 
       CloseAction="CloseButton" Height="800px" Modal="True" Width="1000px" 
       PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" HeaderText=" Thông tin khách hàng">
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