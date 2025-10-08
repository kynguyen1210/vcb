<%@ Control Language="VB" AutoEventWireup="false" Inherits="SV.Portal.UI.Modules.SIL_CF_SIGN.List_SIGN,SV.Portal.UI.Modules" %>
<%@ Register Assembly="DevExpress.XtraCharts.v16.1.Web, Version=16.1.2.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.XtraCharts.Web" TagPrefix="dx" %>
<%@ Register assembly="DevExpress.Web.v16.1, Version=16.1.2.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" namespace="DevExpress.Web" tagprefix="dx" %>
<%@ Register assembly="DevExpress.XtraCharts.v16.1, Version=16.1.2.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" namespace="DevExpress.XtraCharts" tagprefix="cc1" %>

<div style="margin:0px auto;">
      <dx:ASPxGridView runat="server" AutoGenerateColumns="False" 
             Width="100%" ID="grid" OnCustomCallback="grid_CustomCallback" EnableRowsCache="false" DataSourceID="SQLDataSource"            
        KeyFieldName="ID" ClientInstanceName="grid" Styles-RowHotTrack-BackColor="Window" Styles-RowHotTrack-Cursor="pointer"
             SettingsBehavior-EnableRowHotTrack="true" PreviewFieldName="Remark" Theme="DevEx" Font-Names="Arial" Font-Size="12px">
            <SettingsText ConfirmDelete="Bạn có muốn xóa bản ghi này không?" />
           <SettingsBehavior ConfirmDelete="True" />
            <SettingsCommandButton>           
            <HideAdaptiveDetailButton ButtonType="Image"></HideAdaptiveDetailButton>              
                <DeleteButton Text="Delete">
                    <Image Url="/images/admin/delete.gif">
                    </Image>
                </DeleteButton>
            </SettingsCommandButton>
            <Columns>
                <dx:GridViewCommandColumn VisibleIndex="0" ShowDeleteButton="true" Width="100px"/>
                 <dx:GridViewDataTextColumn FieldName="IsInWFProcess" VisibleIndex="0" Visible="false" />   
                 <dx:GridViewDataTextColumn FieldName="ID" VisibleIndex="1" Visible="false" /> 
                   <dx:GridViewDataTextColumn Caption="#" VisibleIndex="2" Width="60px">
                       <DataItemTemplate>
                           <dx:ASPxHyperLink ID="hyperNextLink" runat="server" OnInit="hyperAssignLink_Init">
                           </dx:ASPxHyperLink>
                       </DataItemTemplate>
                    </dx:GridViewDataTextColumn>                                        
                    <dx:GridViewDataTextColumn FieldName="Name" VisibleIndex="2" Caption="SIGNATURE" Width="300px">
                        <DataItemTemplate>
                             <a href='#' onClick="ShowInfo('/Pages/VCB/SIL_CF_SIGN.aspx?CIF=<%=CIFNO%>&TabId=<%= TabId %>&ObjId=<%#Eval("ID")%>'); return false;">
                                <%#Eval("Name") %>
                            </a>
                        </DataItemTemplate>
                   </dx:GridViewDataTextColumn>  
                <dx:GridViewDataTextColumn FieldName="Description" VisibleIndex="6" Caption="Description" /> 
            </Columns>                  
                  <SettingsBehavior AllowGroup="true" AutoExpandAllGroups="true" />         
            <SettingsPager PageSize="15"></SettingsPager>         
            <Settings ShowFilterRow="true" AutoFilterCondition="Contains"  />     
        </dx:ASPxGridView>
         <div id="LaunchModal" class="modal fade" role="dialog">
                                      <div class="modal-dialog" style="max-width:700px;">

                                        <!-- Modal content-->
                                        <div class="modal-content">
                                          <div class="modal-header">
                                                <h4 class="modal-title"><%= lbModal_Name %></h4>
                                          </div>
                                          <div class="modal-body">
                                             <table>
                                                 <tr>
                                                    <td><%=lbCIF %></td>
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
                                                        <asp:DropDownList runat="server"  ID="cboSearchCustType" Width="200px">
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
       CloseAction="CloseButton" Height="600px" Modal="True" Width="900px" 
       PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" HeaderText="Tài khoản tiền">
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
         var CustType = cboCustType.options[cboCustType.selectedIndex].value;
         var tb = '<table width=100% border="1px"><tr><td></td><td>CIF</td><td>Họ tên</td><td>Địa chỉ</td><td>CCCD</td><td>Loại</td></tr>';
         $.ajax({
             type: "GET",
             dataType: "json",
             data: "CFINO=" + vl + '&CustName=' + CustName + '&CustNo=' + CustNo + '&CustType=' + CustType,
             url: "/Services/FilterCIFNO.ashx",
             success: function (data) {
                 $.each(data, function (i, item) {
                     tb = tb + '<tr><td><input type=\'checkbox\' ID=\'' + item.CFCIFN + '\' onChange ="SelectCIF(\'' + item.CFCIFN + '\',\'' + item.ACCOUNT_TYPE + '\');" style="cursor:pointer; color:red;"></td>';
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
    function SelectCIF(CIF,AT) {
        var obj = document.getElementById('' + CIF + '');
        if (obj.checked) {
            $('#<%=hdCIF.ClientID%>').val(CIF.trim());  
           
        }
        else {
            $('#<%=hdCIF.ClientID%>').val('');            
        }
    }
    function ShowInfo(contentUrl) {
        popupControl.SetContentUrl(contentUrl);
        popupControl.Show();
    }
    function Refresh() {
        grid.PerformCallback();
        popupControl.Hide();      
    }
</script>

    <asp:SqlDataSource ID="SQLDataSource" ConnectionString="<%$ ConnectionStrings:PortalConnectionString %>" runat="server" 
    SelectCommand="SELECT * FROM B_SIL_CF_SIGN WHERE CIF=@code" SelectCommandType="Text"  
    DeleteCommand="DELETE B_SIL_CF_SIGN WHERE ID=@ID" DeleteCommandType="Text">
    <SelectParameters>
        <asp:Parameter Name="code" Type="String" />
    </SelectParameters>    
    <DeleteParameters>
      <asp:Parameter Name="ID" DbType="Guid" />
    </DeleteParameters>
    </asp:SqlDataSource>    