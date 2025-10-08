<%@ Control Language="VB" AutoEventWireup="false" Inherits="SV.Portal.UI.Modules.SAVING.Inc_DefaultCK,SV.Portal.UI.Modules" %>
<%@ Register Assembly="DevExpress.XtraCharts.v16.1.Web, Version=16.1.2.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.XtraCharts.Web" TagPrefix="dx" %>
<%@ Register assembly="DevExpress.Web.v16.1, Version=16.1.2.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" namespace="DevExpress.Web" tagprefix="dx" %>
<%@ Register assembly="DevExpress.XtraCharts.v16.1, Version=16.1.2.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" namespace="DevExpress.XtraCharts" tagprefix="cc1" %>

<div style="margin:0px auto;">
        <dx:ASPxGridView runat="server" AutoGenerateColumns="False" Width="100%" ID="grid" OnCustomCallback="grid_CustomCallback" EnableRowsCache="false" 
             
        KeyFieldName="CFCIFN" ClientInstanceName="grid" Styles-RowHotTrack-BackColor="Window" Styles-RowHotTrack-Cursor="pointer" 
            SettingsBehavior-EnableRowHotTrack="true" PreviewFieldName="Remark" Theme="MetropolisBlue" Font-Names="Arial" Font-Size="12px">            
              
            <Columns>
                 <dx:GridViewDataTextColumn FieldName="IsInWFProcess" VisibleIndex="0" Visible="false" />   
                 <dx:GridViewDataTextColumn FieldName="ID" VisibleIndex="1" Visible="false" /> 
                 <dx:GridViewDataTextColumn FieldName="BLOCK_STATUS" VisibleIndex="2" Visible="false"  />
                   <dx:GridViewDataTextColumn Caption="#" VisibleIndex="2" Width="90PX">
                        <DataItemTemplate>
                             <a href='#' onClick="ShowInfo('/Pages/VCB/SAVING_History.aspx?ObjId=<%#Eval("ID")%>&TK=<%#Eval("TK") %>&CIF=<%#Eval("CFNO") %>'); return false;">
                               <img src="/images/admin/history.png" alt="" />
                            </a>
                            <a href='#' onClick="ShowInfo('/Pages/VCB/SAVING_Interest.aspx?TabId=<%= TabId %>&ObjId=<%#Eval("ID")%>&TK=<%#Eval("TK") %>&CIF=<%#Eval("CFNO") %>'); return false;">
                               <img src="/images/admin/cate_supplier.png" alt="" />
                            </a>
                              <a href="/Pages/print.aspx?act=SAVING_ACC&objId=<%#Eval("TK") %>" target="_blank">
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
                              <a href='#' onClick="ShowInfo('/Pages/VCB/SAVING.aspx?SUBTYPE=LCK&TabId=<%= TabId %>&ObjId=<%#Eval("ID")%>&AT=T&CIF=<%#Eval("CFNO") %>'); return false;">
                                <%#Eval("TK") %>
                            </a>
                        </DataItemTemplate>
                   </dx:GridViewDataTextColumn>
                  <dx:GridViewDataTextColumn FieldName="DueDate" VisibleIndex="2" Caption="Hạn tất toán" Width="100px">
                        <DataItemTemplate>
                             <%#GetTatToan(Eval("TK")) %>
                        </DataItemTemplate>
                   </dx:GridViewDataTextColumn>  
                <dx:GridViewDataTextColumn FieldName="CFNO" VisibleIndex="6" Caption="CIF" />                        
                <dx:GridViewDataTextColumn FieldName="PRDTYP" VisibleIndex="8" Caption="PRODUCT" Width="250PX" />              
                <dx:GridViewDataTextColumn FieldName="CFSNME" VisibleIndex="29" Caption="Chủ TK" width="200px" />
                <dx:GridViewDataTextColumn FieldName="ADDRESS" VisibleIndex="29" Caption="Địa chỉ" width="200px" />               
                <dx:GridViewDataTextColumn FieldName="DOCID" VisibleIndex="29" Caption="Số CCCD" />
                <dx:GridViewDataTextColumn FieldName="DOCTYPE" VisibleIndex="29" Caption="Loại" />
                <dx:GridViewDataTextColumn FieldName="Value" VisibleIndex="29" Caption="Giá trị " PropertiesTextEdit-DisplayFormatString="{0:n}" />
                <dx:GridViewDataTextColumn FieldName="STATUS" VisibleIndex="29" Caption="Trạng thái" /> 		
            </Columns>
            <SettingsBehavior AllowGroup="true" AutoExpandAllGroups="true" EnableRowHotTrack="true"  />         
            <SettingsPager PageSize="15"></SettingsPager> 
            <Styles>
                <RowHotTrack BackColor="LightBlue"></RowHotTrack>
            </Styles>        
            <Settings HorizontalScrollBarMode="Auto" ShowFilterRow="true" AutoFilterCondition="Contains"  />     
        </dx:ASPxGridView>
<asp:SqlDataSource ID="SQLDataSource" ConnectionString="<%$ ConnectionStrings:PortalConnectionString %>" runat="server" 
    SelectCommand="B_SIL_TL_SelectAll2" SelectCommandType="StoredProcedure">
    <SelectParameters>
        <asp:Parameter Name="type" Type="String" DefaultValue="2" />
         <asp:Parameter Name="type" Type="String" DefaultValue="2" />
    </SelectParameters>
</asp:SqlDataSource>
     
     <div id="LaunchModal" class="modal fade" role="dialog">
                                      <div class="modal-dialog">

                                        <!-- Modal content-->
                                        <div class="modal-content">
                                          <div class="modal-header">
                                                <h4 class="modal-title"><%= lbModal_Name %></h4>
                                          </div>
                                          <div class="modal-body">
                                             <table>
                                                <tr>
                                                    <td><%=lbCFNO %></td>
                                                    <td>
                                                       <asp:TextBox runat="server"  ID="txtSearchCIF" Width="200px"></asp:TextBox>
                                                    </td>
                                                     <td>
                                                        <%=lbCUSTNAME %>
                                                    </td>
                                                    <td>
                                                        <asp:TextBox runat="server"  ID="txtSearchCustName" Width="200px"></asp:TextBox>
                                                    </td>
                                                    <td>

                                                    </td>
                                                    <td>

                                                    </td>
                                                </tr>
                                                  <tr>                                             
                                                    <td>
                                                        <%=lbSearchCustNo %>
                                                    </td>
                                                    <td>
                                                        <asp:TextBox runat="server"  ID="txtSearchCustNo" Width="200px"></asp:TextBox>
                                                    </td>                                               
                                                    <td>
                                                       <%=lbSearchCustType %>
                                                    </td>
                                                    <td>
                                                        <asp:DropDownList runat="server"  ID="cboSearchCustType" Width="200px" Height="25px">
                                                            <asp:ListItem Text="" Value=""></asp:ListItem>
                                                            <asp:ListItem Text="CMT" Value="CMT"></asp:ListItem>
                                                            <asp:ListItem Text="CCCD" Value="CCCD"></asp:ListItem>
                                                            <asp:ListItem Text="PASSPORT" Value="PASSPORT"></asp:ListItem>
                                                        </asp:DropDownList>
                                                    </td>
                                                 </tr> 
                                                <tr>
                                                    <td></td>
                                                    <td></td>
                                                    <td>
                                                          <button type="button" class="btn btn-default" id="btnSearch"><%=LBSEARCH %></button>  
                                                    </td>
                                                    <td colspan="3"></td>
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
                                          <div class="modal-footer">
                                              <asp:Button runat="server" ID="btnSelect" Text='Select' OnClick="btnSelect_Click"/>
                                          
                                          </div>
                                        </div>

                                      </div>
                                    </div>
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
     $('#btnSearch').click(function () {
         var vl = $('#<%= txtSearchCIF.ClientID%>').val();
         var CustNo = $('#<%= txtSearchCustNo.ClientID%>').val();
         var CustName = $('#<%= txtSearchCustName.ClientID%>').val();
         var cboCustType = document.getElementById('<%= cboSearchCustType.ClientID %>');
         var CustType=cboCustType.options[cboCustType.selectedIndex].value;
          var tb='<table width=100% border="1px"><tr><td></td><td>CIF</td><td>Họ tên</td><td>Địa chỉ</td><td>CCCD</td><td>Loại</td></tr>';
         $.ajax({
             type: "GET",
             dataType: "json",
             data: "CFINO=" + vl +'&CustName='+ CustName+'&CustNo='+ CustNo+'&CustType='+ CustType,
             url: "/Services/FilterCIFNO.ashx",
             success: function (data) {                
                  $.each(data, function (i, item) {
                     tb = tb + '<tr><td><input type=\'checkbox\' ID=\'' + item.CFCIFN + '\' onChange ="SelectCIF(\'' + item.CFCIFN + '\',\'' + item.ACCOUNT_TYPE+'\');" style="cursor:pointer; color:red;"></td>';
                     tb = tb + '<td>' + item.CFCIFN + '</td>';
                     tb = tb + '<td>' + item.CFSNME + '</td>';
                     tb = tb + '<td>' + item.ADDRESS + '</td>';
                     tb = tb + '<td>' + item.DOCID + '</td>';
                     tb = tb + '<td>' + item.DOCTYPE + '</td>';
                     tb = tb + '</tr>';
                 });
                 tb = tb + '</table>';
                 $('#tbList').html(tb);
             }
                
            });             
    })
    function SelectCIF(CIF, AT)
    {
        var obj = document.getElementById('' + CIF + '');
      
        if (obj.checked) {
            $('#<%=hdCIF.ClientID%>').val(CIF.trim());
            $('#<%=hdAT.ClientID%>').val(AT.trim());
        }
        else {
            $('#<%=hdCIF.ClientID%>').val('');
            $('#<%=hdAT.ClientID%>').val('');
        }
    }
    $('#<%= txtSearchCIF.ClientID %>').keyup(function (event) {
        if (event.keyCode === 13) {
            $("#btnSearch").click();
        }
        return false;
    });
    $('#<%= txtSearchCustName.ClientID %>').keyup(function (event) {
        if (event.keyCode === 13) {
            $("#btnSearch").click();
            return false;
        }
    });
    $('#<%= txtSearchCustNo.ClientID %>').keyup(function (event) {
        if (event.keyCode === 13) {
            $("#btnSearch").click();
        }
        return false;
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