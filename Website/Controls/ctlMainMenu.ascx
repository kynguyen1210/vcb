<%@ Control Language="VB" AutoEventWireup="false" Inherits="SV.Portal.UI.UserControls.ctlMainMenu, SV.Portal.UI.Controls" %>
<table cellpadding="0" cellspacing="0">
    <tr>
        <td>
            <asp:DataList runat="server" ID="dlTabList" RepeatDirection="Horizontal" CellPadding="0" CellSpacing="0" BorderWidth="0">               
               <ItemStyle  CssClass="menu_item" />
                <ItemTemplate>   
                    <a href='<%#EditUrl(Eval("TabId")) %>'><%#Eval("TabName") %></a>
                    <%--<asp:HyperLink ID="hplTab" Text='<%#Eval("TabName") %>' NavigateUrl='<%#EditUrl(Eval("TabId")) %>' runat="server" />     --%>
                </ItemTemplate>
                <SeparatorStyle CssClass="menu_separate" />    
                <SeparatorTemplate>    
                </SeparatorTemplate>    
            </asp:DataList>
        </td>       
    </tr>
</table>
