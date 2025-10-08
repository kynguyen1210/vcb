<%@ Control Language="VB" AutoEventWireup="false" CodeFile="Inc_LogList.ascx.vb"
    Inherits="SV.Portal.UI.Modules.Login.Inc_CreateUser" %>

<script type="text/javascript">
    function SelectAllCheckboxes(chk) {
        $j('#<%=grvCategory.ClientID %> >tbody >tr >td:nth-child(2)').find("input:checkbox").attr('checked', chk.checked);
    }

    function CheckSelectAtLeastOne() {
        var checked = false;
        $j('#<%=grvCategory.ClientID %> >tbody >tr >td:nth-child(2)').find("input:checkbox").each(function () {
            if (this.checked) {
                checked = true;
            }
        });
        if (checked == false) {
            alert('Hãy chọn ít nhất 1 danh mục để thao tác');
            return false;
        } else {
            return true;
        }

    }
</script>
<asp:GridView ID="grvCategory" CssClass="table table-striped table-bordered dataTable table-hover" runat="server" 
AutoGenerateColumns="False" GridLines="None">
    <RowStyle CssClass="row0" />
    <AlternatingRowStyle CssClass="row1" />
    <Columns>
        <asp:TemplateField HeaderText="#">
            <ItemTemplate>
                <%# Container.DataItemIndex + 1 %>
            </ItemTemplate>
        </asp:TemplateField>
        <asp:TemplateField>
            <HeaderTemplate>
                <asp:CheckBox ID="chkAll" AutoPostBack="false" onclick="javascript:SelectAllCheckboxes(this);" runat="server" />
            </HeaderTemplate>
            <ItemTemplate>
                <asp:CheckBox ID="chkEdit" runat="server" />
            </ItemTemplate>
        </asp:TemplateField>
        
         <asp:TemplateField HeaderText="User" >
            <ItemTemplate>
               <%# Eval("UserName")%>
                        </ItemTemplate>
           
        </asp:TemplateField>       
        <asp:TemplateField HeaderText="Giờ" >
            <ItemTemplate>
                 <%# Eval("DateTime")%>
                 <asp:HiddenField runat="server" ID="hdUser" Value='<%#eval("UserId") %>' />
                 <asp:HiddenField runat="server" ID="hdTab" Value='<%#eval("Tabid") %>' />
                 <asp:HiddenField runat="server" ID="hdSession" Value='<%#eval("SessionId") %>' />

            </ItemTemplate>
            
        </asp:TemplateField>
        <asp:TemplateField HeaderText="Trình duyệt" >
            <ItemTemplate>
                 <%# Eval("UserAgent")%>
            </ItemTemplate>
           
        </asp:TemplateField>
         <asp:TemplateField HeaderText="Liên kết" >
            <ItemTemplate>
                 <%# Eval("Url")%>
            </ItemTemplate>
            </asp:TemplateField>           
             <asp:TemplateField HeaderText="IP" >
            <ItemTemplate>
                 <%# Eval("UserHostAddress")%>
            </ItemTemplate>
            </asp:TemplateField>
             
       </Columns>
</asp:GridView>

