<%@ Control Language="VB" AutoEventWireup="false" Inherits="SV.Portal.UI.Modules.CHEQUE_LOCK.Inc_Default,SV.Portal.UI.Modules" %>
<%@ Register Assembly="DevExpress.XtraCharts.v16.1.Web, Version=16.1.2.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.XtraCharts.Web" TagPrefix="dx" %>
<%@ Register assembly="DevExpress.Web.v16.1, Version=16.1.2.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" namespace="DevExpress.Web" tagprefix="dx" %>
<%@ Register assembly="DevExpress.XtraCharts.v16.1, Version=16.1.2.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" namespace="DevExpress.XtraCharts" tagprefix="cc1" %>


            <dx:ASPxGridView runat="server" AutoGenerateColumns="False" Width="100%" ID="grid" EnableRowsCache="false" 
        KeyFieldName="ID" ClientInstanceName="grid" Font-Names="Arial" Font-Size="12px" PreviewFieldName="Remark" Theme="DevEx">          
            <Columns>
                     <dx:GridViewDataTextColumn FieldName="IsInWFProcess" VisibleIndex="2" Visible="false" />   
                    <dx:GridViewDataTextColumn Width="40px" Caption="Quy trình">
                        <DataItemTemplate>
                          <dx:ASPxHyperLink ID="hyperNextLink" runat="server" OnInit="hyperAssignLink_Init">                                
							</dx:ASPxHyperLink>                           
                        </DataItemTemplate>
                    </dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="SCT" VisibleIndex="1" Caption="Số chứng từ" Width="120px">
                        <DataItemTemplate>
                           <a href='#' onClick="ShowInfo('/Pages/VCB/SIL_CHEQUE_LOCK.aspx?TabId=<%= TabId %>&ObjId=<%#Eval("ID")%>'); return false;">
                                <%#Eval("SCT") %>
                            </a>
                        </DataItemTemplate>
                    </dx:GridViewDataTextColumn>                 
                    <dx:GridViewDataTextColumn FieldName="NCT" VisibleIndex="3" Caption="Ngày chứng từ" PropertiesTextEdit-DisplayFormatString="dd/MM/yyyy" />
                    <dx:GridViewDataTextColumn FieldName="CFINO" VisibleIndex="4" Caption="Khách hàng" />
                    <dx:GridViewDataTextColumn FieldName="CUST_ACC" VisibleIndex="5" Caption="Tài khoản" />                    
                    <dx:GridViewDataTextColumn FieldName="REASON_LOCK" VisibleIndex="7" Caption="Lý do khóa" />
                    <dx:GridViewDataTextColumn FieldName="FROM_SERIAL" VisibleIndex="8" Caption="Từ" />
                    <dx:GridViewDataTextColumn FieldName="TO_SERIAL" VisibleIndex="9" Caption="Tới" />
                   <dx:GridViewDataTextColumn FieldName="CURR" VisibleIndex="7" Caption="Ngoại tệ" Visible="false" />
                 <dx:GridViewDataTextColumn FieldName="AMOUNT_TO" VisibleIndex="7" Caption="Tới" Visible="false" />                   
                    <dx:GridViewDataTextColumn FieldName="STATUS" VisibleIndex="16" Caption="Trạng thái" />
                           
            </Columns>
            <Settings ShowFilterRow="true" AutoFilterCondition="Contains" />
            <SettingsPager PageSize="10"></SettingsPager> 
        </dx:ASPxGridView>
    <dx:ASPxPopupControl ID="popupControl" runat="server" ClientInstanceName="popupControl" 
       CloseAction="CloseButton" Height="600px" Modal="True" Width="1000px" 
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