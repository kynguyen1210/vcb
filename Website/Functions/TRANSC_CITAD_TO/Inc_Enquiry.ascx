<%@ Control Language="VB" AutoEventWireup="false" Inherits="SV.Portal.UI.Modules.TRANSC_CITAD_TO.Inc_Enquiry,SV.Portal.UI.Modules" %>
<%@ Register Assembly="DevExpress.XtraCharts.v16.1.Web, Version=16.1.2.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.XtraCharts.Web" TagPrefix="dx" %>
<%@ Register assembly="DevExpress.Web.v16.1, Version=16.1.2.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" namespace="DevExpress.Web" tagprefix="dx" %>
<%@ Register assembly="DevExpress.XtraCharts.v16.1, Version=16.1.2.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" namespace="DevExpress.XtraCharts" tagprefix="cc1" %>

<center>
    <table width="600px">
        <tr>
            <td>
                Transaction date from
            </td>
            <td>
                <dx:ASPxDateEdit runat="server" ID="txtDateFrom"></dx:ASPxDateEdit>
            </td>
            <td>
              Transaction date to
            </td>
            <td>
                <dx:ASPxDateEdit runat="server" ID="txtDateTo"></dx:ASPxDateEdit>
            </td>
        </tr>
         <tr>
            <td>
                <%=lbID_NO %>
            </td>
            <td>
                <asp:TextBox runat="server" ID="txtID_NO"></asp:TextBox>
            </td>
            <td>
                <%=lbREF_NO %>
            </td>
            <td>
                <asp:TextBox runat="server" ID="txtSCT"></asp:TextBox>
            </td>
        </tr>
        
        <tr>
            <td>
               
            </td>
            <td>
                
            </td>
            <td>
               
            </td>
            <td>
                <asp:Button runat="server" ID="btnSearch" Text="Search" OnClick="btnSearch_Click" />
            </td>
        </tr>
    </table>
</center>

            <dx:ASPxGridView runat="server" AutoGenerateColumns="False" Width="100%" ID="grid" EnableRowsCache="false" 
        KeyFieldName="ID" ClientInstanceName="grid" Font-Names="Arial" Font-Size="12px" PreviewFieldName="Remark" Theme="DevEx">          
            <Columns>
                    <dx:GridViewDataTextColumn FieldName="IsInWFProcess" VisibleIndex="2" Visible="false" />   
                    <dx:GridViewDataTextColumn Width="80px" Caption="Workflow">
                        <DataItemTemplate>                                 
                          <dx:ASPxHyperLink ID="hyperNextLink" runat="server" OnInit="hyperAssignLink_Init">                                
							</dx:ASPxHyperLink>                           
                        </DataItemTemplate>
                    </dx:GridViewDataTextColumn>                    
                    <dx:GridViewDataTextColumn FieldName="SCT" VisibleIndex="2" Caption="SCT" Width="120px">
                        <DataItemTemplate>                       
                              <a href='#' onClick="ShowInfo('/Pages/VCB/TRANSC_CITADTO1.aspx?TabId=<%= TabId %>&ObjId=<%#Eval("ID")%>'); return false;">
                                <%#Eval("SCT") %>
                            </a>
                        </DataItemTemplate>
                    </dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="REF_NO" VisibleIndex="2" Caption="Ref No" />
                    <dx:GridViewDataTextColumn FieldName="CTDATE" VisibleIndex="4" Caption="Ngày" PropertiesTextEdit-DisplayFormatString="dd/MM/yyyy" />   
                    <dx:GridViewDataTextColumn FieldName="AMT_DEBIT" VisibleIndex="9" Caption="Lượng tiền" PropertiesTextEdit-DisplayFormatString="{0:n}" />
                    <dx:GridViewDataTextColumn FieldName="NT4_DEBIT" VisibleIndex="7" Caption="Loại tiền" />
                    <dx:GridViewDataTextColumn FieldName="PAYER_NAME" VisibleIndex="14" Caption="Payer" />
                    <dx:GridViewDataTextColumn FieldName="PAYEE_NAME" VisibleIndex="15" Caption="Payee" /> 
                    <dx:GridViewDataTextColumn FieldName="ID_NO" VisibleIndex="15" Caption="ID/PP No" />
                    
                    <dx:GridViewDataTextColumn FieldName="ISSUE_DATE" VisibleIndex="15" Caption="Isssue Date" PropertiesTextEdit-DisplayFormatString="dd/MM/yyyy" />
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