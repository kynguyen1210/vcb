<%@ Control Language="VB" AutoEventWireup="false" Inherits="SV.Portal.UI.Admin.PortalConfig.Inc_AdvanceInfo,SV.Portal.UI.Admin" %>
<%@ Register Src="~/controls/GroupView.ascx" TagName="GroupView" TagPrefix="SV" %>
<%@ Register assembly="DevExpress.Web.v16.1, Version=16.1.2.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" namespace="DevExpress.Web" tagprefix="dx" %>
<table style="width:100%;">

                                <tr>
                                    <td class="subhead" style="width: 150px; height: 15px;">
                                        <%=lbLanguages %>
                                    </td>
                                    <td style="height: 15px">
                                        <asp:DropDownList ID="ddlLanguage" runat="server" Height="25px">
                                            <asp:ListItem Selected="True" Text="Tiếng Việt" Value="VI-vn"></asp:ListItem>
                                            <asp:ListItem Text="English" Value="EN-us"></asp:ListItem>
                                        </asp:DropDownList>
                                    </td>
                                </tr>
                                <tr>
                                    <td class="subhead">
                                        <%=lbCacheTime %></td>
                                    <td>
                                        <asp:TextBox ID="txtCacheTime" runat="server" Width="170px">
                                        </asp:TextBox>
                                      
                                        (phút)
                                    </td>
                                </tr>
                                <tr>
                                    <td class="subhead">
                                       <%=lbCurrency %>
                                    </td>
                                    <td>
                                        <asp:DropDownList ID="ddlCurrency" runat="server" Height="25px">
                                            <asp:ListItem Selected="True" Text="Tiền Việt-VNĐ" Value="VND"></asp:ListItem>
                                            <asp:ListItem Text="Dollar-USD" Value="USD"></asp:ListItem>
                                        </asp:DropDownList>
                                        
                                    </td>
                                </tr>
                                <tr>
                                    <td class="subhead">
                                       <%=lbMeasureId %>
                                    </td>
                                    <td>
                                        <asp:DropDownList ID="ddlProductMeasure" runat="server">
                                            <asp:ListItem Selected="True" Text="cái" Value="1"></asp:ListItem>
                                            <asp:ListItem Text="m" Value="2"></asp:ListItem>
                                            <asp:ListItem Text="m2" Value="3"></asp:ListItem>
                                            <asp:ListItem Text="chiếc" Value="4"></asp:ListItem>
                                            <asp:ListItem Text="kg" Value="5"></asp:ListItem>
                                            <asp:ListItem Text="con" Value="6"></asp:ListItem>
                                            <asp:ListItem Text="tá" Value="7"></asp:ListItem>
                                            <asp:ListItem Text="bộ" Value="8"></asp:ListItem>
                                        </asp:DropDownList>
                                    </td>
                                </tr>
                                <tr>
                                    <td class="subhead">
                                        <%=lbProductTab %>
                                    </td>
                                    <td>
                                          <asp:TextBox ID="txtProductTabId" runat="server" Width="170px">
                                        </asp:TextBox>
                                       
                                    </td>
                                </tr>
                                <tr>
                                    <td class="subhead">
                                        <%=lbNewsTab %>
                                    </td>
                                    <td>
                                         <asp:TextBox ID="txtNewTabId" runat="server" Width="170px">
                                        </asp:TextBox>
                                       
                                    </td>
                                </tr>
                                <tr>
                                    <td class="subhead">
                                        <%=lbSearchingTab %>
                                    </td>
                                    <td>
                                        <asp:TextBox ID="txtSearchTabId" runat="server" Width="170px">
                                        </asp:TextBox>
                                      
                                    </td>
                                </tr>                          
                                        <tr style="display:none;">
                                            <td class="subhead" style="width: 150px; height: 15px;">
                                                <%=lbSMS_Services %>
                                            </td>
                                            <td>
                                                   <asp:TextBox ID="txtSMSServiceNumber" runat="server" Width="170px">
                                        </asp:TextBox>
                                                                                                <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="txtSMSServiceNumber"
                                                    Display="Dynamic" ErrorMessage="Nhập số dịch vụ" ValidationGroup="SMSValidate"></asp:RequiredFieldValidator>
                                            </td>
                                        </tr>
                                        <tr>
                                            <td class="subhead" style="width: 150px; height: 15px;">
                                                <%=lbSMS_Account %>
                                            </td>
                                            <td>
                                                     <asp:TextBox ID="txtSMSUsername" runat="server" Width="170px">
                                        </asp:TextBox>
                                                    <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ControlToValidate="txtSMSUsername"
                                                    Display="Dynamic" ErrorMessage="Nhập tài khoản nhắn tin" ValidationGroup="SMSValidate"></asp:RequiredFieldValidator>
                                            </td>
                                        </tr>
                                        <tr>
                                            <td class="subhead" style="width: 150px; height: 15px;">
                                             <%=lbSMS_Password %>
                                            </td>
                                            <td>
                                                      <asp:TextBox ID="txtSMSPassword" runat="server" Width="170px" Password="True">
                                        </asp:TextBox>
                                                                                               <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" ControlToValidate="txtSMSPassword"
                                                    Display="Dynamic" ErrorMessage="Nhập mật khẩu" ValidationGroup="SMSValidate"></asp:RequiredFieldValidator>
                                            </td>
                                        </tr>
                                        <tr>
                                            <td></td>
                                            <td>
                            
            <asp:Button runat="server" ID="btnUpdate" Text="Save" Image-Url="/images/admin/save.png"></asp:Button>
            <asp:Button runat="server" ID="btnCancel" Text="Cancel" Image-Url="/images/admin/back.png"></asp:Button>
             
                                                <br />
                                            </td>
                                        </tr>
                                    </table>
                            