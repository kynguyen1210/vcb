<%@ Control Language="VB" AutoEventWireup="false" Inherits="SV.Portal.UI.Modules.LOAN.Inc_Enquiry,SV.Portal.UI.Modules" %>
<%@ Register Assembly="DevExpress.XtraCharts.v16.1.Web, Version=16.1.2.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.XtraCharts.Web" TagPrefix="dx" %>
<%@ Register assembly="DevExpress.Web.v16.1, Version=16.1.2.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" namespace="DevExpress.Web" tagprefix="dx" %>
<%@ Register assembly="DevExpress.XtraCharts.v16.1, Version=16.1.2.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" namespace="DevExpress.XtraCharts" tagprefix="cc1" %>
<script runat="server">


</script>


<div style="margin:0px auto;">
        <dx:ASPxGridView runat="server" AutoGenerateColumns="False" Width="100%" ID="grid" OnCustomCallback="grid_CustomCallback" EnableRowsCache="false" 
             
        KeyFieldName="CFCIFN" ClientInstanceName="grid" Styles-RowHotTrack-BackColor="Window" Styles-RowHotTrack-Cursor="pointer" 
            SettingsBehavior-EnableRowHotTrack="true" PreviewFieldName="Remark" Theme="MetropolisBlue" Font-Names="Arial" Font-Size="12px">           
              
            <Columns>
                 <dx:GridViewDataTextColumn FieldName="IsInWFProcess" VisibleIndex="0" Visible="false" />   
                 <dx:GridViewDataTextColumn FieldName="ID" VisibleIndex="1" Visible="false" /> 
                 <dx:GridViewDataTextColumn FieldName="BLOCK_STATUS" VisibleIndex="2" Visible="false"  />
                   <dx:GridViewDataTextColumn Caption="#" VisibleIndex="2" Width="120PX">
                        <DataItemTemplate>
                         <a href='#' onClick="ShowInfo('/Pages/VCB/LOAN_History.aspx?ObjId=<%#Eval("ID")%>&TK=<%#Eval("TK") %>&CIF=<%#Eval("CFNO") %>'); return false;">
                               <img src="/images/admin/history.png" alt="" />
                            </a>
                            <a href='#' onClick="ShowInfo('/Pages/VCB/LOAN_Interest.aspx?ObjId=<%#Eval("ID")%>&TK=<%#Eval("TK") %>&CIF=<%#Eval("CFNO") %>'); return false;">
                               <img src="/images/admin/cate_supplier.png" alt="" />
                            </a>
                              <a href="/Pages/print.aspx?TabId=<%= TabId %>&act=SILTL&objId=<%#Eval("ID") %>" target="_blank">
                               <img src="/images/admin/find.gif" alt="" />
                           </a> 
                          <dx:ASPxHyperLink ID="hyperNextLink" runat="server" OnInit="hyperAssignLink_Init">                                
						 </dx:ASPxHyperLink>
                         <dx:ASPxHyperLink ID="hyperCloseAcc" runat="server" OnInit="hyperCloseAccLink_Init">                                
						 </dx:ASPxHyperLink>
                                                   
                        </DataItemTemplate>
                    </dx:GridViewDataTextColumn> 
                    <dx:GridViewDataTextColumn FieldName="TKTYPE" VisibleIndex="2" />                    
                    <dx:GridViewDataTextColumn FieldName="TK" VisibleIndex="2" Caption="Tài khoản" Width="100px">
                        <DataItemTemplate>
                             <a href='#' onClick="ShowInfo('/Pages/VCB/LOAN.aspx?TabId=<%= TabId %>&ObjId=<%#Eval("ID")%>&AT=D&CIF=<%#Eval("CFNO") %>'); return false;">
                                <%#Eval("TK") %>
                            </a>
                        </DataItemTemplate>
                   </dx:GridViewDataTextColumn>  
                <dx:GridViewDataTextColumn FieldName="CFNO" VisibleIndex="2" Caption="CIF" />           
                <dx:GridViewDataTextColumn FieldName="NT4" VisibleIndex="3" Caption="NT4"/>
                <dx:GridViewDataTextColumn FieldName="CFSNME" VisibleIndex="4" Caption="Chủ TK" width="200px" />               
                <dx:GridViewDataTextColumn FieldName="GiaiNgan" VisibleIndex="29" Caption="Giải ngân" width="200px" PropertiesTextEdit-DisplayFormatString="{0:n}"  />
                <dx:GridViewDataTextColumn FieldName="ThuNo" VisibleIndex="29" Caption="Thu nợ" width="200px" PropertiesTextEdit-DisplayFormatString="{0:n}" />
                <dx:GridViewDataTextColumn FieldName="Balance" VisibleIndex="29" Caption="Số dư" PropertiesTextEdit-DisplayFormatString="{0:n}" />
                <dx:GridViewDataTextColumn FieldName="Interest" VisibleIndex="29" Caption="Lãi" PropertiesTextEdit-DisplayFormatString="{0:n}" />
                <dx:GridViewDataTextColumn FieldName="Loan_PaymentAmount" VisibleIndex="29" Caption="Nợ gốc phải trả" PropertiesTextEdit-DisplayFormatString="{0:n}" />
                <dx:GridViewDataTextColumn FieldName="NextPaymentDate" VisibleIndex="29" Caption="Ngày thu nợ tiếp theo" PropertiesTextEdit-DisplayFormatString="dd/MM/yyyy" />
                <dx:GridViewDataTextColumn FieldName="NextInterestPaymentDate" VisibleIndex="29" Caption="Ngày thu Lãi tiếp theo " PropertiesTextEdit-DisplayFormatString="dd/MM/yyyy" />
                <dx:GridViewDataTextColumn FieldName="Available" VisibleIndex="29" Caption="Lượng còn lại theo HĐ" PropertiesTextEdit-DisplayFormatString="{0:n}" />
                <dx:GridViewDataTextColumn FieldName="STATUS" VisibleIndex="29" Caption="Trạng thái" />
 		
            </Columns>
            <SettingsBehavior AllowGroup="true" AutoExpandAllGroups="true" EnableRowHotTrack="true"  />         
            <SettingsPager PageSize="15"></SettingsPager> 
            <Styles>
                <RowHotTrack BackColor="LightBlue"></RowHotTrack>
            </Styles>        
            <Settings HorizontalScrollBarMode="Auto" ShowFilterRow="true" AutoFilterCondition="Contains"  />     
        </dx:ASPxGridView>

     
   
                                    </div>
   <dx:ASPxPopupControl ID="popupControl" runat="server" ClientInstanceName="popupControl" 
       CloseAction="CloseButton" Height="800px" Modal="True" Width="1000px" 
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
 <div id="LaunchModal" class="modal fade" role="dialog">
                                      <div class="modal-dialog" style="max-width:700px;">

                                        <!-- Modal content-->
                                        <div class="modal-content">
                                          <div class="modal-header">                                             
                                                <h4 class="modal-title"><%= lbModal_Name %></h4>
                                               <button type="button" class="close" data-dismiss="modal">&times;</button>
                                          </div>
                                          <div class="modal-body">
                                             <table>
                                                <tr>
                                                    <td><%=lbTK %></td>
                                                    <td>
                                                       <asp:TextBox runat="server"  ID="txtTK" Width="300px"></asp:TextBox>
                                                    </td>
                                                    
                                                </tr>
                                                 
                                                <tr>
                                                    <td></td>                                                
                                                    <td>
                                                         <asp:Button runat="server" ID="btnSearch" Text="Search" OnClick="btnSearch_Click" />
                                                    </td>
                                                  
                                                </tr>
                                                <tr>
                                                    <td colspan="6">
                                                        <div id="tbList">

                                                        </div>
                                                        <asp:HiddenField runat="server" ID="hdCIF" />
                                                        <asp:HiddenField runat="server" ID="hdAT" />
                                                    </td>
                                                </tr>                                              
                                            </table>
                                          </div>
                                         
                                        </div>

                                      </div>
                                    </div>   

<script type="text/javascript">
    $(window).on('load', function () {
        var str1 = window.location.href;
        var str2 = 'CIF';
        if (str1.indexOf(str2) == -1) {
            $("#LaunchModal").modal({
                backdrop: 'static',
                keyboard: false
            });
        }

    });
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