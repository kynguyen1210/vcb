<%@ Control Language="VB" AutoEventWireup="false" CodeFile="ctlMenuTop.ascx.vb"
    Inherits="SV.Portal.UI.UserControls.ctlWebControlMenu2" %>


<div class="sidebar sidebar-dark sidebar-main sidebar-expand-md" style="background: #fff;box-shadow: inset 0 0 10px #808080; width:250px;" runat="server" id="divLeft">
<!-- Sidebar mobile toggler -->
	
			<!-- Sidebar content -->
			<div class="sidebar-content">



				<!-- Main navigation -->
				<div class="card card-sidebar-mobile">
					<ul class="nav nav-sidebar" data-nav-type="accordion">

						<!-- Main -->
						<li class="nav-item-header"><div class="text-uppercase font-size-xs line-height-xs"></div> <i class="icon-menu" title="Main"></i></li>
						<li class="nav-item">
							<a href="/cpadmin" class="nav-link">
								<i class="icon-home4"></i>
								<span>
									<%=Dashboardname %>
								</span>
							</a>
						</li>
                        <asp:Repeater runat="server" ID="rptTab">
                            <ItemTemplate>
                          
                             <asp:Panel runat="server" Visible='<%# IIf(lineage.Contains("/" & Eval("TabId") & "/"), True, False) %>'>
                            <li class='nav-item nav-item-submenu nav-item-open'>
							<a href='<%# getUrl(Eval("TabId"), Eval("TabName")) %>' class="nav-link">
                                <i class='<%#Eval("class_name") %>'></i> 
                                <span style="color:#333;"><%#GetTabName(Eval("TabName"), Eval("TabName_en")) %></span>
							</a>
							<ul class="nav nav-group-sub" data-submenu-title='<%# GetTabName(Eval("TabName"), Eval("TabName_en")) %>' style="display:block;">
								<asp:Repeater runat="server" ID="rptSubTab" DataSource='<%#getSubTab(Eval("TabId")) %>'>
                                    <ItemTemplate>                                
                                        <li class='<%# If(Eval("GetChild").ToString() = "0", "nav-item", If(lineage.Contains("/" & Eval("TabID") & "/"), "nav-item nav-item-submenu nav-item-open", "nav-item nav-item-submenu")) %>'>
                                            <a href='<%# getUrl(Eval("TabId"), Eval("TabName")) %>' class="nav-link">
                                                <%#GetTabName(Eval("TabName"), Eval("TabName_en")) %>
                                            </a>
                                              <%# gethtmlSubItem(Eval("TabId"), Eval("GetChild")) %> 
                                        </li>       
                                    </ItemTemplate>
								</asp:Repeater>
							</ul>
						    </li>
                            </asp:Panel>
                            <asp:Panel runat="server" Visible='<%# IIf(lineage.Contains("/" & Eval("TabId") & "/"), False, True) %>'>
                            <li class='nav-item nav-item-submenu'>
							<a href='<%# getUrl(Eval("TabId"), Eval("TabName")) %>' class="nav-link">
                                <i class='<%#Eval("class_name") %>'></i> 
                                <span style="color:#333;"><%#GetTabName(Eval("TabName"), Eval("TabName_en")) %></span>
							</a>
							<ul class="nav nav-group-sub" data-submenu-title='<%# GetTabName(Eval("TabName"), Eval("TabName_en")) %>' style="display:none;">
								<asp:Repeater runat="server" ID="Repeater1" DataSource='<%#getSubTab(Eval("TabId")) %>'>
                                    <ItemTemplate>                                
                                        <li class='<%# If(Eval("GetChild").ToString() = "0", "nav-item", If(lineage.Contains("/" & Eval("TabID") & "/"), "nav-item nav-item-submenu nav-item-open", "nav-item nav-item-submenu")) %>'>
                                            <a href='<%# getUrl(Eval("TabId"), Eval("TabName")) %>' class="nav-link">
                                                <%#GetTabName(Eval("TabName"), Eval("TabName_en")) %>
                                            </a>
                                              <%# gethtmlSubItem(Eval("TabId"), Eval("GetChild")) %> 
                                        </li>       
                                    </ItemTemplate>
								</asp:Repeater>
							</ul>
                            </asp:Panel>
                            
                            </ItemTemplate>
                        </asp:Repeater>
					</ul>
				</div>		

			</div>		

</div>



