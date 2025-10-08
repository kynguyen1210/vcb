<%@ Control Language="VB" AutoEventWireup="false" CodeFile="Main.ascx.vb" Inherits="SV.Portal.UI.Functions.SIL_CM.Main" %>
<%@ Register TagPrefix="SV" TagName="Toolbox" Src="~/Controls/Admin/CtlToolbox.ascx" %>
    <link href="/Css/dataTables.bootstrap4.min.css" rel="stylesheet" />
    <script src="/Js/jquery.dataTables.min.js"></script>
    <script src="/Js/dataTables.bootstrap4.min.js"></script>
    <script>
        $(document).ready(function () {
            $('#example').DataTable();
        });
    </script>
<style>
    #example td:hover{
        background:#fbf4a9; cursor:pointer;
    }
    #example_filter input {width:100px;}
</style>
<table width="100%">
    <tr>
        <td colspan="2">
             <div class="page-header page-header-light">			

				<div class="breadcrumb-line breadcrumb-line-light header-elements-md-inline">
					<div class="d-flex">
						<div class="breadcrumb" style="width:80%">
							<a href="/cpadmin" class="breadcrumb-item"><i class="icon-home2 mr-2"></i>Trang chủ</a>
							<span class="breadcrumb-item active">Thông tin tiền vay</span>
						</div>						

					<div style="float:right; display:inline; width:300px">
						<SV:Toolbox ID="toolbox" runat="server"/>
					</div>
	                </div>
				</div>
			</div>
        </td>
    </tr>
    <tr>
        <td valign="top" style="width:330px;">
            <table id="example" class="table table-striped table-bordered table-hover table-active" style="width:100%; background:#fff;">
        <thead>
            <tr>
                <th>Thông tin tiền vay</th>   
            </tr>
        </thead>
        <tbody>
            <asp:Repeater runat="server" ID="rptData">
                <ItemTemplate>
                    <tr>
                        <td>
                            <a href='<%#EditURL(TabId, "objId=" & Eval("TK")) %>'>
                                <%#Eval("TK") %>
                            </a>
                            <br />
                            <span>Loại tài khoản:  <%#Eval("TKTYPE") %></span><br />
                            <span>AFCPNO:  <%#Eval("AFCPNO") %></span>
                        </td>
                    </tr>
                </ItemTemplate>
            </asp:Repeater>
            </table>
        </td>
        <td valign="top">
            <div style="height:600px; overflow:auto; overflow-x:hidden; padding-left:10px;">  
  <asp:PlaceHolder ID="phdContent" runat="server"></asp:PlaceHolder>
            </div>
        </td>
    </tr>
</table>
