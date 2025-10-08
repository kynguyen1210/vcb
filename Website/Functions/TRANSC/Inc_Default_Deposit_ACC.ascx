<%@ Control Language="VB" AutoEventWireup="false" Inherits="SV.Portal.UI.Modules.TRANSC.Main_Deposit_ACC,SV.Portal.UI.Modules" %>
<%@ Register TagPrefix="SV" TagName="Toolbox" Src="~/Controls/Admin/CtlToolbox.ascx" %>
<%@ Register Src="~/Controls/Admin/CtlNotification.ascx" TagPrefix="SV" TagName="CtlNotification" %>
<%@ Register Assembly="DevExpress.Web.v16.1, Version=16.1.2.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.Web" TagPrefix="dx" %>

<SV:CtlNotification runat="server" ID="CtlNotification" />

     <dx:ASPxGridView runat="server" AutoGenerateColumns="False" Width="100%" ID="grid" OnCustomCallback="grid_CustomCallback" EnableRowsCache="false" 
        KeyFieldName="ID" ClientInstanceName="grid" Font-Names="Arial" Font-Size="12px" PreviewFieldName="Remark" Theme="Metropolis">          
            <Columns>
                   <dx:GridViewDataTextColumn FieldName="IsInWFProcess" VisibleIndex="0" Visible="false" /> 
                   <dx:GridViewDataTextColumn FieldName="ACC_TYPE" VisibleIndex="1" Visible="false" />  
                    <dx:GridViewDataTextColumn Width="80px" Caption="#">
                        <DataItemTemplate>
                                <a href="/Pages/print.aspx?act=TRANSC&objId=<%#Eval("ID") %>&Type=<%#Eval("TYPE") %>" target="_blank">
                               <img src="/images/admin/find.gif" alt="" />
                           </a> 
                          <dx:ASPxHyperLink ID="hyperNextLink" runat="server" OnInit="hyperAssignLink_Init">                                
							</dx:ASPxHyperLink>                           
                        </DataItemTemplate>
                    </dx:GridViewDataTextColumn>

                    <dx:GridViewDataTextColumn FieldName="SCT" VisibleIndex="3" Caption="" Width="120px" HeaderStyle-HorizontalAlign="Center">
                        <DataItemTemplate> 
                           <dx:ASPxHyperLink ID="hyperDetailLink" runat="server" OnInit="hyperDetailLink_Init">                                
							</dx:ASPxHyperLink> 
                        </DataItemTemplate>
                    </dx:GridViewDataTextColumn> 
                    <dx:GridViewDataDateColumn FieldName="CTDATE" VisibleIndex="4" Caption="Ngày giao dịch" PropertiesDateEdit-DisplayFormatString="dd/MM/yyyy"  />
                    <dx:GridViewDataTextColumn FieldName="CUST_ACC" VisibleIndex="6" Caption="Tài khoản" />
                    <dx:GridViewDataTextColumn FieldName="CFINO" VisibleIndex="7" Caption="Khách hàng" />
                    <dx:GridViewDataTextColumn FieldName="NT4" VisibleIndex="7" Caption="Loại tiền" />
                    <dx:GridViewDataTextColumn FieldName="AMT_PAID_TO_CUST" VisibleIndex="8" Caption="Số tiền" PropertiesTextEdit-DisplayFormatString="{0:n0}"  />                            
                    <dx:GridViewDataTextColumn FieldName="DESCIPTION" VisibleIndex="17" Caption="Diễn giải" Width="200px" />
                    <dx:GridViewDataTextColumn FieldName="TRANS_STATUS" VisibleIndex="18" Caption="Trạng thái" />                
            </Columns>
            <Settings ShowFilterRow="true" AutoFilterCondition="Contains" />
            <SettingsPager PageSize="15"></SettingsPager> 
        </dx:ASPxGridView>
   <%--  <div id="LaunchModal" class="modal fade" role="dialog">
                                      <div class="modal-dialog">

                                        <!-- Modal content-->
                                        <div class="modal-content">
                                          <div class="modal-header">
                                                <h4 class="modal-title"><%= lbModal_Name %></h4>
                                          </div>
                                          <div class="modal-body">
                                              <table>
                                                  <tr>
                                                      <td><%= lbModal_AccountType %></td>
                                                      <td>
                                                          <asp:DropDownList runat="server" ID="cboACCTYPE"></asp:DropDownList>
                                                      </td>
                                                  </tr>
                                              </table>
                                          </div>
                                          <div class="modal-footer">
                                              <asp:Button runat="server" ID="btnSelect" Text='Search' OnClick="btnSelect_Click"/>
                                          
                                          </div>
                                        </div>

                                      </div>
                                    </div>--%>

  <dx:ASPxPopupControl ID="popupControl" runat="server" ClientInstanceName="popupControl" 
       CloseAction="CloseButton" Height="700px" Modal="True" Width="1000px" 
       PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" HeaderText="Giao dịch nạp tiền">
			<ContentCollection>
				<dx:PopupControlContentControl runat="server">                    
				</dx:PopupControlContentControl>
			</ContentCollection>
		</dx:ASPxPopupControl>
                            
<script> 
    //$(window).on('load', function () {
    //    var str1 = window.location.href;
    //    var str2 = 'AT';
    //    if (str1.indexOf(str2) == -1) {
    //        $("#LaunchModal").modal({
    //            backdrop: 'static',
    //            keyboard: false
    //        });
    //    }     
      
    //});
    function ShowInfo(contentUrl) {
        popupControl.SetContentUrl(contentUrl);
        popupControl.Show();
    }
  
    function Refresh() {
        grid.PerformCallback();
        popupControl.Hide();    
    } 
   
</script>