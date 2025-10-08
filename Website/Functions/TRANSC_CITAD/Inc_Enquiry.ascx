<%@ Control Language="VB" AutoEventWireup="false" Inherits="SV.Portal.UI.Modules.TRANSC_CITAD.Inc_Enquiry,SV.Portal.UI.Modules" %>
<%@ Register Assembly="DevExpress.XtraCharts.v16.1.Web, Version=16.1.2.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.XtraCharts.Web" TagPrefix="dx" %>
<%@ Register assembly="DevExpress.Web.v16.1, Version=16.1.2.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" namespace="DevExpress.Web" tagprefix="dx" %>
<%@ Register assembly="DevExpress.XtraCharts.v16.1, Version=16.1.2.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" namespace="DevExpress.XtraCharts" tagprefix="cc1" %>

<center>
    <table width="600px">
        <tr>
            <td>
                <%=lbDateFrom %>
            </td>
            <td>
                <dx:ASPxDateEdit runat="server" ID="txtDateFrom"></dx:ASPxDateEdit>
            </td>
            <td>
                <%=lbDateTo %>
            </td>
            <td>
                <dx:ASPxDateEdit runat="server" ID="txtDateTo"></dx:ASPxDateEdit>
            </td>
        </tr>
         <tr>
            <td>
                <%=lbTELLER_ID %>
            </td>
            <td>
                <asp:DropDownList runat="server" ID="cboTeller"></asp:DropDownList>
            </td>
            <td>
                <%=lbSequenceNo %>
            </td>
            <td>
                <asp:TextBox runat="server" ID="txtSequenceNo"></asp:TextBox>
            </td>
        </tr>
        <tr>
            <td>
                <%=lbAmountFrom %>
            </td>
            <td>
               <dx:ASPxTextBox runat="server" ID="txtAmountFrom"></dx:ASPxTextBox>
            </td>
            <td>
                <%=lbAmountto %>
            </td>
            <td>
                <dx:ASPxTextBox runat="server" ID="txtAmountTo"></dx:ASPxTextBox>
            </td>
        </tr>
        <tr>
            <td>
                <%=lbBankcode %>
            </td>
            <td>
                <asp:DropDownList runat="server" ID="cboBankCode" Width="250px"></asp:DropDownList>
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
                    <dx:GridViewDataTextColumn FieldName="CREATED" VisibleIndex="4" Caption="Teller" />                   
                    <dx:GridViewDataTextColumn FieldName="AMT_DEBIT" VisibleIndex="6" Caption="TK Debit" />
                    <dx:GridViewDataTextColumn FieldName="CTDATE" VisibleIndex="7" Caption="DATE" PropertiesTextEdit-DisplayFormatString="dd/MM/yyyy" /> 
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