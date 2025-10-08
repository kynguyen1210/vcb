<%@ Control Language="VB" AutoEventWireup="false" Inherits="SV.Portal.UI.Modules.TRANFER.Inc_Default,SV.Portal.UI.Modules" %>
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
                            <a href='#' onClick="ShowInfo('/Pages/VCB/SIL_TRANFER.aspx?TabId=<%= TabId %>&ObjId=<%#Eval("ID")%>'); return false;">
                                <%#Eval("SCT") %>
                            </a>
                        </DataItemTemplate>
                    </dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="NT4" VisibleIndex="2" Caption="Loại tiền" />                   
                    <dx:GridViewDataDateColumn FieldName="CTDATE" VisibleIndex="4" Caption="Ngày chứng từ" PropertiesDateEdit-DisplayFormatString="dd/MM/yyyy"  />
                    <dx:GridViewDataTextColumn FieldName="ACC_TYPE" VisibleIndex="5" Caption="Loại tài khoản" />
                    <dx:GridViewDataTextColumn FieldName="CUST_ACC" VisibleIndex="6" Caption="Tài khoản" />
                    <dx:GridViewDataTextColumn FieldName="CFINO" VisibleIndex="7" Caption="Khách hàng" />
                    <dx:GridViewDataTextColumn FieldName="AMT_PAID_TO_CUST" VisibleIndex="8" Caption="Số tiền" />                            
                    <dx:GridViewDataTextColumn FieldName="DESCIPTION" VisibleIndex="17" Caption="Diễn giải" Width="200px" />
                    <dx:GridViewDataTextColumn FieldName="TRANS_STATUS" VisibleIndex="18" Caption="Trạng thái" />                
            </Columns>
            <Settings ShowFilterRow="true" AutoFilterCondition="Contains" />
            <SettingsPager PageSize="10"></SettingsPager> 
        </dx:ASPxGridView>
     <dx:ASPxPopupControl ID="popupControl" runat="server" ClientInstanceName="popupControl" 
       CloseAction="CloseButton" Height="500px" Modal="True" Width="800px"  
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