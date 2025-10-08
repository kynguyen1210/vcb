<%@ Control Language="VB" AutoEventWireup="false" Inherits="SV.Portal.UI.Admin.PortalConfig.Inc_CompanyInfo,SV.Portal.UI.Admin" %>
<%@ Register Assembly="DevExpress.Web.v16.1, Version=16.1.2.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.Web" TagPrefix="dx" %>



<asp:PlaceHolder ID="plhErr" runat="server"></asp:PlaceHolder>

    <table style="width:100%;">
        <tr>
            <td >
               <%= lbName %></td>
            <td>
                <asp:Textbox ID="txb_CompanyName" runat="server" Width="400px"></asp:Textbox>               
                <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ControlToValidate="txb_CompanyName"
                    CssClass="NormalRed" Display="Dynamic" ErrorMessage="Bạn cần nhập tên công ty"
                    ForeColor="Brown" SetFocusOnError="True" ValidationGroup="RegSite"></asp:RequiredFieldValidator>               
            </td>
        </tr>        
        <tr valign="top">
            <td>
                <%= lbSlogan %>
            </td>
            <td>
                 <asp:Textbox ID="txb_CompanySlogan" runat="server" Width="400px"></asp:Textbox>  
                
            </td>
        </tr>
        <tr valign="top">
            <td>    
                <%= lbAddress %></td>
            <td>
                  <asp:Textbox ID="txb_CompanyAddress" runat="server" Width="400px"></asp:Textbox>  
                <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" ControlToValidate="txb_CompanyAddress"
                    CssClass="NormalRed" Display="Dynamic" ErrorMessage="Bạn cần nhập địa chỉ" ForeColor="Brown"
                    SetFocusOnError="True" ValidationGroup="RegSite"></asp:RequiredFieldValidator></td>
        </tr>
        <tr>
            <td>
                 <%= lbPhone %></td>
            <td>
                 <asp:Textbox ID="txb_CompanyPhone" runat="server" Width="400px"></asp:Textbox>                 
                <asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" ControlToValidate="txb_CompanyPhone"
                    CssClass="NormalRed" Display="Dynamic" ErrorMessage="Bạn cần nhập số điện thoại"
                    ForeColor="Brown" SetFocusOnError="True" ValidationGroup="RegSite"></asp:RequiredFieldValidator></td>
        </tr>
        <tr valign="top">
            <td>
                 <%= lbFax %></span>
            </td>
            <td>
                 <asp:Textbox ID="txb_CompanyFax" runat="server" Width="400px"></asp:Textbox>             
            </td>
        </tr>
        <tr valign="top">
            <td>
                <%= lbEmail %></td>
            <td>
                <asp:Textbox ID="txb_CompanyEmail" runat="server" Width="400px"></asp:Textbox>                 
                <asp:RequiredFieldValidator ID="RequiredFieldValidator5" runat="server" ControlToValidate="txb_CompanyEmail"
                    CssClass="NormalRed" Display="Dynamic" ErrorMessage="Bạn cần nhập địa chỉ email"
                    ForeColor="Brown" SetFocusOnError="True" ValidationGroup="RegSite"></asp:RequiredFieldValidator>
                <asp:RegularExpressionValidator ID="valid_backupemail" runat="server" ControlToValidate="txb_CompanyEmail"
                    CssClass="NormalRed" Display="Dynamic" ErrorMessage="Địa chị email không chính xác"
                    ForeColor="Brown" SetFocusOnError="True" ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*"
                    ValidationGroup="RegSite"></asp:RegularExpressionValidator></td>       
                <tr valign="top">
                    <td>
                         <%= lbMST %>
                    </td>
                    <td>
                         <asp:Textbox ID="txb_CompanyMST" runat="server" Width="400px"></asp:Textbox>                         
                        <asp:CompareValidator ID="CompareValidator1" runat="server" ControlToValidate="txb_CompanyMST"
                            ErrorMessage="Định dạng không đúng" ForeColor="Brown" Operator="DataTypeCheck"
                            SetFocusOnError="True" Type="Double" ValidationGroup="RegSite"></asp:CompareValidator></td>
                </tr>
                <tr valign="top">
                    <td>
                        <%= lbNumBankAcc %>
                    </td>
                    <td>
                          <asp:Textbox ID="txb_CompanyBankAcc" runat="server" Width="400px"></asp:Textbox>                         
                        <asp:CompareValidator ID="CompareValidator2" runat="server" ControlToValidate="txb_CompanyBankAcc"
                            ErrorMessage="Định dạng không đúng" ForeColor="Brown" Operator="DataTypeCheck"
                            SetFocusOnError="True" Type="Double" ValidationGroup="RegSite"></asp:CompareValidator></td>
                </tr>
                <tr valign="top">
                    <td>
                         <%= lbNameBankAcc %>
                    </td>
                    <td>
                         <asp:Textbox ID="txb_CompanyBankAccName" runat="server" Width="400px"></asp:Textbox>                        
                    </td>
                </tr>
                <tr valign="top">
                    <td>
                         <%= lbBankName %>
                    </td>
                    <td>
                        <asp:Textbox ID="txb_CompanyBankName" runat="server" Width="400px"></asp:Textbox>                       
                    </td>
                </tr>
                <tr valign="top">
                    <td>
                        &nbsp;</td>
                    <td>
                        <asp:Button runat="server" ID="btnUpdate" Text="Save" Image-Url="/images/admin/save.png"></asp:Button>
                         <asp:Button runat="server" ID="btnCancel" Text="Cancel" Image-Url="/images/admin/save.png"></asp:Button>                
                    </td>
                </tr>
            </table>       
