<%@ Control Language="VB" AutoEventWireup="false" Inherits="SV.Portal.UI.Modules.CT_WD.Inc_Default,SV.Portal.UI.Modules" %>
<%@ Register Assembly="DevExpress.XtraCharts.v16.1.Web, Version=16.1.2.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.XtraCharts.Web" TagPrefix="dx" %>
<%@ Register assembly="DevExpress.Web.v16.1, Version=16.1.2.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" namespace="DevExpress.Web" tagprefix="dx" %>
<%@ Register assembly="DevExpress.XtraCharts.v16.1, Version=16.1.2.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" namespace="DevExpress.XtraCharts" tagprefix="cc1" %>

<tr>
       <td>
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
                             <a href='#' onClick="ShowInfo('/Pages/VCB/SIL_CT_WD.aspx?TabId=<%= TabId %>&ObjId=<%#Eval("ID")%>'); return false;">
                                <%#Eval("SCT") %>
                            </a>
                        </DataItemTemplate>
                    </dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="DEBIT_CURR" VisibleIndex="4" Caption="DEBIT_CURR" Visible="false" />    
                    <dx:GridViewDataTextColumn FieldName="DEBIT_AMT_LCY" VisibleIndex="4" Caption="Amount" PropertiesTextEdit-DisplayFormatString="n2" />                         

                    <dx:GridViewDataTextColumn FieldName="NCT" VisibleIndex="3" Caption="Ngày chứng từ" PropertiesTextEdit-DisplayFormatString="dd/MM/yyyy" />                                      
                    <dx:GridViewDataTextColumn FieldName="DEBIT_ACC" VisibleIndex="6" Caption="TK Debit" />                    
                    <dx:GridViewDataTextColumn FieldName="CREDIT_ACC" VisibleIndex="9" Caption="TK Credit" />
                    <dx:GridViewDataTextColumn FieldName="BENIFIT_NAME" VisibleIndex="13" Caption="Người thụ hưởng" />
                    <dx:GridViewDataTextColumn FieldName="BENIFIT_ADDRESS" VisibleIndex="14" Caption="Địa chỉ" />                   
                    <dx:GridViewDataTextColumn FieldName="DESCRIPTION" VisibleIndex="22" Caption="Diễn giải" Width="250px" />
                    <dx:GridViewDataTextColumn FieldName="STATUS" VisibleIndex="23" Caption="Trạng thái" />          
            </Columns>
            <Settings ShowFilterRow="true" AutoFilterCondition="Contains" />
            <SettingsPager PageSize="10"></SettingsPager> 
        </dx:ASPxGridView>
       </td>
   </tr>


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