<%@ Page Language="VB" AutoEventWireup="false" Inherits="SV.Portal.UI.Modules.SIL_TL.Inc_Default_Person,SV.Portal.UI.Modules" %>
<%@ Register Assembly="DevExpress.XtraCharts.v16.1.Web, Version=16.1.2.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.XtraCharts.Web" TagPrefix="dx" %>
<%@ Register assembly="DevExpress.Web.v16.1, Version=16.1.2.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" namespace="DevExpress.Web" tagprefix="dx" %>
<%@ Register assembly="DevExpress.XtraCharts.v16.1, Version=16.1.2.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" namespace="DevExpress.XtraCharts" tagprefix="cc1" %>
<%@ Register Src="~/Controls/Admin/CtlNotification.ascx" TagPrefix="SV" TagName="CtlNotification" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
     <!-- Global stylesheets -->
	<link href="https://fonts.googleapis.com/css?family=Roboto:400,300,100,500,700,900" rel="stylesheet" type="text/css" />
    <link href="/Template/global_assets/css/icons/icomoon/styles.css" rel="stylesheet" type="text/css" />
    <link href="/Template/layout_1/LTR/default/full/assets/css/bootstrap.min.css" rel="stylesheet" type="text/css" />
    <link href="/Template/layout_1/LTR/default/full/assets/css/bootstrap_limitless.min.css" rel="stylesheet" type="text/css" />
    <link href="/Template/layout_1/LTR/default/full/assets/css/layout.min.css" rel="stylesheet" type="text/css" />
    <link href="/Template/layout_1/LTR/default/full/assets/css/colors.min.css" rel="stylesheet" type="text/css" />
	<!-- /global stylesheets -->
     <link href="~/BoxData/Interface/Admin/adminstyle.css" rel="stylesheet" />
    <!-- Core JS files -->
	<script src="/Template/global_assets/js/main/jquery.min.js" type="text/javascript"></script>
	<script src="/Template/global_assets/js/main/bootstrap.bundle.min.js" type="text/javascript"></script>
	<script src="/Template/global_assets/js/plugins/loaders/blockui.min.js" type="text/javascript"></script>
	<!-- /core JS files -->
     <script type="text/javascript">
         function ReturnToParentPage() {                   
             var parentWindow = window.parent
            parentWindow.Refresh();
         }
         function CloseScript() {
             if (window.opener != null) {
                 window.opener.focus();
                 window.opener.grid.Refresh();
             }
             window.close();
         }
    </script>
</head>
<body style="background:#fff;">
    <form id="form1" runat="server">
        <SV:CtlNotification runat="server" ID="CtlNotification" />
    <div style="width:95%;">
    
    <div class="form-row">
    <div class="form-group col-sm-2">
        <label for="inputAddress"><%=lbCFNO %></label>
		</div>
		<div class="form-group col-sm-2">
        <asp:DropDownList runat="server" id="cboCFNO" CssClass="form-control" onchange="javascript:ChangeCFINO(0)" />
        </div>
        <div class="form-group col-sm-1">
                             <a data-toggle="modal" data-target="#panelSearch" style=" padding-left:20px; padding-top:10px; padding-bottom:5px;">
                                <img src="/images/admin/find.gif" alt="0" border="0" width="16px" />
                            </a>
                     <div id="panelSearch" class="modal fade" role="dialog">
                                      <div class="modal-dialog">

                                        <!-- Modal content-->
                                        <div class="modal-content">
                                          <div class="modal-header">
                                                <h4 class="modal-title"><%=lbMODAL_TITLE %></h4>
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
                                                    </td>
                                                </tr>                                              
                                            </table>
                                          </div>
                                          <div class="modal-footer">
                                                                                   
                                            <button type="button" class="btn btn-default" data-dismiss="modal" id="btnClose">Close</button>
                                          </div>
                                        </div>

                                      </div>
                                    </div>
        </div>   


</div>
<div class="form-row">
		<div class="form-group col-sm-2">
        <label for="InputTK"><%=lbCUSTNAME %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:TextBox runat="server" id="txtCustName" CssClass="form-control" ReadOnly="true" /></div>
        <div class="form-group col-sm-2">
            <label for="inputAddress"><%=lbADDRESS %></label>
		    </div>
		    <div class="form-group col-sm-3">
            <asp:TextBox runat="server" id="txtAddress" CssClass="form-control" ReadOnly="true" />
        </div>
</div>
<div class="form-row">
		<div class="form-group col-sm-2">
        <label for="InputTK"><%=lbDOCID %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:TextBox runat="server" id="txtDOCID" CssClass="form-control" ReadOnly="true" /></div>
        <div class="form-group col-sm-2">
            <label for="inputAddress"><%=lbDOCTYPE %></label>
		    </div>
		    <div class="form-group col-sm-3">
            <asp:TextBox runat="server" id="txtDOCTYPE" CssClass="form-control" ReadOnly="true" />
        </div>
</div>
<div class="form-row">
		<div class="form-group col-sm-2">
        <label for="InputTK"><%=lbTK %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:TextBox runat="server" id="txtTK" CssClass="form-control" ReadOnly="true" /></div>
        <div class="form-group col-sm-2">
            <label for="inputAddress"><%=lbTKTYPE %></label>
		    </div>
		    <div class="form-group col-sm-3">
            <asp:DropDownList runat="server" id="cboTKTYPE" CssClass="form-control" onchange="javascript:ChangeTKTYPE(0)" />
        </div>
</div>
<%--<div class="form-row">
        <div class="form-group col-sm-2">
        <label for="inputAddress">Tên tài khoản</label>
        </div>
        <div class="form-group col-sm-8">
        <asp:TextBox runat="server" id="txtACCOUNT_TITLE" CssClass="form-control" />
		</div>
</div>--%>
<div class="form-row">
<div class="form-group col-sm-2">
        <label for="inputAddress"><%=lbPRDTYP %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:DropDownList runat="server" id="cboPRDTYP" CssClass="form-control" />
    </div>
       <div class="form-group col-sm-2">
        <label for="inputAddress"><%=lbTRANDATE %></label>
		</div>
		<div class="form-group col-sm-3">
        <dx:ASPxDateEdit runat="server" id="txtTRANDATE" CssClass="form-control" />
    
</div>
</div>
<div class="form-row">
    <div class="form-group col-sm-2">
        <label for="inputAddress"><%=lbContractID %></label>
		</div>
		<div class="form-group col-sm-8">
        <asp:DropDownList runat="server" id="cboContract" CssClass="form-control" />
    </div>		
</div>

<div class="form-row">		
<div class="form-group col-sm-2">
        <label for="inputAddress"><%=lbTellerID %></label>
		</div>
		<div class="form-group col-sm-8">
        <asp:TextBox runat="server" id="txtTELLERID" CssClass="form-control" Enabled="false" />
    </div>	
</div>
<div class="form-row">	
    <div class="form-group col-sm-2">
        <label for="inputAddress"><%=lbNT4 %></label>
		</div>
		<div class="form-group col-sm-1">
        <asp:DropDownList runat="server" id="cboNT4" />
    </div>
<div class="form-group col-sm-1">
        <label for="inputAddress"><%=lbIsBOOK %></label>
		</div>
		<div class="form-group col-sm-1">
        <asp:CheckBox runat="server" id="chkIsBook" onchange="javascript:ChangeIsBook()"  />
    </div>

		<div class="form-group col-sm-2">
        <label for="InputCHINHANH"><%=lbBOOKNUM %></label>
		</div>
		<div class="form-group col-sm-3">
        <asp:TextBox runat="server" ID="txtBookNum" CssClass="form-control" /></div>
</div>




<div class="form-row">
		<div class="form-group col-sm-2">
        <label for="InputJOINT_NOTE"><%=lbJOINT_NOTE %></label>
		</div>
		<div class="form-group col-sm-8">
        <asp:TextBox runat="server" id="txtJOINT_NOTE" CssClass="form-control" /></div>

</div>
        <table>
            <tr>
                <td>
                     <dx:ASPxButton ID="btnSave" runat="server" Text="Submit" OnClick="btnSave_Click">                            
                                </dx:ASPxButton>
                </td>
                 <td>
                     <dx:ASPxButton ID="btnDeposit" runat="server" Text="Nạp tiền" OnClick="btnDeposit_Click">                            
                                </dx:ASPxButton>
                </td>
                 <td>
                     <dx:ASPxButton ID="btnWithdrawal" runat="server" Text="Rút tiền" OnClick="btnWithdrawal_Click">                            
                                </dx:ASPxButton>
                </td>
                 <td>
                     <dx:ASPxButton ID="btnTransfer" runat="server" Text="Chuyển khoản" OnClick="btnTransfer_Click">                            
                                </dx:ASPxButton>
                </td>
                <td>
                     <dx:ASPxButton ID="btnSelect" runat="server" Text="Trở lại">
                                <ClientSideEvents Click="ReturnToParentPage" />
                                </dx:ASPxButton>
                </td>
            </tr>
        </table>
<asp:HiddenField runat="server" ID="hdLS" />
<script> 
     $(document).ready(function () {        
         ChangeCFINO(0);        
         var LS='<%=LS%>';
         ChangeTKTYPE(LS);
     })
     $('#btnSearch').click(function () {
         var vl = $('#<%= txtSearchCIF.ClientID%>').val();
         var CustNo = $('#<%= txtSearchCustNo.ClientID%>').val();
         var CustName = $('#<%= txtSearchCustName.ClientID%>').val();
         var cboCustType = document.getElementById('<%= cboSearchCustType.ClientID %>');
         var CustType=cboCustType.options[cboCustType.selectedIndex].value;
         var tb='<table width=100%><tr><td>CIF</td><td>Họ tên</td><td>Địa chỉ</td><td>CCCD</td><td>Loại</td><td></td></tr>';
         $.ajax({
             type: "GET",
             dataType: "json",
             data: "CFINO=" + vl +'&CustName='+ CustName+'&CustNo='+ CustNo+'&CustType='+ CustType,
             url: "/Services/FilterCIFNO.ashx",
             success: function (data) {                
                 $.each(data, function (i, item) {
                     tb = tb + '<tr><td>' + item.CFCIFN + '</td>';
                     tb = tb + '<td>' + item.CFSNME + '</td>';
                     tb = tb + '<td>' + item.ADDRESS + '</td>';
                     tb = tb + '<td>' + item.DOCID + '</td>';
                     tb = tb + '<td>' + item.DOCTYPE + '</td>';
                     tb = tb + '<td><a onClick ="SelectCIF(\''+item.CFCIFN + '\',\'' + item.CFSNME + '\',\''+ item.ADDRESS + '\',\'' + item.DOCID + '\',\'' + item.DOCTYPE+'\');" style="cursor:pointer; color:red;">Chọn</a></td></tr>';
                 });
                 tb = tb + '</table>';
                 $('#tbList').html(tb);
             }
                
            });             
     })
    function SelectCIF(CIF, Name, Address,DOCID, DOCTYPE)
    {
        
        $('#<%=txtCustName.ClientID%>').val(Name);
        $('#<%=txtAddress.ClientID%>').val(Address);  
        $('#<%=txtDOCID.ClientID%>').val(DOCID);
        $('#<%=txtDOCTYPE.ClientID%>').val(DOCTYPE);

         $("#<%= cboCFNO.ClientID %> > [value=" + CIF + "]").attr("selected", "true");         
         $("#btnClose").click();       
    }
    function ChangeIsBook() {
       <%-- var vl = $('#<%=txtBookNum.ClientID%>').is(':checked');
        if (vl == 'true') {
            $('#txtBookNum').attr('disabled', false);
        }
        else {
            $('#txtBookNum').attr('disabled', true);
        }--%>
    }
    function ChangeTKTYPE(LS)
    {
         var obj = document.getElementById('<%= cboTKTYPE.ClientID %>');
        if (obj != null) {
            var vl = obj.options[obj.selectedIndex].value;           
            $('#<%=cboContract.ClientID%>').attr('disabled', true);
            $('#<%=chkIsBook.ClientID%>').attr('disabled', true);
            $('#<%=txtBookNum.ClientID%>').attr('disabled', true);
           
                if (vl == 'L') {
                     $('#<%=cboContract.ClientID%>').attr('disabled', false);
                }
                else
                {
                    $('#<%=chkIsBook.ClientID%>').attr('disabled', false);
                    $('#<%=txtBookNum.ClientID%>').attr('disabled', false);
                }
           
           
        }
    }
    function ChangeCFINO(id) {
        var obj = document.getElementById('<%= cboCFNO.ClientID %>');
        if (obj != null) {
            var vl = obj.options[obj.selectedIndex].value;
            $.ajax({
                type: "GET",
                dataType: "json",
                data: "CFINO=" + vl,
                url: "/Services/GetCIFNO.ashx",
                success: function (text) {
                    $('#<%=txtCustName.ClientID%>').val(text.CFSNME);
                    $('#<%=txtAddress.ClientID%>').val(text.ADDRESS);
                    $('#<%=txtDOCID.ClientID%>').val(text.DOCID);
                    $('#<%=txtDOCTYPE.ClientID%>').val(text.DOCTYPE);
                }
            });
        }
    }
    
</script>
    </div>
    </form>
</body>
</html>
