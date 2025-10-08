<%@ Control Language="VB" AutoEventWireup="false" Inherits="SV.Portal.UI.Modules.CHEQUE_ISSUE.Inc_Default,SV.Portal.UI.Modules" %>
<%@ Register Assembly="DevExpress.XtraCharts.v16.1.Web, Version=16.1.2.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.XtraCharts.Web" TagPrefix="dx" %>
<%@ Register assembly="DevExpress.Web.v16.1, Version=16.1.2.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" namespace="DevExpress.Web" tagprefix="dx" %>
<%@ Register assembly="DevExpress.XtraCharts.v16.1, Version=16.1.2.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" namespace="DevExpress.XtraCharts" tagprefix="cc1" %>

 <dx:ASPxGridView runat="server" AutoGenerateColumns="False" Width="100%" ID="grid" EnableRowsCache="false" 
        KeyFieldName="ID" ClientInstanceName="grid" Font-Names="Arial" Font-Size="12px" PreviewFieldName="Remark" Theme="DevEx">          
            <Columns>
                     <dx:GridViewDataTextColumn FieldName="IsInWFProcess" VisibleIndex="2" Visible="false" />   
     
                    <dx:GridViewDataTextColumn FieldName="CODE" VisibleIndex="1" Caption="Số chứng từ" Width="120px">
                        <DataItemTemplate>
                           <a href='#' onClick="ShowInfo('/Pages/VCB/SIL_CHEQUE_ISSUE.aspx?TabId=<%= TabId %>&ObjId=<%#Eval("ID")%>'); return false;">
                                <%#Eval("CODE") %>
                            </a>
                        </DataItemTemplate>
                    </dx:GridViewDataTextColumn>                  
                    <dx:GridViewDataTextColumn FieldName="CFINO" VisibleIndex="3" Caption="Khách hàng" />
                    <dx:GridViewDataTextColumn FieldName="TELLER_ID" VisibleIndex="4" Caption="Nhân viên" Visible="false" />
                   
                   <%-- <dx:GridViewDataTextColumn FieldName="NT4" VisibleIndex="6" Caption="Loại tiền" />--%>
                    <dx:GridViewDataDateColumn FieldName="ISSUE_DATE" VisibleIndex="7" Caption="Ngày phát hành" PropertiesDateEdit-DisplayFormatString="dd/MM/yyyy"  />
                    <dx:GridViewDataTextColumn FieldName="QTY" VisibleIndex="8" Caption="SL" />
                    <dx:GridViewDataTextColumn FieldName="START_NO" VisibleIndex="9" Caption="Số bắt đầu" />
                    <dx:GridViewDataTextColumn FieldName="EndNo" VisibleIndex="9" Caption="Số kết thúc" />
                <dx:GridViewDataTextColumn FieldName="Code2" VisibleIndex="10" Caption="Type" />  
                 <dx:GridViewDataTextColumn FieldName="STATUS" VisibleIndex="10" Caption="Trạng thái" />                
            </Columns>
            <Settings ShowFilterRow="true" AutoFilterCondition="Contains" />
            <SettingsPager PageSize="10"></SettingsPager> 
        </dx:ASPxGridView>
<dx:ASPxPopupControl ID="popupControl" runat="server" ClientInstanceName="popupControl" 
       CloseAction="CloseButton" Height="600px" Modal="True" Width="900px" 
       PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" HeaderText="Cheuque Issue">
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