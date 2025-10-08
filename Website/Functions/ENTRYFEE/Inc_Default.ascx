<%@ Control Language="VB" AutoEventWireup="false" Inherits="SV.Portal.UI.Modules.ENTRYFEE.Inc_Default,SV.Portal.UI.Modules" %>
<%@ Register Assembly="DevExpress.XtraCharts.v16.1.Web, Version=16.1.2.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.XtraCharts.Web" TagPrefix="dx" %>
<%@ Register assembly="DevExpress.Web.v16.1, Version=16.1.2.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" namespace="DevExpress.Web" tagprefix="dx" %>
<%@ Register assembly="DevExpress.XtraCharts.v16.1, Version=16.1.2.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" namespace="DevExpress.XtraCharts" tagprefix="cc1" %>

<div style="margin:0px auto;">
      <dx:ASPxGridView runat="server" AutoGenerateColumns="False" 
             Width="100%" ID="grid" OnCustomCallback="grid_CustomCallback" EnableRowsCache="false" DataSourceID="SQLDataSource"            
        KeyFieldName="TabID" ClientInstanceName="grid" Styles-RowHotTrack-BackColor="Window" Styles-RowHotTrack-Cursor="pointer"
             SettingsBehavior-EnableRowHotTrack="true" PreviewFieldName="Remark" Theme="DevEx" Font-Names="Arial" Font-Size="12px">    
            <Columns>
                 <dx:GridViewDataTextColumn FieldName="IsInWFProcess" VisibleIndex="0" Visible="false" />   
                 <dx:GridViewDataTextColumn FieldName="ID" VisibleIndex="1" Visible="false" /> 
                    <dx:GridViewDataTextColumn Caption="#" VisibleIndex="2" Width="60PX">
                        <DataItemTemplate>
                              <a href="/Pages/print.aspx?act=SILTL&objId=<%#Eval("ID") %>" target="_blank">
                               <img src="/images/admin/find.gif" alt="" />
                           </a>                  
                        </DataItemTemplate>
                    </dx:GridViewDataTextColumn> 

                <dx:GridViewDataTextColumn FieldName="rate" VisibleIndex="2" Caption="rate" />
                <dx:GridViewDataTextColumn FieldName="is_deleted" VisibleIndex="3" Caption="is_deleted" />
                <dx:GridViewDataTextColumn FieldName="id_product" VisibleIndex="4" Caption="id_product" />
                <dx:GridViewDataTextColumn FieldName="id" VisibleIndex="5" Caption="id" />
                <dx:GridViewDataTextColumn FieldName="name_of_fee" VisibleIndex="6" Caption="name_of_fee" />
                <dx:GridViewDataTextColumn FieldName="min" VisibleIndex="7" Caption="min" />
                <dx:GridViewDataTextColumn FieldName="max" VisibleIndex="8" Caption="max" />
                <dx:GridViewDataTextColumn FieldName="value" VisibleIndex="9" Caption="value" />
                <dx:GridViewDataTextColumn FieldName="cycle_id" VisibleIndex="10" Caption="cycle_id" />
            </Columns>                  
                  <SettingsBehavior AllowGroup="true" AutoExpandAllGroups="true" />         
            <SettingsPager PageSize="15"></SettingsPager>         
            <Settings ShowFilterRow="true" AutoFilterCondition="Contains"  />     
        </dx:ASPxGridView>

<asp:SqlDataSource ID="SQLDataSource" ConnectionString="<%$ ConnectionStrings:PortalConnectionString %>" runat="server" 
    SelectCommand="B_SIL_TL_SelectAll2" SelectCommandType="StoredProcedure">
    <SelectParameters>
        <asp:Parameter Name="type" Type="String" DefaultValue="1" />
    </SelectParameters>
</asp:SqlDataSource>
     
     
   <dx:ASPxPopupControl ID="popupControl" runat="server" ClientInstanceName="popupControl" 
       CloseAction="CloseButton" Height="600px" Modal="True" Width="1000px" 
       PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" HeaderText="Tài khoản tiền">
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