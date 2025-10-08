<%@ Control Language="VB" AutoEventWireup="false" Inherits="SV.Portal.UI.Modules.FEE_ACC.Inc_Default,SV.Portal.UI.Modules" %>
<%@ Register Assembly="DevExpress.XtraCharts.v16.1.Web, Version=16.1.2.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.XtraCharts.Web" TagPrefix="dx" %>
<%@ Register assembly="DevExpress.Web.v16.1, Version=16.1.2.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" namespace="DevExpress.Web" tagprefix="dx" %>
<%@ Register assembly="DevExpress.XtraCharts.v16.1, Version=16.1.2.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" namespace="DevExpress.XtraCharts" tagprefix="cc1" %>
  <tr>
       <td>
            <dx:ASPxGridView runat="server" AutoGenerateColumns="False" Width="100%" ID="grid" EnableRowsCache="false" 
        KeyFieldName="ID" ClientInstanceName="grid" Font-Names="Arial" Font-Size="12px" PreviewFieldName="Remark" Theme="DevEx">          
            <Columns>
                     <dx:GridViewDataTextColumn FieldName="IsInWFProcess" VisibleIndex="2" Visible="false" />   
                    <dx:GridViewDataTextColumn Width="100px" Caption="#">
                        <DataItemTemplate>
                         <a href="/Pages/print.aspx?act=FEE_ACC&objId=<%#Eval("ID") %>" target="_blank">
                               <img src="/images/print.gif" alt="" />
                         </a>
                          <dx:ASPxHyperLink ID="hyperNextLink" runat="server" OnInit="hyperAssignLink_Init">                                
							</dx:ASPxHyperLink>                           
                        </DataItemTemplate>
                    </dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="SCT" VisibleIndex="1" Caption="Số chứng từ" Width="120px">
                        <DataItemTemplate>
                            <a href='#' onClick="ShowInfo('/Pages/VCB/SIL_FEE_ACC.aspx?TabId=<%= TabId %>&ObjId=<%#Eval("ID")%>'); return false;">
                                <%#Eval("SCT") %>
                            </a>
                        </DataItemTemplate>
                    </dx:GridViewDataTextColumn>                                   
                    <dx:GridViewDataTextColumn FieldName="CFINO" VisibleIndex="4" Caption="Khách" />             
                    <dx:GridViewDataTextColumn FieldName="CUST_ACC" VisibleIndex="5" Caption="Tài khoản" />                   
                    <dx:GridViewDataTextColumn FieldName="ChrgAmt_LCY" VisibleIndex="8" Caption="ChrgAmt_LCY" PropertiesTextEdit-DisplayFormatString="n2" />
                    <dx:GridViewDataTextColumn FieldName="ChrgAmt_FCY" VisibleIndex="9" Caption="ChrgAmt_FCY" PropertiesTextEdit-DisplayFormatString="n2" />  
                  <dx:GridViewDataTextColumn FieldName="CURR" VisibleIndex="13" Caption="CURR" Visible="false" /> 
                <dx:GridViewDataTextColumn FieldName="BPCODE" VisibleIndex="13" Caption="Total" PropertiesTextEdit-DisplayFormatString="n2" />
                    <dx:GridViewDataTextColumn FieldName="DESCRIPTION" VisibleIndex="17" Caption="Diễn giải" Width="300PX" />
                    <dx:GridViewDataTextColumn FieldName="STATUS" VisibleIndex="18" Caption="Trạng thái" />
                   
            </Columns>
            <Settings ShowFilterRow="true" AutoFilterCondition="Contains" />
            <SettingsPager PageSize="10"></SettingsPager> 
        </dx:ASPxGridView>
       </td>
   </tr>


  <dx:ASPxPopupControl ID="popupControl" runat="server" ClientInstanceName="popupControl" 
       CloseAction="CloseButton" Height="600px" Modal="True" Width="1000px"  
       PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" HeaderText="Thu phí từ tài khoản">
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
