<%@ Control Language="VB" AutoEventWireup="false" Inherits="SV.Portal.UI.Modules.CHEQUE_TRANFER.Inc_Default,SV.Portal.UI.Modules" %>
<%@ Register Assembly="DevExpress.XtraCharts.v16.1.Web, Version=16.1.2.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.XtraCharts.Web" TagPrefix="dx" %>
<%@ Register assembly="DevExpress.Web.v16.1, Version=16.1.2.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" namespace="DevExpress.Web" tagprefix="dx" %>
<%@ Register assembly="DevExpress.XtraCharts.v16.1, Version=16.1.2.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" namespace="DevExpress.XtraCharts" tagprefix="cc1" %>


            <dx:ASPxGridView runat="server" AutoGenerateColumns="False" Width="100%" ID="grid" EnableRowsCache="false" 
        KeyFieldName="ID" ClientInstanceName="grid" Font-Names="Arial" Font-Size="12px" PreviewFieldName="Remark" Theme="DevEx">          
            <Columns>
                     <dx:GridViewDataTextColumn FieldName="IsInWFProcess" VisibleIndex="2" Visible="false" />   
                    <dx:GridViewDataTextColumn Width="40px" Caption="Workflow">
                        <DataItemTemplate>
                          <dx:ASPxHyperLink ID="hyperNextLink" runat="server" OnInit="hyperAssignLink_Init">                                
							</dx:ASPxHyperLink>                           
                        </DataItemTemplate>
                    </dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="SCT" VisibleIndex="1" Caption="Số chứng từ" Width="120px">
                        <DataItemTemplate>
                            <a href='#' onClick="ShowInfo('/Pages/VCB/SIL_CHEQUE_TRANFER.aspx?TabId=<%= TabId %>&ObjId=<%#Eval("ID")%>'); return false;">
                                <%#Eval("SCT") %>
                            </a>
                        </DataItemTemplate>
                    </dx:GridViewDataTextColumn>               
                <dx:GridViewDataTextColumn FieldName="DEBIT_CFINO" VisibleIndex="4" Caption="DEBIT CIF" />                
                <dx:GridViewDataTextColumn FieldName="DEBIT_ACC" VisibleIndex="6" Caption="Tài khoản" />
                <dx:GridViewDataTextColumn FieldName="DEBIT_CURR" VisibleIndex="6" Caption="Currency" />
                <dx:GridViewDataTextColumn FieldName="DEBIT_AMOUNT" VisibleIndex="7" Caption="Lượng tiền" PropertiesTextEdit-DisplayFormatString="n2" />
               <%-- <dx:GridViewDataTextColumn FieldName="CHEQUE_TYPE" VisibleIndex="8" Caption="Loại Séc" />--%>
               <%-- <dx:GridViewDataTextColumn FieldName="CHEQUE_NO" VisibleIndex="9" Caption="Số" />     --%>          
                <dx:GridViewDataTextColumn FieldName="NEW_CUST_BLAN" VisibleIndex="11" Caption="Số dư mới" PropertiesTextEdit-DisplayFormatString="n2" />
                <dx:GridViewDataTextColumn FieldName="CREDIT_CFINO" VisibleIndex="12" Caption="CREDIT CFI" />               
                <dx:GridViewDataTextColumn FieldName="CREDIT_ACC" VisibleIndex="14" Caption="Tài khoản" />               
                <dx:GridViewDataTextColumn FieldName="DESCIPTION" VisibleIndex="20" Caption="Diễn giải" />
                <dx:GridViewDataTextColumn FieldName="STATUS" VisibleIndex="20" Caption="Status" />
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