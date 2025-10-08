<%@ Control Language="VB" AutoEventWireup="false" Inherits="SV.Portal.UI.Modules.TRANFER_MULTICURR.Inc_Default,SV.Portal.UI.Modules" %>
<%@ Register Assembly="DevExpress.XtraCharts.v16.1.Web, Version=16.1.2.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.XtraCharts.Web" TagPrefix="dx" %>
<%@ Register assembly="DevExpress.Web.v16.1, Version=16.1.2.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" namespace="DevExpress.Web" tagprefix="dx" %>
<%@ Register assembly="DevExpress.XtraCharts.v16.1, Version=16.1.2.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" namespace="DevExpress.XtraCharts" tagprefix="cc1" %>


            <dx:ASPxGridView runat="server" AutoGenerateColumns="False" Width="100%" ID="grid" EnableRowsCache="false" 
        KeyFieldName="ID" ClientInstanceName="grid" Font-Names="Arial" Font-Size="12px" PreviewFieldName="Remark" Theme="DevEx">          
            <Columns>
                      <dx:GridViewDataTextColumn FieldName="IsInWFProcess" VisibleIndex="2" Visible="false" />   
                    <dx:GridViewDataTextColumn Width="40px" Caption="#">
                        <DataItemTemplate>
                             <a href="/Pages/print.aspx?act=EXCHANGEN&objId=<%#Eval("ID") %>" target="_blank">
                               <img src="/images/print.gif" alt="" />
                         </a>
                          <dx:ASPxHyperLink ID="hyperNextLink" runat="server" OnInit="hyperAssignLink_Init">                                
							</dx:ASPxHyperLink>                           
                        </DataItemTemplate>
                    </dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="SCT" VisibleIndex="1" Caption="Số chứng từ" Width="120px">
                        <DataItemTemplate>
                            <a href='#' onClick="ShowInfo('/Pages/VCB/SIL_TRANFER_MULTI_CURR.aspx?TabId=<%= TabId %>&ObjId=<%#Eval("ID")%>'); return false;">
                                <%#Eval("SCT") %>
                            </a>
                        </DataItemTemplate>
                    </dx:GridViewDataTextColumn> 
                    <dx:GridViewDataTextColumn FieldName="NCT" VisibleIndex="4" Caption="Ngày chứng từ" PropertiesTextEdit-DisplayFormatString="dd/MM/yyyy" />
                    <dx:GridViewDataTextColumn FieldName="CFNAME" VisibleIndex="5" Caption="Khách hàng" />
                    <dx:GridViewDataTextColumn FieldName="ADDRESS" VisibleIndex="6" Caption="Địa chỉ" />                   
                    <dx:GridViewDataTextColumn FieldName="DEBIT_ACC" VisibleIndex="10" Caption="TK Debit" PropertiesTextEdit-DisplayFormatString="n2" />
                    <dx:GridViewDataTextColumn FieldName="DEBIT_AMOUNT" VisibleIndex="11" Caption="Lượng Debit" />
                    <dx:GridViewDataTextColumn FieldName="DEBIT_CURR" VisibleIndex="11" Caption="Tiền" />
                    <dx:GridViewDataTextColumn FieldName="DESCRIPTION" VisibleIndex="12" Caption="Diễn giải" />                 
                    <dx:GridViewDataTextColumn FieldName="CREDIT_ACC" VisibleIndex="14" Caption="TK Credit" />                   
                    <dx:GridViewDataTextColumn FieldName="STATUS" VisibleIndex="16" Caption="Trạng thái" />
            </Columns>
            <Settings ShowFilterRow="true" AutoFilterCondition="Contains" />
            <SettingsPager PageSize="10"></SettingsPager> 
        </dx:ASPxGridView>
   <dx:ASPxPopupControl ID="popupControl" runat="server" ClientInstanceName="popupControl" 
       CloseAction="CloseButton" Height="800px" Modal="True" Width="1000px" 
       PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" HeaderText="">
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
