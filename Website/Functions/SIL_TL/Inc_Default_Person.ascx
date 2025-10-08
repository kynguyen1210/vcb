<%@ Control Language="VB" AutoEventWireup="false" Inherits="SV.Portal.UI.Modules.SIL_TL.List_Person,SV.Portal.UI.Modules" %>
<%@ Register Assembly="DevExpress.XtraCharts.v16.1.Web, Version=16.1.2.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.XtraCharts.Web" TagPrefix="dx" %>
<%@ Register assembly="DevExpress.Web.v16.1, Version=16.1.2.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" namespace="DevExpress.Web" tagprefix="dx" %>
<%@ Register assembly="DevExpress.XtraCharts.v16.1, Version=16.1.2.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" namespace="DevExpress.XtraCharts" tagprefix="cc1" %>

<div style="margin:0px auto;">
      <dx:ASPxGridView runat="server" AutoGenerateColumns="False" 
             Width="100%" ID="grid" OnCustomCallback="grid_CustomCallback" EnableRowsCache="false"           
        KeyFieldName="TabID" ClientInstanceName="grid" Styles-RowHotTrack-BackColor="Window" Styles-RowHotTrack-Cursor="pointer"
             SettingsBehavior-EnableRowHotTrack="true" PreviewFieldName="Remark" Theme="DevEx" Font-Names="Arial" Font-Size="12px">    
            <Columns>
                 <dx:GridViewDataTextColumn FieldName="IsInWFProcess" VisibleIndex="0" Visible="false" />   
                 <dx:GridViewDataTextColumn FieldName="ID" VisibleIndex="1" Visible="false" /> 
                 <dx:GridViewDataTextColumn FieldName="BLOCK_STATUS" VisibleIndex="2" Visible="false"  />
                   <dx:GridViewDataTextColumn Caption="#" VisibleIndex="2" Width="120px">
                        <DataItemTemplate>
                              <a href="/Pages/print.aspx?act=SILTL&objId=<%#Eval("ID") %>" target="_blank">
                               <img src="/images/admin/find.gif" alt="" />
                           </a> 
                          <dx:ASPxHyperLink ID="hyperNextLink" runat="server" OnInit="hyperAssignLink_Init">                                
						 </dx:ASPxHyperLink>
                            <dx:ASPxHyperLink ID="hyperCloseAcc" runat="server" OnInit="hyperCloseAccLink_Init">                                
						 </dx:ASPxHyperLink>                           
                        </DataItemTemplate>
                    </dx:GridViewDataTextColumn> 
                    <dx:GridViewDataTextColumn FieldName="TKTYPE" VisibleIndex="2" Width="80px" />                    
                    <dx:GridViewDataTextColumn FieldName="TK" VisibleIndex="2" Caption="Tài khoản" Width="100px">
                        <DataItemTemplate>
                             <a href='#' onClick="ShowInfo('/Pages/VCB/SIL_TL_P.aspx?TabId=<%= TabId %>&ObjId=<%#Eval("ID")%>'); return false;">
                                <%#Eval("TK") %>
                            </a>
                        </DataItemTemplate>
                   </dx:GridViewDataTextColumn>  
                <dx:GridViewDataTextColumn FieldName="CFNO" VisibleIndex="6" Caption="CIF" />                        
                <dx:GridViewDataTextColumn FieldName="PRDTYP" VisibleIndex="8" Caption="Kỳ hạn" Width="150PX" />            
                 <dx:GridViewDataTextColumn FieldName="CFSNME" VisibleIndex="29" Caption="Chủ TK" width="100px" />
                 <dx:GridViewDataTextColumn FieldName="ADDRESS" VisibleIndex="29" Caption="Địa chỉ" width="100px" />               
                <dx:GridViewDataTextColumn FieldName="DOCID" VisibleIndex="29" Caption="Số CCCD" />
                <dx:GridViewDataTextColumn FieldName="DOCTYPE" VisibleIndex="29" Caption="Loại" />
                 <dx:GridViewDataTextColumn FieldName="Value" VisibleIndex="29" Caption="Giá trị " />
                <dx:GridViewDataTextColumn FieldName="STATUS" VisibleIndex="29" Caption="Trạng thái" />
 		
            </Columns>                  
                  <SettingsBehavior AllowGroup="true" AutoExpandAllGroups="true" />         
            <SettingsPager PageSize="15"></SettingsPager>         
            <Settings ShowFilterRow="true" AutoFilterCondition="Contains"  />     
        </dx:ASPxGridView>


     
   <dx:ASPxPopupControl ID="popupControl" runat="server" ClientInstanceName="popupControl" 
       CloseAction="CloseButton" Height="600px" Modal="True" Width="1000px" 
       PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" HeaderText="Tài khoản tiền">
			<ContentCollection>
				<dx:PopupControlContentControl runat="server">                    
				</dx:PopupControlContentControl>
			</ContentCollection>     
		</dx:ASPxPopupControl>
     <dx:ASPxPopupControl ID="popupCloseAcc" runat="server" ClientInstanceName="popupCloseAcc" 
       CloseAction="CloseButton" Height="300px" Modal="True" Width="400px" 
       PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" HeaderText="Close/Re Open Account">
			<ContentCollection>
				<dx:PopupControlContentControl runat="server">                    
				</dx:PopupControlContentControl>
			</ContentCollection>     
		</dx:ASPxPopupControl>
</div>
<script type="text/javascript">    
    function ShowInfo(contentUrl) {
        popupControl.SetContentUrl(contentUrl);
        popupControl.Show();
    }
    function ShowCloseAcc(contentUrl) {
        popupCloseAcc.SetContentUrl(contentUrl);
        popupCloseAcc.Show();
    }
    function Refresh() {
        grid.PerformCallback();
        popupControl.Hide();
        popupCloseAcc.Hide();
    }
</script>