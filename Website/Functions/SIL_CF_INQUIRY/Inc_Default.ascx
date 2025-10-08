<%@ Control Language="VB" AutoEventWireup="false" Inherits="SV.Portal.UI.Modules.SIL_CF_INQUIRY.Inc_Default,SV.Portal.UI.Modules" %>
<%@ Register Assembly="DevExpress.XtraCharts.v16.1.Web, Version=16.1.2.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.XtraCharts.Web" TagPrefix="dx" %>
<%@ Register assembly="DevExpress.Web.v16.1, Version=16.1.2.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" namespace="DevExpress.Web" tagprefix="dx" %>
<%@ Register assembly="DevExpress.XtraCharts.v16.1, Version=16.1.2.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" namespace="DevExpress.XtraCharts" tagprefix="cc1" %>

<div style="margin:0px auto;">
        <dx:ASPxGridView runat="server" AutoGenerateColumns="False" Width="100%" ID="grid" OnCustomCallback="grid_CustomCallback" EnableRowsCache="false" 
             
        KeyFieldName="CFCIFN" ClientInstanceName="grid" Styles-RowHotTrack-BackColor="Window" Styles-RowHotTrack-Cursor="pointer" 
            SettingsBehavior-EnableRowHotTrack="true" PreviewFieldName="Remark" Theme="MetropolisBlue" Font-Names="Arial" Font-Size="12px">            
            <SettingsBehavior AllowGroup="true" />  
            <Columns>
                 <dx:GridViewDataTextColumn FieldName="IsInWFProcess" VisibleIndex="0" Visible="false" />   
                 <dx:GridViewDataTextColumn FieldName="ID" VisibleIndex="1" Visible="false" /> 
                 <dx:GridViewDataTextColumn FieldName="BLOCK_STATUS" VisibleIndex="2" Visible="false"  />
                <dx:GridViewDataTextColumn FieldName="CLOSE_STATUS" VisibleIndex="3" Visible="false"  />
                   <dx:GridViewDataTextColumn Caption="#" VisibleIndex="2" Width="200px">
                        <DataItemTemplate>
     
                         <a href="/Pages/print.aspx?act=SILTL&objId=<%#Eval("ID") %>" target="_blank">
                               <img src="/images/admin/find.gif" alt="" />
                         </a>
                        <dx:ASPxHyperLink ID="hyperHistory" runat="server" OnInit="hyperHistoryLink_Init">                                
						 </dx:ASPxHyperLink>
                              <dx:ASPxHyperLink ID="hyperRate" runat="server" OnInit="hyperRateLink_Init">                                
						 </dx:ASPxHyperLink>
                          <dx:ASPxHyperLink ID="hyperNextLink" runat="server" OnInit="hyperAssignLink_Init">                                
						 </dx:ASPxHyperLink>
                         <dx:ASPxHyperLink ID="hyperBlock" runat="server" OnInit="hyperLockAccLink_Init">                                
						 </dx:ASPxHyperLink> 
                        <dx:ASPxHyperLink ID="hyperHold" runat="server" OnInit="hyperHoldAccLink_Init">                                
						 </dx:ASPxHyperLink> 
                        <a href="/Pages/print.aspx?act=CLOSEACC&objId=<%#Eval("TK") %>" target="_blank">
                               <img src="/images/print.gif" alt="" />
                         </a>
                           <dx:ASPxHyperLink ID="hyperCloseAcc" runat="server" OnInit="hyperCloseAccLink_Init">                                
						 </dx:ASPxHyperLink>  
                        </DataItemTemplate>
                    </dx:GridViewDataTextColumn> 
                    <dx:GridViewDataTextColumn FieldName="TKTYPE" VisibleIndex="2" Width="150px" />
                    <dx:GridViewDataTextColumn FieldName="NT4" VisibleIndex="2" Caption="NT4"/>
                    <dx:GridViewDataTextColumn FieldName="CFSNME" VisibleIndex="2" Width="150px" />  
                    <dx:GridViewDataTextColumn FieldName="TK" VisibleIndex="2" Caption="Tài khoản" Width="250px">
                        <DataItemTemplate>
                         <dx:ASPxHyperLink ID="hyperDetailink" runat="server" OnInit="hyperDetailink_Init">                                
						 </dx:ASPxHyperLink>                          
                        </DataItemTemplate>
                   </dx:GridViewDataTextColumn> 
                <dx:GridViewDataTextColumn FieldName="Value" VisibleIndex="3" Caption="Giá trị " PropertiesTextEdit-DisplayFormatString="{0:n}" />
                 <dx:GridViewDataTextColumn FieldName="Hold_amount" VisibleIndex="29" Caption="Hold" PropertiesTextEdit-DisplayFormatString="{0:n}" />
                 <dx:GridViewDataTextColumn FieldName="Total" VisibleIndex="29" Caption="Total" PropertiesTextEdit-DisplayFormatString="{0:n}" />

                <dx:GridViewDataTextColumn FieldName="STATUS" VisibleIndex="4" Caption="Trạng thái" />
 		        <dx:GridViewDataTextColumn FieldName="ContractCode" VisibleIndex="3" Caption="Contract"/>
            </Columns>
            <SettingsBehavior AllowGroup="true" AutoExpandAllGroups="true" EnableRowHotTrack="true"  />         
            <SettingsPager PageSize="15"></SettingsPager> 
            <Styles>
                <RowHotTrack BackColor="LightBlue"></RowHotTrack>
            </Styles>        
            <Settings HorizontalScrollBarMode="Auto" ShowFilterRow="true" AutoFilterCondition="Contains"  />     
        </dx:ASPxGridView>

     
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
                                                            <asp:ListItem Text="Chứng minh thư" Value="CMT"></asp:ListItem>
                                                            <asp:ListItem Text="Căn cước công dân" Value="CCCD"></asp:ListItem>
                                                            <asp:ListItem Text="Passport" Value="PASSPORT"></asp:ListItem>
                                                            <asp:ListItem Text="Hồ sơ doanh nghiệp" Value="HST"></asp:ListItem>
                                                            <asp:ListItem Text="Giấy tờ khác" Value="GTK"></asp:ListItem>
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
      <dx:ASPxPopupControl ID="popupLockAcc" runat="server" ClientInstanceName="popupLockAcc" 
       CloseAction="CloseButton" Height="300px" Modal="True" Width="400px" 
       PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" HeaderText="Lock/Re Open Account">
			<ContentCollection>
				<dx:PopupControlContentControl runat="server">                    
				</dx:PopupControlContentControl>
			</ContentCollection>     
		</dx:ASPxPopupControl>
     <dx:ASPxPopupControl ID="popupCloseAcc" runat="server" ClientInstanceName="popupCloseAcc" 
       CloseAction="CloseButton" Height="300px" Modal="True" Width="500px" 
       PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" HeaderText="Close Account">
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
         return false;
     })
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
    function ShowInfo(contentUrl) {
        popupControl.SetContentUrl(contentUrl);
        popupControl.Show();
    }
    function ShowCloseAcc(contentUrl) {
        popupCloseAcc.SetContentUrl(contentUrl);
        popupCloseAcc.Show();
    }
    function ShowLockAcc(contentUrl) {
        popupLockAcc.SetContentUrl(contentUrl);
        popupLockAcc.Show();
    }
    function Refresh() {
        grid.PerformCallback();
        popupControl.Hide();
        popupCloseAcc.Hide();
        popupLockAcc.Hide();
    }
</script>