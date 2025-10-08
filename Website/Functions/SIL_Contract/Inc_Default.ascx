<%@ Control Language="VB" AutoEventWireup="false" Inherits="SV.Portal.UI.Modules.SIL_Contract.Inc_Default,SV.Portal.UI.Modules" %>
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
                              <a href="/Pages/print.aspx?act=CONTRACT&objId=<%#Eval("ID") %>" target="_blank">
                               <img src="/images/admin/find.gif" alt="" />
                           </a> 
                          <dx:ASPxHyperLink ID="hyperNextLink" runat="server" OnInit="hyperAssignLink_Init">                                
						 </dx:ASPxHyperLink>
                                                   
                        </DataItemTemplate>
                    </dx:GridViewDataTextColumn> 
                    <dx:GridViewDataTextColumn FieldName="Code" VisibleIndex="2" Caption="Mã hợp đồng" />                    
                    <dx:GridViewDataTextColumn FieldName="Name" VisibleIndex="2" Caption="Tên hợp đồng" Width="200px">
                        <DataItemTemplate>
                             <a href='#' onClick="ShowInfo('/Pages/VCB/SIL_CONTRACT.aspx?TabId=<%= TabId %>&ObjId=<%#Eval("ID")%>'); return false;">
                                <%#Eval("Name") %>
                            </a>
                        </DataItemTemplate>
                   </dx:GridViewDataTextColumn>  
                <dx:GridViewDataTextColumn FieldName="Purpose" VisibleIndex="6" Caption="Mục đích" width="200px" />                        
                <dx:GridViewDataTextColumn FieldName="CIF" VisibleIndex="8" Caption="Mã khách hàng" Width="80px" />
                <dx:GridViewDataTextColumn FieldName="Rate" VisibleIndex="28" Caption="Lãi suất(%)" Width="50px" />
                 <dx:GridViewDataTextColumn FieldName="Amount" VisibleIndex="29" Caption="Hạn mức" width="100px" PropertiesTextEdit-DisplayFormatString="n" />
                <dx:GridViewDataDateColumn FieldName="ContractDate" VisibleIndex="29" Caption="Ngày hợp đồng" width="100px" PropertiesDateEdit-DisplayFormatString="dd/mm/yyyy" />               
                 <dx:GridViewDataTextColumn FieldName="Release" VisibleIndex="29" Caption="Đã giải ngân" PropertiesTextEdit-DisplayFormatString="n" /> 	
                 <dx:GridViewDataTextColumn FieldName="Status" VisibleIndex="29" Caption="Trạng thái" /> 		
            </Columns>                  
                  <SettingsBehavior AllowGroup="true" AutoExpandAllGroups="true" />         
            <SettingsPager PageSize="15"></SettingsPager>         
            <Settings ShowFilterRow="true" AutoFilterCondition="Contains"  />     
        </dx:ASPxGridView>

<asp:SqlDataSource ID="SQLDataSource" ConnectionString="<%$ ConnectionStrings:PortalConnectionString %>" runat="server" 
    SelectCommand="B_SIL_Contract_SelectAll" SelectCommandType="StoredProcedure">   
</asp:SqlDataSource>
     
     
   <dx:ASPxPopupControl ID="popupControl" runat="server" ClientInstanceName="popupControl" 
       CloseAction="CloseButton" Height="600px" Modal="True" Width="1000px" 
       PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" HeaderText="Hợp đồng vay">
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