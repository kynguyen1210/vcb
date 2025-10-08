<%@ Control Language="VB" AutoEventWireup="false" CodeFile="ctlWelcome.ascx.vb" Inherits="SV.Portal.UI.Controls.ctlWelcome" %>
<%@ Register TagPrefix="SV" Namespace="SV.Portal.UI.WebControls" Assembly="SV.Portal.UI.Controls" %>

<div style="background:#4d935b url('/images/bg_vcb_top.png') top left no-repeat; position:fixed; height:80px;top: 0;  left: 0;  z-index: 999;  width: 100%; clear:both;">
    <table width="100%">
        <tr>
            <td valign="top">
                <div class="navbar-brand" style="padding-bottom:2px; padding-top:2px;width:700px;">
            
			<a href="/cpadmin" class="d-inline-block" style="display:inline; clear:both; width:170px; padding-top:10px;">
				<img src="/images/logovcb.png" style="height:40px;" alt="">
			</a>
          
            <div style="padding-top:0PX; text-align:center; padding-bottom:0px; font-weight:bold; font-family:Arial; font-size:20px; clear:both; display:inline; float:right; 
                padding-left:10px; padding-top:10px; color:#fff;"> 
               
               <asp:Label runat="server" ID="lbSystem" Text="HỆ THỐNG BANKING SIMULATION"></asp:Label><br />
                <asp:Label runat="server" ID="Label1" Text="Vietcombank Banking Simulation System" Font-Italic="true" Font-Size="11px" ForeColor="Orange"></asp:Label>
            </div>
		</div>
            </td>
            <td valign="top">
                 <div style="float:left; width:300px; padding-top:5px;"  class="navbar navbar-expand-md">
                <a href="https://www.ufm.edu.vn/" target="_blank">
                     <img src="/images/logo_dhtcmkt.png" alt="" height="60px" />
                </a>
            </div>
            </td>
            <td valign="top">
                	
                <div class="navbar navbar-expand-md">
                    <div style="float:right; padding-top:10px; width:220px;">
			        <ul class="navbar-nav">
                         <li class="nav-item" style="padding-top:15px;">	
                         <asp:ImageButton  runat="server" id="imgVietnamese" OnClick="imgVietnamese_Click" ImageUrl="/Images/vietnamese.png" Width="24px" Height="12px"/>
                         <asp:ImageButton  runat="server" id="imgEnglish" OnClick="imgEnglish_Click" ImageUrl="/Images/english.png" Width="24px" Height="12px"/>
				        </li>    
				        <li class="nav-item dropdown dropdown-user">
					        <a href="#" class="navbar-nav-link d-flex align-items-center dropdown-toggle" data-toggle="dropdown">
						        <img src="/Template/global_assets/images/demo/users/face11.jpg" class="rounded-circle mr-2" height="34" alt="">
						        <span style="color:#fff;"><%= _fullname %></span>
					        </a>

					        <div class="dropdown-menu dropdown-menu-right">						     
					            <asp:LinkButton runat="server" ID="lbThoat" Text="Logout" CssClass="dropdown-item">
                                            <i class="icon-switch2"> <asp:Label runat="server" id="lbExit" Text="Log out"></asp:Label></i>
                                </asp:LinkButton>
                                             
					        </div>
				        </li>
			        </ul>
                    </div>	
		        </div>
            </td>
        </tr>
    </table>
		      
		
</div>
<style>
    .logoutstyle{
        display:inline; clear:both;
    }
</style>
