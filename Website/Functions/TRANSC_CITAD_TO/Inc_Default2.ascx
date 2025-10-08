<%@ Control Language="VB" AutoEventWireup="false" Inherits="SV.Portal.UI.Modules.TRANSC_CITAD_TO.Inc_List,SV.Portal.UI.Modules" %>
<%@ Register Assembly="DevExpress.XtraCharts.v16.1.Web, Version=16.1.2.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.XtraCharts.Web" TagPrefix="dx" %>
<%@ Register assembly="DevExpress.Web.v16.1, Version=16.1.2.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" namespace="DevExpress.Web" tagprefix="dx" %>
<%@ Register assembly="DevExpress.XtraCharts.v16.1, Version=16.1.2.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" namespace="DevExpress.XtraCharts" tagprefix="cc1" %>

            <dx:ASPxGridView runat="server" AutoGenerateColumns="False" Width="100%" ID="grid" EnableRowsCache="false" 
        KeyFieldName="ID" ClientInstanceName="grid" Font-Names="Arial" Font-Size="12px" PreviewFieldName="Remark" Theme="DevEx">          
            <Columns>
                    <dx:GridViewDataTextColumn FieldName="IsInWFProcess" VisibleIndex="2" Visible="false" />   
                    <dx:GridViewDataTextColumn Width="80px" Caption="Workflow">
                        <DataItemTemplate>
                                  <a href="/Pages/print.aspx?act=TRANSCCITAD2&objId=<%#Eval("ID") %>" target="_blank">
                               <img src="/images/admin/find.gif" alt="" />
                           </a> 
                          <dx:ASPxHyperLink ID="hyperNextLink" runat="server" OnInit="hyperAssignLink_Init">                                
							</dx:ASPxHyperLink>                           
                        </DataItemTemplate>
                    </dx:GridViewDataTextColumn>                    
                    <dx:GridViewDataTextColumn FieldName="SCT" VisibleIndex="2" Caption="SCT" Width="120px">
                        <DataItemTemplate>                       
                              <a href='#' onClick="ShowInfo('/Pages/VCB/TRANSC_CITAD2.aspx?TabId=<%= TabId %>&ObjId=<%#Eval("ID")%>'); return false;">
                                <%#Eval("SCT") %>
                            </a>
                        </DataItemTemplate>
                    </dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="CTDATE" VisibleIndex="4" Caption="Ngày" PropertiesTextEdit-DisplayFormatString="dd/MM/yyyy" />                   
                    <dx:GridViewDataTextColumn FieldName="ACC_DEBIT" VisibleIndex="6" Caption="TK Debit" />
                    <dx:GridViewDataTextColumn FieldName="CFINO_DEBIT" VisibleIndex="7" Caption="CIF Debit" />                   
                    <dx:GridViewDataTextColumn FieldName="AMT_DEBIT" VisibleIndex="9" Caption="Lượng tiền" PropertiesTextEdit-DisplayFormatString="{0:n}" />
                    <dx:GridViewDataTextColumn FieldName="NT4_DEBIT" VisibleIndex="7" Caption="Loại tiền" />
                    <dx:GridViewDataTextColumn FieldName="CUST_ACC_CREDIT" VisibleIndex="14" Caption="TK Credit" />
                   <%-- <dx:GridViewDataTextColumn FieldName="CFINO_CREDIT" VisibleIndex="15" Caption="CIF Credit" /> --%>
                    <dx:GridViewDataTextColumn FieldName="DESCIPTION" VisibleIndex="19" Caption="Diễn giải" />
                    <dx:GridViewDataTextColumn FieldName="TRANS_STATUS" VisibleIndex="20" Caption="Trạng thái" />             
            </Columns>
            <Settings ShowFilterRow="true" AutoFilterCondition="Contains" />
            <SettingsPager PageSize="15"></SettingsPager> 
        </dx:ASPxGridView>

  <dx:ASPxPopupControl ID="popupControl" runat="server" ClientInstanceName="popupControl" 
       CloseAction="CloseButton" Height="700px" Modal="True" Width="1000px" 
       PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" HeaderText="Chuyển khoản">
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