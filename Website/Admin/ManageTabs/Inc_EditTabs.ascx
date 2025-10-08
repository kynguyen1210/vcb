<%@ Control Language="VB" AutoEventWireup="false" Inherits="SV.Portal.UI.Admin.ManageTabs.Inc_EditTabs,SV.Portal.UI.Admin" %>
<%@ Register Assembly="DevExpress.Web.v16.1, Version=16.1.2.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.Web" TagPrefix="dx" %>
<%@ Register TagPrefix="SV" TagName="Title" Src="~/Controls/ModuleContainer.ascx" %>
<%@ Register TagPrefix="SV" TagName="GroupView" Src="~/Controls/GroupView.ascx" %>

<asp:PlaceHolder ID="phdError" runat="server" />

<asp:UpdateProgress ID="UpdateProgress1" runat="server">
    <ProgressTemplate>
        <img src="/images/loading.gif" alt="Loading" />
        Loading...
    </ProgressTemplate>
</asp:UpdateProgress>
<asp:UpdatePanel ID="UpdatePanel1" UpdateMode="Conditional" runat="server">
    <ContentTemplate>
        <div>
            <table width="100%">
                <tr>
                    <td width="50%" valign="top">
                        <b> Thông tin chung/General information</b>
                        <table border="0" cellpadding="2" cellspacing="1">
           <tr>
                <td class="key">
                    <%=lbTabName %>
                </td>
                <td>
                    <asp:TextBox runat="server" ID="Txt_tabName" Width="300px"></asp:TextBox>
                  
                </td>
            </tr>
                 <tr>
                <td class="key">
                    <%=lbTabName %>(english)
                </td>
                <td>
                    <asp:TextBox runat="server" ID="txtTab_en" Width="300px"></asp:TextBox>
                  
                </td>
            </tr>
            <tr>
                <td>
                     <%=lbDescription %>

                </td>
                <td>
                    <asp:TextBox runat="server" ID="txtDescription" Width="300px"></asp:TextBox>
                 </td>
            </tr>           
            <tr>
                <td class="key">
                   <%=lbParentId %>
                </td>
                <td>
                    <asp:DropDownList ID="ddl_SubPage" DataValueField="TabID" DataTextField="TabName"
                        runat="server" Width="252px" Height="25px" />
                </td>
            </tr>
            <tr>
                <td class="key">
                    Menu
                </td>
                <td>
                    <asp:RadioButtonList ID="rbTypeMenu" runat="server" 
                        RepeatDirection="Horizontal">
                        <asp:ListItem Selected="True" Value="1">Top</asp:ListItem>
                        <asp:ListItem Value="2">Left</asp:ListItem>
                        <asp:ListItem Value="3">Right</asp:ListItem>
                        <asp:ListItem Value="4">Bottom</asp:ListItem>
                        <asp:ListItem Value="0">Other</asp:ListItem>
                    </asp:RadioButtonList>
                </td>
            </tr>
            <tr>
                <td class="key">
                    <%=lbIsVisible %>
                </td>
                <td>
                    <asp:CheckBox ID="cb_visible" Font-Names="Verdana,Arial" Font-Size="8pt" runat="server" />
                </td>
            </tr>
            <tr>
                <td class="key">
                   <%=lbAdminTab %>
                </td>
                <td>
                    <asp:CheckBox ID="cb_Admin" Font-Names="Verdana,Arial" Font-Size="8pt" runat="server" />
                </td>
            </tr>
            <tr>
                <td class="key"><%=lbclass_name %></td>
                <td>
                    <asp:DropDownList ID="cboClass" runat="server" Width="252px" onchange="javascript:ChangeClass()" Height="25px" />
                </td>
            </tr>
            <tr>
                <td width="150" class="key" valign="top" nowrap>
                   Interface
                    <asp:HiddenField ID="hfSelectedSkin" runat="server" />
                </td>
                <td>
                    <asp:DataList ID="dlMasterPage" runat="server" BorderWidth="0px" CellPadding="1"
                        RepeatColumns="3" CellSpacing="0" GridLines="None" Width="100%" RepeatDirection="Horizontal"
                        DataKeyField="DataValue">
                        <ItemTemplate>
                            <div style="height: 150px">
                                <table style="border: solid 1px #ffffff;" cellpadding="0" cellspacing="0">
                                    <tr>
                                        <td align="center" valign="top">
                                            <div style="height: 125px">
                                                <asp:ImageButton CommandName="Select" ToolTip="Select" runat="server" ID="img"
                                                    CommandArgument='<%# Eval("DataValue")%>' AlternateText='<%# Eval("DataText") %>'
                                                    ImageUrl='<%# Eval("DataValue") & ".mini.gif" %>' Width="120px" />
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
                            <div style="height: 170px">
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
                    Frame/Khung
                    <td>
                        <asp:DataList ID="dlContentPane" runat="server" BorderWidth="0px" CellPadding="1"
                            DataKeyField="DataText" RepeatColumns="6" CellSpacing="0" GridLines="None" Width="100%"
                            RepeatDirection="Horizontal">
                            <ItemTemplate>
                                <div style="height: 98px; width: 65px">
                                    <table style="border: solid 1px #ffffff;" cellpadding="0" cellspacing="0">
                                        <tr>
                                            <td align="center" valign="top">
                                                <div style="height: 55px">
                                                    <asp:ImageButton CommandName="Select" runat="server" ID="imgContentPane" CommandArgument='<%# Eval("DataValue")%>'
                                                        ImageUrl='<%# Eval("DataValue") & ".gif" %>' AlternateText='<%# Eval("DataText") %>'
                                                        Width="50px" Height="50px" />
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
                                                    <asp:Image runat="server" ID="imgContentPaneSel" AlternateText='<%#Eval("DataText") %>'
                                                        ImageUrl='<%# Eval("DataValue") & ".gif" %>' Width="50px" Height="50px" /></div>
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
                    </td>
                    <td width="50%" valign="top">
                        <b>Permission</b>
                        <table cellpadding="0" cellspacing="0">
                        <tr>
                            <td>
                                <div class="key">
                                    &nbsp;View</div>
                                <asp:CheckBoxList ID="viewAuthRoles" runat="server">
                                </asp:CheckBoxList></td>
                            <td>
                                <div class="key">
                                    &nbsp;Admin</div>
                                <asp:CheckBoxList ID="adminAuthRoles" runat="server">
                                </asp:CheckBoxList></td>
                        </tr>
                    </table>
                       
                    </td>
                </tr>
            </table>
         <br />
                        <b>Edit module</b>
                            <table class="admintable" width="500px">
                            <tr>
                                <td class="col" style="width: 100px">
                                    Module Type</td>
                                <td>
                                    <asp:DropDownList ID="ddl_ModuleDef" DataValueField="ModuleDefID" DataTextField="FriendlyName"
                                        runat="server" CssClass="form-control" Width="100px" Height="25px" />
                                </td>
                            </tr>
                            <tr>
                                <td class="col">
                                    Pane
                                </td>
                                <td>
                                    <asp:DropDownList ID="ddlPane" runat="server" CssClass="form-control" Width="100px">
                                        <asp:ListItem>RightPane</asp:ListItem>
                                        <asp:ListItem>ContentPane</asp:ListItem>
                                        <asp:ListItem>LeftPane</asp:ListItem>
                                        <asp:ListItem>TopPane</asp:ListItem>
                                        <asp:ListItem>BottomPane</asp:ListItem>
                                    </asp:DropDownList>
                                    Possition/Vị trí
                                    <asp:DropDownList ID="ddlOrder" runat="server" CssClass="form-control" Width="100px">
                                        <asp:ListItem Value="1">Top</asp:ListItem>
                                        <asp:ListItem Value="99">Bottom</asp:ListItem>
                                    </asp:DropDownList>
                                </td>
                            </tr>
                            <tr>
                                <td class="col" style="width: 180px">
                                    Module
                                </td>
                                <td>
                                    <asp:TextBox runat="server" ID="txt_ModuleName" Text="Tên module mới 999" Width="200px"></asp:TextBox>
                                  
                                </td>
                            </tr>
                            <tr>
                                <td>                             
                                </td>
                                <td style="height: 34px">
                                    <asp:LinkButton runat="server" ID="lbtn_AddModule" Text="Thêm module" Image-Url="/images/admin/add.gif" />
                                 
                                </td>
                            </tr>
                        </table>
                        <table>
                            <tr valign="top">
                                <td>
                                    <asp:CheckBox ID="chkEnableEditShowAllTab" Text="Bật chỉnh sửa thông tin các module Hiển Thị Trên Tất Cả Các Trang" Checked="false" runat="server" Font-Bold="true" CssClass="SubHead" />
                                    <p />
                                    <script type="text/javascript">
                                        var chkEnableEditShowAllTab = <%="'#" & chkEnableEditShowAllTab.ClientID & "'"%>;
                                        var grvModule = <%="'#" & grvModule.ClientID & "'"%>;
                                        $j(chkEnableEditShowAllTab).click(function(){
                                            if (this.checked == true){
                                                $j(grvModule + " .__ShowAllTabSelect").removeAttr("disabled");                                                                                                    
                                            }else{
                                                $j(grvModule + " .__ShowAllTabSelect").attr("disabled", "disabled");
                                            }
                                        });
                                    </script>
                                    <asp:GridView ID="grvModule" runat="server" Width="100%" AutoGenerateColumns="False"
                                        CellPadding="4" ForeColor="#333333" GridLines="None" DataKeyNames="ModuleId" CssClass="table table-striped table-bordered dataTable table-hover">
                                        <FooterStyle Font-Bold="True" ForeColor="White" />
                                        <Columns>
                                            <asp:TemplateField>
                                                <ItemTemplate>
                                                    <asp:HiddenField ID="hdfTabId" runat="server" Value='<%#Eval("TabId") %>' />
                                                    <%#IIf((DataBinder.Eval(Container.DataItem, "TabID") < 0), "<img src='/Images/showAllTab.png' alt='Module này hiển thị trên tất cả các trang' />", "")%>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:BoundField DataField="ModuleTitle" HeaderText="Tên Module/Module Name" />
                                            <asp:BoundField DataField="ContentPane" HeaderText="Vị trí hiện tại/Current pane" />
                                            <asp:TemplateField HeaderText="Thay đổi/Change">
                                                <ItemTemplate>
                                                    <asp:DropDownList ID="ddlPaneModule" runat="server" DataValueField="" DataTextField="" CssClass="form-control">
                                                    </asp:DropDownList>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="Thứ tự/Order">
                                                <ItemTemplate>
                                                    <asp:TextBox ID="txtTabOrder" MaxLength="3" Text='<%# DataBinder.Eval(Container.DataItem, "ModuleOrder") %>'
                                                        Width="40" runat="server" CssClass="form-control">
                                                    </asp:TextBox>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:TemplateField>
                                                <ItemTemplate>
                                                    <asp:ImageButton ID="imb_edit" runat="server" AlternateText="Thay đổi thông tin"
                                                        CommandName="imb_edit" ImageUrl="/images/edit.gif" />
                                                </ItemTemplate>
                                                <ItemStyle Width="40px" />
                                            </asp:TemplateField>
                                            <asp:TemplateField>
                                                <ItemTemplate>
                                                    <asp:ImageButton ID="imb_delete" runat="server" AlternateText="Xóa" CommandName="imb_delete"
                                                        ImageUrl="/images/delete.gif" />
                                                </ItemTemplate>
                                                <ItemStyle Width="40px" />
                                            </asp:TemplateField>
                                        </Columns>
                                        <RowStyle CssClass="GridStyleRow" />
                                        <EditRowStyle BackColor="#2461BF" />
                                        <SelectedRowStyle BackColor="#D1DDF1" Font-Bold="True" ForeColor="#333333" />
                                        <PagerStyle BackColor="#2461BF" ForeColor="White" HorizontalAlign="Right" />
                                                                                <AlternatingRowStyle BackColor="White" />
                                    </asp:GridView>
                                </td>
                            </tr>
                           
                        </table>
        </div>
    </ContentTemplate>
</asp:UpdatePanel>
<table style="width: 100%">
    <tr>
        <td style="height: 17px; text-align: right;">
            <dx:ASPxButton ID="btn_UpdateTab" runat="server" Text="Cập nhật/Save" Image-Url="/images/admin/save.png"></dx:ASPxButton>           
             <dx:ASPxButton ID="btn_Cancel" runat="server" Text="Quay lại/Back" Image-Url="/images/admin/back.png"></dx:ASPxButton>
         
        </td>
    </tr>
</table>
<div id='dragDiv' style="border: #6796E9 1px solid; z-index: 1000; visibility: hidden;
    position: absolute; top: 0px; background-color: #fff">
    <div id='handle' class="DragBoxHeader" style="text-align: right;">
        <table cellpadding="0" cellspacing="0">
            <tr>
                <td style="width: 200px;">
                    Interface image &nbsp;&nbsp;</td>
                <td align="right">
                    <a href="javascript: void writeDrag.hide()">
                        <img class='xBox' alt="close box" src="images/close.gif" style="border: 0px; width: 12px;
                            height: 12px;" /></a></td>
            </tr>
        </table>
    </div>
    
</div>
<asp:HiddenField runat="server" ID="hdClass" />
<script type="text/javascript">
    $(document).ready(function () {                    
            var vl = $('#<%=hdClass.ClientID%>').val();
            $.ajax({
                type: "GET",
                dataType: "text",
                data: "code=" + vl,
                url: "/Services/GetClassStyle.ashx",
                success: function (text) {
                    $('#<%=cboClass.ClientID%>').html(text);                   
                }
            }); 

    })
        function ChangeClass() {
            var obj = document.getElementById('<%=cboClass.ClientID %>');
            var vl = obj.options[obj.selectedIndex].value;
            $('#<%=hdClass.ClientID%>').val(vl);
        }
</script>