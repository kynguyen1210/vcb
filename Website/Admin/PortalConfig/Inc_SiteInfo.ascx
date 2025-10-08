<%@ Control Language="VB" AutoEventWireup="false" Inherits="SV.Portal.UI.Admin.PortalConfig.Inc_SiteInfo,SV.Portal.UI.Admin" %>

<%@ Register Src="~/Controls/ModuleContainer.ascx" TagName="Title" TagPrefix="SV" %>
<%@ Register assembly="DevExpress.Web.v16.1, Version=16.1.2.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" namespace="DevExpress.Web" tagprefix="dx" %>


            <asp:UpdateProgress ID="ProgressDisplay" runat="server">
                <ProgressTemplate>
                    <img alt="Loading" src="/images/loading.gif" />
                    Loading...
                </ProgressTemplate>
            </asp:UpdateProgress>

            <asp:PlaceHolder ID="plhErr" runat="server"></asp:PlaceHolder>
            <table cellpadding="0" style=" width:100%;">
                <tr>
                    <td>
                        <table width="100%" cellpadding="3">
                            <tr>
                                <td class="key" style="width: 150px">
                                    <%=lbSiteName %></td>
                                <td>
                                    <asp:TextBox runat="server" ID="txtSiteName" Width="400px" ></asp:TextBox>
                                </td>

                            </tr>
                            <tr>
                                <td class="key" style="width: 150px">
                                     <%=lbTitle %></td>
                                <td>
                                 
                                    <asp:TextBox runat="server" ID="txtSiteTitle" Width="400px" ></asp:TextBox>
                                </td>
                            </tr>
                            <tr>
                                <td class="key" style="width: 150px" valign="top">
                                    <div class="key" title="Từ khóa viết cách nhau bằng dấu (,). Từ khóa sẽ giúp web site của bạn dễ được tìm kiếm thông qua các công cụ như: Google,Yahoo...">
                                         <%=lbKeyWords %></div>
                                </td>
                                <td>
                                                                       <asp:TextBox runat="server" ID="txb_SiteKeyWord" Width="400px" ></asp:TextBox>
                                </td>
                            </tr>
                            <tr>
                                <td class="key" style="width: 150px" valign="top">
                                     <%=lbDescription %></td>
                                <td>                                
                                    <asp:TextBox runat="server" ID="txtDescription" Width="400px" ></asp:TextBox>
                                </td>
                            </tr>
                            <tr>
                                <td class="key" style="width: 150px; height: 20px;">
                                     <%=lbCreatedDate %></td>
                                <td>
                                    <asp:Label ID="Label5" runat="server" Text="11/11/2007"></asp:Label></td>
                            </tr>
                            <tr>
                                <td class="key" style="width: 150px">
                                     <%=lbMailAdmin %></td>
                                <td>
                                   
                                    <asp:TextBox runat="server" ID="txb_MailAdmin" Width="200px" ></asp:TextBox>
                                </td>
                            </tr>
                            <tr>
                                <td colspan="2">
                                    <asp:UpdatePanel runat="server" ID="upnMasterPage" RenderMode="Block" UpdateMode="Conditional">
                                        <ContentTemplate>
                                            <table cellpadding="0" cellspacing="0" width="100%">
                                                <tr>
                                                    <td width="150" class="key" valign="top" nowrap>
                                                        Interface
                                                        <asp:HiddenField ID="hfSelectedSkin" runat="server" />
                                                    </td>
                                                    <td>
                                                        <asp:DataList ID="dlMasterPage" runat="server" BorderWidth="0px" CellPadding="1"
                                                            RepeatColumns="3" CellSpacing="0" GridLines="None"  RepeatDirection="Horizontal"
                                                            DataKeyField="DataValue" Width="600px">
                                                            <ItemTemplate>
                                                                <div style="height: 150px">
                                                                    <table style="border: solid 1px #ffffff;" cellpadding="0" cellspacing="0">
                                                                        <tr>
                                                                            <td align="center" valign="top">
                                                                                <div style="height: 125px">
                                                                                    <asp:ImageButton CommandName="Select" ToolTip="Select" runat="server" ID="img"
                                                                                        CommandArgument='<%# Eval("DataValue")%>' AlternateText='<%# Eval("DataText") %>' ImageUrl='<%# Eval("DataValue") & ".mini.gif" %>'
                                                                                        Width="120px" />
                                                                                </div>
                                                                            </td>
                                                                        </tr>
                                                                        <tr>
                                                                            <td align="center">
                                                                                <%#Eval("DataText")%>
                                                                            </td>
                                                                        </tr>
                                                                    </table>
                                                                </div>
                                                            </ItemTemplate>
                                                            <SelectedItemTemplate>
                                                                <div style="height: 150px">
                                                                    <table style="border: solid 1px red; background-color: #ebf7fd" cellpadding="0"
                                                                        cellspacing="0">
                                                                        <tr>
                                                                            <td align="center" valign="top">
                                                                                <asp:Image runat="server" ID="img" AlternateText='<%# Eval("DataText")%>' ImageUrl='<%# Eval("DataValue") & ".mini.gif" %>'
                                                                                    Width="120px" /></td>
                                                                        </tr>
                                                                        <tr>
                                                                            <td align="center">
                                                                                <%#Eval("DataText")%>
                                                                            </td>
                                                                        </tr>
                                                                    </table>
                                                                </div>
                                                            </SelectedItemTemplate>
                                                        </asp:DataList>
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <td class="key">
                                                        Framwork
                                                        <td>
                                                            <asp:DataList ID="dlContentPane" runat="server" BorderWidth="0px" CellPadding="1"
                                                                DataKeyField="DataText" RepeatColumns="6" CellSpacing="0" GridLines="None" 
                                                                RepeatDirection="Horizontal" Width="600px">
                                                                <ItemTemplate>
                                                                    <div style="height: 98px; width: 65px">
                                                                        <table style="border: solid 1px #ffffff;" cellpadding="0" cellspacing="0">
                                                                            <tr>
                                                                                <td align="center" valign="top">
                                                                                    <div style="height: 55px">
                                                                                        <asp:ImageButton CommandName="Select" runat="server" ID="imgContentPane" CommandArgument='<%# Eval("DataValue")%>'
                                                                                            ImageUrl='<%# Eval("DataValue") & ".gif" %>' AlternateText='<%# Eval("DataText") %>' Width="50px" Height="50px" />
                                                                                    </div>
                                                                                </td>
                                                                            </tr>
                                                                            <tr>
                                                                                <td align="center">
                                                                                    <%#Eval("DataText")%>
                                                                                </td>
                                                                            </tr>
                                                                        </table>
                                                                    </div>
                                                                </ItemTemplate>
                                                                <SelectedItemTemplate>
                                                                    <div style="height: 98px">
                                                                        <table style="border: solid 1px red; background-color: #ebf7fd" cellpadding="0"
                                                                            cellspacing="0">
                                                                            <tr>
                                                                                <td align="center" valign="top">
                                                                                    <div style="height: 55px">
                                                                                        <asp:Image runat="server" ID="imgContentPaneSel" AlternateText='<%#Eval("DataText") %>' ImageUrl='<%# Eval("DataValue") & ".gif" %>'
                                                                                            Width="50px" Height="50px" /></div>
                                                                                </td>
                                                                            </tr>
                                                                            <tr>
                                                                                <td align="center">
                                                                                    <%#Eval("DataText")%>
                                                                                </td>
                                                                            </tr>
                                                                        </table>
                                                                    </div>
                                                                </SelectedItemTemplate>
                                                            </asp:DataList>
                                                        </td>
                                                </tr>
                                            </table>
                                        </ContentTemplate>
                                    </asp:UpdatePanel>
                                </td>
                            </tr>
                            <tr>
                                <td class="key">
                                    Default page</td>
                                <td>
                                    <asp:DropDownList ID="ddlTabDefault" runat="server" Width="220px" CssClass="form-control">
                                    </asp:DropDownList></td>
                            </tr>
                            <%#Eval("DataText")%>
                            <tr>
                                <td style="vertical-align: top;" class="key">
                                    &nbsp;</td>
                                <td>
                                    <asp:Button runat="server" ID="btnUpdate" Text="Save" Image-Url="/images/admin/save.png"></asp:Button>
                                     <asp:Button runat="server" ID="btnCancel" Text="Cancel" Image-Url="/images/admin/back.png"></asp:Button>             
                                </td>
                            </tr>
                            </table>
                    </td>
                </tr>
            </table>



