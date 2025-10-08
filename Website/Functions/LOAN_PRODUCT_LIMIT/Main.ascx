<%@ Control Language="VB" AutoEventWireup="false" Inherits="SV.Portal.UI.Modules.LOAN_PRODUCT_LIMIT.Main,SV.Portal.UI.Modules" %>
<%@ Register TagPrefix="SV" TagName="Toolbox" Src="~/Controls/Admin/CtlToolbox.ascx" %>
<%@ Register Src="~/Controls/Admin/CtlNotification.ascx" TagPrefix="SV" TagName="CtlNotification" %>
<%@ Register Assembly="DevExpress.Web.v16.1, Version=16.1.2.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.Web" TagPrefix="dx" %>

<SV:CtlNotification runat="server" ID="CtlNotification" />

<table width="100%">
    <tr>
        <td>
             <div class="page-header page-header-light" style=" background:url('/Images/body_bg.png'); background-repeat:repeat;">			

				<div class="breadcrumb-line breadcrumb-line-light header-elements-md-inline" style=" background:url('/Images/body_bg.png'); background-repeat:repeat; box-shadow: inset 0 0 10px #bcf7f8;">
					<div class="d-flex">
						<div class="breadcrumb" style="width:80%">
							<a href="/cpadmin" class="breadcrumb-item"><i class="icon-home2 mr-2"></i><%=HomeTab %></a>
							<span class="breadcrumb-item active"><a href='<%=EditURL(TabId) %>'><%=tabName %></a></span>
                             <a data-toggle="modal" data-target="#myModal" style=" padding-left:20px; padding-top:10px; padding-bottom:5px;">
                                <img src="/images/admin/config.png" alt="0" border="0" width="16px" />
                            </a>
                            
                                    <!-- Modal -->
                                    <div id="myModal" class="modal fade" role="dialog">
                                      <div class="modal-dialog">

                                        <!-- Modal content-->
                                        <div class="modal-content">
                                          <div class="modal-header">
                                                <h4 class="modal-title"><%=lbModal_Title %></h4>
                                            <button type="button" class="close" data-dismiss="modal">&times;</button>
                                          
                                          </div>
                                          <div class="modal-body">
                                            <table>
                                                <tr>
                                                    <td><%=lbModal_Batchname %></td><td>
                                                        <asp:DropDownList runat="server" ID="cboBatch"></asp:DropDownList>
                                                                       </td>
                                                </tr>
                                                <tr>
                                                    <td>
                                                         <%=lbModel_Createbatch %>
                                                    </td>
                                                    <td>
                                                        <asp:TextBox runat="server" ID="txtBatchName"></asp:TextBox>
                                                    </td>
                                                   
                                                </tr>
                                            </table>
                                          </div>
                                          <div class="modal-footer">
                                              <asp:Button runat="server" ID="btnBatch" Text="Select" OnClick="btnBatch_Click"/>                                           
                                          </div>
                                        </div>

                                      </div>
                                    </div>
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
        <td valign="top">
            <div style="background:#fff; padding:10px; box-shadow: inset 0 0 10px #cacaca;">
            <asp:PlaceHolder ID="phdContent" runat="server"></asp:PlaceHolder>
                      </div>
        </td>
    </tr>
</table>
 
