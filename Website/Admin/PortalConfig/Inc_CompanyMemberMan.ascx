<%@ Control Language="VB" AutoEventWireup="false" Inherits="SV.Portal.UI.Admin.PortalConfig.Inc_CompanyMemberMan,SV.Portal.UI.Admin" %>
<%@ Register Assembly="DevExpress.Web.v16.1, Version=16.1.2.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.Web" TagPrefix="dx" %>


<asp:PlaceHolder ID="plhErr" runat="server"></asp:PlaceHolder>
<div style=" width:100%;">
        
    <asp:GridView runat="server" ID="dlMemberList" Width="100%" AutoGenerateColumns="False" BackColor="White" BorderColor="#CCCCCC" BorderStyle="None" BorderWidth="1px" CellPadding="3">
       <Columns>
           <asp:TemplateField HeaderText="Member Name/Tên thành viên">
               <ItemTemplate>
                  <asp:LinkButton  ID="lbtFullName" runat="server" Text='<%# Eval("FullName") %>' CommandName="edit"
                            CssClass="SiteLink" CommandArgument='<%# Eval("ID") %>' ToolTip="Sửa thông tin thành viên" ></asp:LinkButton>
               </ItemTemplate>                 
           </asp:TemplateField>
            <asp:TemplateField HeaderText="Position/Chức vụ">
               <ItemTemplate>
                  <%# Eval("Position") %>
               </ItemTemplate>                 
           </asp:TemplateField>
            <asp:TemplateField HeaderText="Company Phone/ĐT công ty">
               <ItemTemplate>
                  <%# Eval("CompanyPhone") %>
               </ItemTemplate>                 
           </asp:TemplateField>
            <asp:TemplateField HeaderText="Mobile">
               <ItemTemplate>
                 <%# Eval("Mobile") %>
               </ItemTemplate>                 
           </asp:TemplateField>
            <asp:TemplateField HeaderText="Home Phone">
               <ItemTemplate>
                  <%# Eval("HomePhone") %>
               </ItemTemplate>                 
           </asp:TemplateField>
            <asp:TemplateField HeaderText="Email">
               <ItemTemplate>
                  <%# Eval("Email") %>
               </ItemTemplate>                 
           </asp:TemplateField>
       </Columns>
        <FooterStyle BackColor="White" ForeColor="#000066" />
        <HeaderStyle BackColor="#006699" Font-Bold="True" ForeColor="White" />
        <PagerStyle BackColor="White" ForeColor="#000066" HorizontalAlign="Left" />
        <RowStyle ForeColor="#000066" />
        <SelectedRowStyle BackColor="#669999" Font-Bold="True" ForeColor="White" />
        <SortedAscendingCellStyle BackColor="#F1F1F1" />
        <SortedAscendingHeaderStyle BackColor="#007DBB" />
        <SortedDescendingCellStyle BackColor="#CAC9C9" />
        <SortedDescendingHeaderStyle BackColor="#00547E" />
     </asp:GridView>
           
    <div style="padding-left:3px; width:300px; right:0px; padding-top:10px; padding-bottom:10px;">
           <asp:Button runat="server" ID="btnNew" Text="Add New" Image-Url="/images/admin/add.gif"></asp:Button>


      </div>
</div>
<br />

        <b>Detail information</b>
    <table style="width:100%;">
        <tr valign="top">
            <td>
               <%=lbFullName %></td>
            <td>
                <asp:TextBox runat="server" ID="txtFullName" Width="400px"></asp:TextBox>
               
                <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ControlToValidate="txtFullName"
                    CssClass="NormalRed" Display="Dynamic" ErrorMessage="Bạn cần nhập tên thành viên công ty"
                    ForeColor="Brown" SetFocusOnError="True" ValidationGroup="RegSite"></asp:RequiredFieldValidator>
                <asp:HiddenField ID="hdMemberID" runat="server" />
            </td>
        </tr>
        <tr valign="top">
            <td>
                 <%=lbPosition %>
            </td>
            <td>
                 <asp:TextBox runat="server" ID="txtPosition" Width="400px"></asp:TextBox>
               
            </td>
        </tr>
        <tr valign="top">
            <td>
               <%=lbCompanyPhone %>
            </td>
            <td>
                  <asp:TextBox runat="server" ID="txtCompanyPhone" Width="400px"></asp:TextBox>
              
            </td>
        </tr>
        <tr valign="top">
            <td>
                <%=lbHomePhone %>
            </td>
            <td>
                <asp:TextBox runat="server" ID="txtHomePhone" Width="400px"></asp:TextBox>
               
            </td>
        </tr>
        <tr valign="top">
            <td>
                 <%=lbMobile %>
            </td>
            <td>
                <asp:TextBox runat="server" ID="txtMobile" Width="400px"></asp:TextBox>
               
            </td>
        </tr>
        <tr valign="top">
            <td>
                 <%=lbEmail %>
            </td>
            <td>
                <asp:TextBox runat="server" ID="txtEmail" Width="400px"></asp:TextBox>
              
            </td>
        </tr>
        <tr>
            <td>
            </td>
            <td>
                 <asp:Button runat="server" ID="btnUpdate" Text="Save" Image-Url="/images/admin/save.png"></asp:Button>
                 <asp:Button runat="server" ID="btnCancel" Text="Cancel" Image-Url="/images/admin/back.png"></asp:Button>
                 <asp:Button runat="server" ID="btnDelete" Text="Delete" Image-Url="/images/admin/delete.gif"></asp:Button>                
            </td>
        </tr>
    </table>

