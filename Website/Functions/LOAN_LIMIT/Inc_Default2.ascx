<%@ Control Language="VB" AutoEventWireup="false" Inherits="SV.Portal.UI.Modules.LOAN_LIMIT.Inc_Default,SV.Portal.UI.Modules" %>
<%@ Register Assembly="DevExpress.XtraCharts.v16.1.Web, Version=16.1.2.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.XtraCharts.Web" TagPrefix="dx" %>
<%@ Register assembly="DevExpress.Web.v16.1, Version=16.1.2.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" namespace="DevExpress.Web" tagprefix="dx" %>
<%@ Register assembly="DevExpress.XtraCharts.v16.1, Version=16.1.2.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" namespace="DevExpress.XtraCharts" tagprefix="cc1" %>


  <dx:ASPxGridView runat="server" AutoGenerateColumns="False" Width="100%" ID="grid" EnableRowsCache="false" 
        KeyFieldName="Id" ClientInstanceName="grid" Font-Names="Arial" Font-Size="12px" PreviewFieldName="Remark" Theme="DevEx">          
            <Columns>                   
                    <dx:GridViewDataTextColumn Width="40px" Caption="#">
                        <DataItemTemplate>
                          <dx:ASPxHyperLink ID="hyperNextLink" runat="server" OnInit="hyperAssignLink_Init">                                
							</dx:ASPxHyperLink>                           
                        </DataItemTemplate>
                    </dx:GridViewDataTextColumn>         
                 <dx:GridViewDataTextColumn FieldName="Code" VisibleIndex="2" Caption="Code" Width="290px">
                        <DataItemTemplate>                       
                              <a href='#' onClick="ShowInfo('/Pages/VCB/LOAN_LIMIT2.aspx?TabId=<%= TabId %>&ObjId=<%#Eval("Id")%>'); return false;">
                                <%#Eval("Code") %>
                            </a>
                        </DataItemTemplate>
                    </dx:GridViewDataTextColumn>                 
                    <dx:GridViewDataTextColumn FieldName="CIFNo" VisibleIndex="2" Caption="CIFNo" />
                    <dx:GridViewDataTextColumn FieldName="ApplicantName" VisibleIndex="3" Caption="ApplicantName" Width="200px" />                       
                    <dx:GridViewDataTextColumn FieldName="Curr" VisibleIndex="10" Caption="Curr" />                  
                    <dx:GridViewDataTextColumn FieldName="AppliedDate" VisibleIndex="12" Caption="AppliedDate" PropertiesTextEdit-DisplayFormatString="dd/MM/yyyy" />
                    <dx:GridViewDataTextColumn FieldName="ApprovedDate" VisibleIndex="13" Caption="ApprovedDate" PropertiesTextEdit-DisplayFormatString="dd/MM/yyyy" />                  
                    <dx:GridViewDataTextColumn FieldName="LimitAmount" VisibleIndex="20" Caption="Limit Amount" Width="200px" PropertiesTextEdit-DisplayFormatString="n0" />                   
                    <dx:GridViewDataTextColumn FieldName="Remark" VisibleIndex="22" Caption="Remark" />
                   
            </Columns>
            <Settings ShowFilterRow="true" AutoFilterCondition="Contains" />
            <SettingsPager PageSize="10"></SettingsPager> 
        </dx:ASPxGridView>     
  
  <dx:ASPxPopupControl ID="popupControl" runat="server" ClientInstanceName="popupControl" 
       CloseAction="CloseButton" Height="650px" Modal="True" Width="1000px" 
       PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" HeaderText="Midle Limit">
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






 
