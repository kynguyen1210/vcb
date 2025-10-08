<%@ Control Language="VB" AutoEventWireup="false" Inherits="SV.Portal.UI.Modules.PRODUCT.Inc_Default,SV.Portal.UI.Modules" %>
<%@ Register Assembly="DevExpress.XtraCharts.v16.1.Web, Version=16.1.2.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.XtraCharts.Web" TagPrefix="dx" %>
<%@ Register assembly="DevExpress.Web.v16.1, Version=16.1.2.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" namespace="DevExpress.Web" tagprefix="dx" %>
<%@ Register assembly="DevExpress.XtraCharts.v16.1, Version=16.1.2.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" namespace="DevExpress.XtraCharts" tagprefix="cc1" %>

<div style="margin:0px auto;">
      <dx:ASPxGridView runat="server" AutoGenerateColumns="False" 
             Width="100%" ID="grid" OnCustomCallback="grid_CustomCallback" EnableRowsCache="false"            
        KeyFieldName="ID" ClientInstanceName="grid" Styles-RowHotTrack-BackColor="Window" Styles-RowHotTrack-Cursor="pointer"
             SettingsBehavior-EnableRowHotTrack="true" PreviewFieldName="Remark" Theme="DevEx" Font-Names="Arial" Font-Size="12px">    
            <Columns>                 
                 <dx:GridViewDataTextColumn FieldName="CODE" VisibleIndex="1" Caption="Số chứng từ" Width="120px">
                        <DataItemTemplate>
                              <a href='#' onClick="ShowInfo('/Pages/VCB/SIL_PRODUCT.aspx?TabId=<%= TabId %>&ObjId=<%#Eval("ID")%>&Type=<%=m_Type %>'); return false;">
                                <%#Eval("Code") %>
                            </a>
                        </DataItemTemplate>
                    </dx:GridViewDataTextColumn>  
                <dx:GridViewDataTextColumn FieldName="NAME" VisibleIndex="2" Caption="NAME" />
                <dx:GridViewDataTextColumn FieldName="CLIENT_TYPE" VisibleIndex="3" Caption="CLIENT_TYPE" />
                <dx:GridViewDataTextColumn FieldName="AMOUNT" VisibleIndex="4" Caption="AMOUNT" />
                <dx:GridViewDataTextColumn FieldName="INTEREST" VisibleIndex="5" Caption="INTEREST" />
                <dx:GridViewDataTextColumn FieldName="DESCRIPTION" VisibleIndex="6" Caption="DESCRIPTION" />
                <dx:GridViewDataTextColumn FieldName="TYPE" VisibleIndex="7" Caption="TYPE" />
                <dx:GridViewDataTextColumn FieldName="CURR" VisibleIndex="8" Caption="CURR" />  
            </Columns>                  
                  <SettingsBehavior AllowGroup="true" AutoExpandAllGroups="true" />         
            <SettingsPager PageSize="15"></SettingsPager>         
            <Settings ShowFilterRow="true" AutoFilterCondition="Contains"  />     
        </dx:ASPxGridView>

   <dx:ASPxPopupControl ID="popupControl" runat="server" ClientInstanceName="popupControl" 
       CloseAction="CloseButton" Height="600px" Modal="True" Width="1000px" 
       PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" HeaderText="Products">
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