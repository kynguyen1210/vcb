<%@ Control Language="VB" AutoEventWireup="false" Inherits="SV.Portal.UI.Modules.LOAN_PRODUCT_LIMIT.Inc_Default,SV.Portal.UI.Modules" %>
<%@ Register Assembly="DevExpress.XtraCharts.v16.1.Web, Version=16.1.2.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.XtraCharts.Web" TagPrefix="dx" %>
<%@ Register assembly="DevExpress.Web.v16.1, Version=16.1.2.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" namespace="DevExpress.Web" tagprefix="dx" %>
<%@ Register assembly="DevExpress.XtraCharts.v16.1, Version=16.1.2.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" namespace="DevExpress.XtraCharts" tagprefix="cc1" %>


  <dx:ASPxGridView runat="server" AutoGenerateColumns="False" Width="100%" ID="grid" EnableRowsCache="false" 
        KeyFieldName="Id" ClientInstanceName="grid" Font-Names="Arial" Font-Size="12px" PreviewFieldName="Remark" Theme="DevEx">          
            <Columns>                     
                    <dx:GridViewDataTextColumn Width="40px" Caption="#">
                        <DataItemTemplate>
                          <dx:ASPxHyperLink ID="hyperNextLink" runat="server" OnInit="hyperAssignLink_Init">                                
							</dx:ASPxHyperLink>                           
                        </DataItemTemplate>
                    </dx:GridViewDataTextColumn>         
                 <dx:GridViewDataTextColumn FieldName="Code" VisibleIndex="2" Caption="Số chứng từ" Width="120px">
                        <DataItemTemplate>                       
                              <a href='#' onClick="ShowInfo('/Pages/VCB/LOAN_PRODUCT_LIMIT.aspx?TabId=<%= TabId %>&ObjId=<%#Eval("Id")%>'); return false;">
                                <%#Eval("Code") %>
                            </a>
                        </DataItemTemplate>
                    </dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="CIFNo" VisibleIndex="5" Caption="CIFNo" />
                    <dx:GridViewDataTextColumn FieldName="ProductLimitNo" VisibleIndex="6" Caption="ProductLimitNo" />
                    <dx:GridViewDataTextColumn FieldName="Product" VisibleIndex="7" Caption="Product" />
                    <dx:GridViewDataTextColumn FieldName="AvailableAmount" VisibleIndex="8" Caption="AvailableAmount" />
                    <dx:GridViewDataTextColumn FieldName="TotalOutstand" VisibleIndex="27" Caption="TotalOutstand" />
                    
            </Columns>
            <Settings ShowFilterRow="true" AutoFilterCondition="Contains" />
            <SettingsPager PageSize="10"></SettingsPager> 
        </dx:ASPxGridView>     
  
  <dx:ASPxPopupControl ID="popupControl" runat="server" ClientInstanceName="popupControl" 
       CloseAction="CloseButton" Height="650px" Modal="True" Width="1000px" 
       PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" HeaderText="Product Limit">
			<ContentCollection>
				<dx:PopupControlContentControl runat="server">                    
				</dx:PopupControlContentControl>
			</ContentCollection>
		</dx:ASPxPopupControl>
                            
<script> 
    function ShowInfo(contentUrl) {
        popupControl.SetContentUrl(contentUrl);
        popupControl.Show();
    }   
    function Refresh() {
        grid.PerformCallback();
        popupControl.Hide();    
    } 
   
</script>






 
