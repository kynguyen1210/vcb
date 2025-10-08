<%@ Control Language="VB" AutoEventWireup="false" Inherits="SV.Portal.UI.Admin.ManageTabs.Main,SV.Portal.UI.Admin" %>
 <div class="page-header page-header-light">			

				<div class="breadcrumb-line breadcrumb-line-light header-elements-md-inline">
					<div class="d-flex">
						<div class="breadcrumb">
							<a href="/cpadmin" class="breadcrumb-item"><i class="icon-home2 mr-2"></i><%=HomeTab %></a>
							<span class="breadcrumb-item active"><%=CurrentTab %></span>
						</div>

						<a href="#" class="header-elements-toggle text-default d-md-none"><i class="icon-more"></i></a>
					</div>
				</div>
			</div>
<div>  
  <asp:PlaceHolder ID="phdContent" runat="server"></asp:PlaceHolder>
</div>
