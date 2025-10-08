<%@ Control Language="VB" AutoEventWireup="false" Inherits="SV.Portal.UI.Modules.ARREAR.Inc_Default,SV.Portal.UI.Modules" %>
<%@ Register Assembly="DevExpress.XtraCharts.v16.1.Web, Version=16.1.2.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.XtraCharts.Web" TagPrefix="dx" %>
<%@ Register assembly="DevExpress.Web.v16.1, Version=16.1.2.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" namespace="DevExpress.Web" tagprefix="dx" %>
<%@ Register assembly="DevExpress.XtraCharts.v16.1, Version=16.1.2.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" namespace="DevExpress.XtraCharts" tagprefix="cc1" %>


  <dx:ASPxGridView runat="server" AutoGenerateColumns="False" Width="100%" ID="grid" EnableRowsCache="false" 
        KeyFieldName="ID" ClientInstanceName="grid" Font-Names="Arial" Font-Size="12px" PreviewFieldName="Remark" Theme="DevEx">          
            <Columns>
                       <dx:GridViewDataTextColumn FieldName="IsInWFProcess" VisibleIndex="2" Visible="false" />   
                    <dx:GridViewDataTextColumn Width="40px" Caption="#">
                        <DataItemTemplate>
                          <dx:ASPxHyperLink ID="hyperNextLink" runat="server" OnInit="hyperAssignLink_Init">                                
							</dx:ASPxHyperLink>                           
                        </DataItemTemplate>
                    </dx:GridViewDataTextColumn>         
                 <dx:GridViewDataTextColumn FieldName="SCT" VisibleIndex="2" Caption="Số chứng từ" Width="120px">
                        <DataItemTemplate>                       
                              <a href='#' onClick="ShowInfo('/Pages/VCB/SIL_ARREAR.aspx?TabId=<%= TabId %>&ObjId=<%#Eval("ID")%>'); return false;">
                                <%#Eval("SCT") %>
                            </a>
                        </DataItemTemplate>
                    </dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="CFINO" VisibleIndex="5" Caption="Khách" />
                    <dx:GridViewDataTextColumn FieldName="CATE" VisibleIndex="6" Caption="Mục" />
                    <dx:GridViewDataTextColumn FieldName="ACC_TITLE" VisibleIndex="7" Caption="Tài khoản" />
                    <dx:GridViewDataTextColumn FieldName="SHORT_TITLE" VisibleIndex="8" Caption="Ngắn gọn" />
                    <dx:GridViewDataTextColumn FieldName="DESCRIPTION" VisibleIndex="27" Caption="Diễn giải" />
                    <dx:GridViewDataTextColumn FieldName="STATUS" VisibleIndex="28" Caption="Trạng thái" />
             
            </Columns>
            <Settings ShowFilterRow="true" AutoFilterCondition="Contains" />
            <SettingsPager PageSize="10"></SettingsPager> 
        </dx:ASPxGridView>     
  
  <dx:ASPxPopupControl ID="popupControl" runat="server" ClientInstanceName="popupControl" 
       CloseAction="CloseButton" Height="700px" Modal="True" Width="1000px" 
       PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" HeaderText="Tiết kiệm tính lãi cuối kỳ">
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






 
