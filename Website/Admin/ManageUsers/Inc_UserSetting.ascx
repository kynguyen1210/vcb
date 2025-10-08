<%@ Control Language="VB" AutoEventWireup="false" Inherits="SV.Portal.UI.Admin.ManageUsers.inc_UserSetting,SV.Portal.UI.Admin" %>

<%@ Register assembly="DevExpress.Web.v16.1, Version=16.1.2.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" namespace="DevExpress.Web" tagprefix="dx" %>
<%--<%@ Register TagPrefix="SV" TagName="DropDownList" Src="~/Controls/CountryDropDownList.ascx"%>--%>
<%@ Register TagPrefix="SV" TagName="GroupView" Src="~/Controls/Groupview.ascx"%>

<%@ Register TagPrefix="SV" TagName="Title" Src="~/Controls/ModuleContainer.ascx"%>
<%@ Register Src="~/Controls/Admin/CtlNotification.ascx" TagPrefix="SV" TagName="CtlNotification" %>

<SV:Title runat="server" id="Title1" Hiden="false" Type="module" Title="Thông tin tài khoản"/>
<SV:CtlNotification runat="server" ID="CtlNotification" />
<div class="pane_input">
    <table>
    <tr>
        <td valign="top" colspan="2">
            <table width="100%">
                <tr>
                    <td style="width:177px; height: 22px;">
                        <%= lbUserName %></td>
                    <td>
                        <asp:TextBox ID="txtUsername" runat="server" Font-Bold="True" ForeColor="Maroon"></asp:TextBox></td>
                </tr>
                <tr>
                    <td style="width: 177px; height: 26px;">
                        <%= lbFullName %></td>
                    <td style="height: 26px">
                        
                        <asp:TextBox ID="txtFullName" runat="server" Width="151px" CssClass="TextInput" MaxLength="20"></asp:TextBox>&nbsp; 
               </tr>
                <tr>
                    <td style="width: 177px; height: 26px;">
                       <%= lbStudentCode %></td>
                    <td style="height: 26px">
                        
                        <asp:TextBox ID="txtStudentCode" runat="server" Width="151px" CssClass="TextInput" MaxLength="20"></asp:TextBox>&nbsp; 
               </tr>
                <tr>
                    <td style="width: 177px; height: 26px;">
                        <%= lbEmail %></td>
                    <td style="height: 26px">
                        <asp:TextBox ID="txtEmail" runat="server" CssClass="TextInput" MaxLength="30" Width="151px"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="Require_Email" runat="server" ControlToValidate="txtEmail"
                            CssClass="NormalRed" Display="Dynamic" ErrorMessage="Bạn cần nhập email" ForeColor="Brown" SetFocusOnError="True" EnableTheming="True" ValidationGroup="CheckInput"></asp:RequiredFieldValidator>
                        <asp:RegularExpressionValidator ID="valid_email" runat="server" ControlToValidate="txtEmail"
                            CssClass="NormalRed" Display="Dynamic" ErrorMessage="Địa chỉ email không chính xác"
                            ForeColor="Brown" ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*" SetFocusOnError="True" ValidationGroup="CheckInput"></asp:RegularExpressionValidator></td>
                </tr>
                <tr>
                    <td style="width: 177px; height: 22px;">
                        <%= lbSex %></td>
                    <td>
                        <asp:DropDownList ID="ddlGender" runat="server" Height="25px">
                            <asp:ListItem Value="1">Nam</asp:ListItem>
                            <asp:ListItem Value="0">Nữ</asp:ListItem>
                        </asp:DropDownList></td>
                </tr>
                <tr>
                    <td style="width: 177px; height: 22px;">
                        <%= lbJoinedDate %></td>
                    <td style="height: 22px">
                        <asp:Label ID="lbDateCreate" runat="server"></asp:Label></td>
                </tr>
                <tr>
                    <td style="width: 177px; height: 22px;">
                        <%= lbLastVisit %></td>
                    <td>
                        <asp:Label ID="lbLastestLogin" runat="server"></asp:Label></td>
                </tr>
                
                                 <tr>
                    <td style="width: 177px; height: 24px;">
                        <%= lbIsVerified %></td>
                    <td >
                        <asp:DropDownList ID="ddl_IsVerified" runat="server" Width="161px" Height="25px">
                        <asp:ListItem  Text="Chưa x&#225;c thực" Value ="0" ></asp:ListItem>
                        <asp:ListItem  Text="Th&#244;ng tin đ&#227; x&#225;c thực" Value ="1" ></asp:ListItem>
                        </asp:DropDownList>&nbsp;
                        <asp:Button runat="server" ID="btn_Verified" Text="Save" />
                      
                    </td>
                </tr>
                
                <tr>
                    <td valign="top" style="width: 177px; height: 24px;">
                        <%= lbSuspended %></td>
                    <td>
                        <asp:DropDownList ID="ddl_UpdateSuspend" runat="server" Width="161px" Height="25px">
                            <asp:ListItem Text="Mở tài khoản" Value="0"></asp:ListItem>
                            <asp:ListItem Text="Khóa tài khoản" Value="1"></asp:ListItem>
                        </asp:DropDownList>
                          <asp:Button runat="server" ID="btn_Suspend" Text="Open/Lock" Theme="DevEx" Image-Url="/images/admin/save.png" />                    
                       
                        <asp:TextBox ID="txb_SuspendReason" runat="server" Width="159px" Text="Reason">

                        </asp:TextBox>&nbsp;&nbsp;
                    </td>
                </tr>
                
                
            </table>
        </td>
        <td valign="top">
             <table width="100%">
                    <tr><td style="width: 177px">
                        <%= lbAddress %></td><td>
                            <asp:TextBox ID="txtAddress" runat="server" Width="316px" CssClass="TextInput" MaxLength="100"></asp:TextBox></td></tr>
                    <tr>
                        <td style="width: 177px; height: 26px;">
                            <%= lbPhoneNumber %></td>
                        <td style="height: 26px">
                            <asp:TextBox ID="txtPhoneNumber" runat="server" Width="155px" CssClass="TextInput" MaxLength="20"></asp:TextBox></td>
                    </tr>             
                    <tr>
                        <td>
                       <%= lbLanguageFile %></td><td>
                            <asp:DropDownList ID="ddlLanguages" runat="server" Height="25px">
                                <asp:ListItem Value="en-US">English</asp:ListItem>
                                <asp:ListItem Value ="vi-VN">Việt nam</asp:ListItem>
                            </asp:DropDownList>
                        </td>
                    </tr>
                 <tr>
                     <td>
                         <%= lbParentId %>
                     </td>
                     <td>
                         <asp:DropDownList ID="cboParent" runat="server">
                            </asp:DropDownList>
                     </td>
                 </tr> 
                              
                </table> 
             <table width="100%">
            
                <tr>
                    <td style="width: 177px">
                    </td>
                    <td>
                        <asp:PlaceHolder ID="plhPasswordMessage" runat="server"></asp:PlaceHolder>
                    </td>
                </tr>
               
                <tr><td style="height: 26px; width: 177px;">
                    New Password</td><td style="height: 26px">
                    <asp:TextBox ID="txtNewPassword" runat="server" TextMode="Password" Width="155px" CssClass="TextInput" MaxLength="30">30</asp:TextBox>
                        <asp:RequiredFieldValidator ID="vldNewPassword" runat="server" ControlToValidate="txtNewPassword"
                            ErrorMessage="Nhập mật khẩu mới" ValidationGroup="vldChangePassword" CssClass="NormalRed" ForeColor="Brown"></asp:RequiredFieldValidator></td></tr>
                <tr><td style="width: 177px">
                    Confirm Password</td><td>
                    <asp:TextBox ID="txtConfirm" runat="server" TextMode="Password" Width="155px" CssClass="TextInput" MaxLength="30">30</asp:TextBox>
                        <asp:CompareValidator ID="vldConfNewPassword" runat="server" ControlToCompare="txtNewPassword"
                            ControlToValidate="txtConfirm" ErrorMessage="Mật khẩu xác nhập không trùng với mật khẩu mới"
                            ValidationGroup="vldChangePassword" CssClass="NormalRed" ForeColor="Brown"></asp:CompareValidator></td></tr>
               
                
                <tr>
                    <td style="width: 177px">
                    </td>
                    <td>                  
                         <asp:Button ID="lbtUpdatePassword" runat="server" Text="Change password" Height="25px" />
                        
                    </td>
                </tr>
                
              
            </table>
        </td>
    </tr> 
 
  </table>

                

                

     

    </div>

