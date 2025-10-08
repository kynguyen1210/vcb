<%@ Control Language="VB" AutoEventWireup="false" Inherits="SV.Portal.UI.Admin.ManageUsers.Main,SV.Portal.UI.Admin" %>
<%@ Register TagPrefix="SV" TagName="Toolbox" Src="~/Controls/Admin/CtlToolbox.ascx" %>
<%@ Register Src="~/Controls/Admin/CtlNotification.ascx" TagPrefix="SV" TagName="CtlNotification" %>

<SV:CtlNotification runat="server" ID="CtlNotification" />
            <div class="page-header page-header-light">			

				<div class="breadcrumb-line breadcrumb-line-light header-elements-md-inline">
					<div class="d-flex">
						<div class="breadcrumb" style="width:80%">
							<a href="/cpadmin" class="breadcrumb-item"><i class="icon-home2 mr-2"></i><%= HomeTab %></a>
							<span class="breadcrumb-item active"><%=Currenttab %></span>
						</div>
					    <div style="float:right; display:inline; width:300px">
						    <SV:Toolbox ID="toolbox" runat="server"/>
					    </div>
					</div>
				</div>
			</div>
<asp:PlaceHolder ID="phdContent" runat="server"></asp:PlaceHolder>
