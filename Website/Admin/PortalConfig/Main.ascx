<%@ Control Language="VB" AutoEventWireup="false" Inherits="SV.Portal.UI.Admin.PortalConfig.Main,SV.Portal.UI.Admin " %>
<%@ Register TagPrefix="SV" TagName="Tab" Src="~/Controls/Tabs.ascx"%>
<%@ Register TagPrefix="SV" TagName="Title" Src="~/Controls/ModuleContainer.ascx"%>

 <div class="page-header page-header-light">			

				<div class="breadcrumb-line breadcrumb-line-light header-elements-md-inline">
					<div class="d-flex">
						<div class="breadcrumb">
							<a href="/cpadmin" class="breadcrumb-item"><i class="icon-home2 mr-2"></i><%=HomeTab %></a>
							<span class="breadcrumb-item active"><%=Currenttab %></span>
						</div>

						<a href="#" class="header-elements-toggle text-default d-md-none"><i class="icon-more"></i></a>
					</div>					
				</div>

     <nav class="navbar navbar-expand-lg navbar-light bg-light"> 
  <div class="collapse navbar-collapse" id="navbarNavAltMarkup">
    <div class="navbar-nav">
      <a class="nav-item nav-link active" href="<%=EditURL(TabId, "action=sitesetting") %>"><%=CommonInfor %></a>       
      <a class="nav-item nav-link" href="<%=EditURL(TabId, "action=company") %>"><%= EnterpriseInfor %></a>
      <a class="nav-item nav-link" href="<%=EditURL(TabId, "action=member") %>"><%=MemberInor %></a>
      <a class="nav-item nav-link" href="<%=EditURL(TabId, "action=othersetting") %>"><%=AdvancedInfor %></a>
    </div>
  </div>
</nav>
</div>
	<div style="padding-top:10px">
<asp:PlaceHolder ID="phdContent" runat="server"></asp:PlaceHolder>
</div>