<%@ Control Language="VB" AutoEventWireup="false" CodeFile="Register.ascx.vb" Inherits="SV.Portal.UI.Modules.Login.Register" %>

<center>
<asp:Panel ID="plMsg" runat="server" Visible="false" Width="100%">
    <table width="100%">
        <tr>
            <td align="center" class="SubHead">
                <asp:Image ID="imgMsg" runat="server" ImageUrl="~/images/green-ok.gif" />
            </td>
        </tr>
        <tr>
            <td align="center">
                <asp:Label runat="server" ID="lblMsg" Text="Tài khoản chưa được tạo. Bạn vui lòng làm lại"></asp:Label>
            </td>
        </tr>
        <tr>
            <td align="center" >
                  <asp:Button ID="cmdTrove" runat="server" Text="Trở về" CssClass="Button " CausesValidation="False" />
            </td>
        </tr>
    </table>
</asp:Panel>
<asp:Panel ID="plDetail" runat="server">
    <table width="600" cellspacing="10px" cellpadding="0">
        <tr>
            <td class="SubHead" colspan="2" align="left">
                Thông tin tài khoản đăng kí</td>
        </tr>
        <tr>
            <td align="right" style="width: 150px;" valign="top">
                Tên đăng nhập&nbsp;</td>
            <td align="left" style="width: 450px;">
                <asp:TextBox ID="txtUserName" runat="server" CssClass="NormalTextBox" Width="50%"
                    MaxLength="99"></asp:TextBox><span style="color: red">(*)</span>&nbsp;
                <asp:ImageButton ID="cmdCheckUser" runat="server" ImageUrl="~/images/ok.png" CausesValidation="False" ToolTip="Kiểm tra Username đã tồn tại chưa?" />
                <br />
                <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="txtUserName"
                    Display="Dynamic" ErrorMessage="Cần nhập thông tin"></asp:RequiredFieldValidator>
                <asp:Label ID="lblUsername" runat="server" Visible="False"></asp:Label></td>
        </tr>
        <tr>
            <td align="right" valign="top">
                Địa chỉ email&nbsp;</td>
            <td align="left">
                <asp:TextBox ID="txtEmail" runat="server" CssClass="NormalTextBox" Width="50%" MaxLength="99"></asp:TextBox><span
                    style="color: red">(*)</span>
                <br />
                <asp:Label ID="Label2" runat="server" CssClass="NormalFooter">Nhập chính xác email, thông tin kích hoạt sẽ được gửi tới địa chỉ này</asp:Label>
                <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ControlToValidate="txtEmail"
                    Display="Dynamic" ErrorMessage="Cần nhập thông tin"></asp:RequiredFieldValidator>
                <asp:RegularExpressionValidator ID="valid_email" runat="server" ControlToValidate="txtEmail"
                    CssClass="NormalRed" Display="Dynamic" ErrorMessage="<br />Địa chỉ email không chính xác"
                    ForeColor="Brown" ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*"></asp:RegularExpressionValidator>
                <asp:Label ID="lblEmail" runat="server" Visible="False" ForeColor="Red">Email đã tồn tại trong hệ thống !</asp:Label></td>
        </tr>
        <tr>
            <td align="right" valign="top">
                Mật khẩu&nbsp;</td>
            <td align="left">
                <asp:TextBox ID="txtPassword" runat="server" CssClass="NormalTextBox" Width="50%"
                    TextMode="Password" MaxLength="30"></asp:TextBox><span style="color: red">(*)</span><br />
                <asp:Label ID="lblPassword" runat="server" CssClass="NormalFooter">Mật khẩu tối thiểu phải có 6 ký tự</asp:Label></td>
        </tr>
        <tr>
            <td align="right" valign="top">
                Nhập lại mật khẩu&nbsp;</td>
            <td align="left">
                <asp:TextBox ID="txtConfirmPassword" runat="server" CssClass="NormalTextBox" Width="50%"
                    TextMode="Password" MaxLength="30"></asp:TextBox><span style="color: red">(*)</span><br />
                &nbsp;<asp:CompareValidator ID="CompareValidator1" Display="Dynamic" runat="server"
                    ControlToCompare="txtConfirmPassword" ControlToValidate="txtPassword" ErrorMessage="Mật khẩu không khớp"></asp:CompareValidator></td>
        </tr>
        <tr>
            <td class="SubHead" colspan="2" align="left">
                <hr class="DividerLine" />
                Câu hỏi và trả lời bảo mật</td>
        </tr>
        <tr>
            <td align="right">
                Chọn một câu hỏi&nbsp;</td>
            <td align="left">
                <asp:DropDownList Width="90%" ID="cboSECRET_QUESTION" runat="server" CssClass="NormalTextBox"
                    DataTextField="Question" DataValueField="QuestionID">
                    <asp:ListItem>T&#234;n thần tượng của bạn ?</asp:ListItem>
                    <asp:ListItem>Lĩnh vực bạn th&#237;ch nhất ?</asp:ListItem>
                    <asp:ListItem>Ước muốn lớn nhất của bạn</asp:ListItem>
                </asp:DropDownList></td>
        </tr>
        <tr>
            <td align="right" valign="top" >
                Câu trả lời của bạn&nbsp;</td>
            <td align="left">
                <asp:TextBox ID="txtSECRET_ANSWER" runat="server" CssClass="NormalTextBox" Width="88%"
                    MaxLength="255"></asp:TextBox><span style="color: red">(*)</span>
                <br />
                <asp:Label ID="lblTraloi" runat="server" ForeColor="Red" Visible="False">Cần nhập thông tin !</asp:Label></td>
        </tr>
        <tr>
            <td class="SubHead" colspan="2" align="left" valign="top">
                <hr class="DividerLine" />
                Nhập mã số ngẫu nhiên</td>
        </tr>
        <tr>
            <td align="right">
                Mã ngẫu nhiên&nbsp;</td>
            <td align="left">
                <asp:Image ID="imgMaNgaunhien" Width="200px" runat="server"/>
                <asp:Label ID="lblMangaunhien" runat="server" Text="Label" Visible="False"></asp:Label>
                <asp:ImageButton ID="cmdReset" runat="server" ImageUrl="~/images/reset.gif" CausesValidation="False"
                    TabIndex="100" />&nbsp;(Reset mã)
            </td>
        </tr>
        <tr>
            <td align="right" valign="top" style="padding-top:3px;">
                Kí tự hiển thị&nbsp;</td>
            <td align="left">
                <asp:TextBox ID="txtMangaunhien" runat="server" CssClass="NormalTextBox" Width="50%"
                    MaxLength="10"></asp:TextBox><span style="color: red">(*)</span>
                <br />
                <asp:Label ID="Label1" runat="server" CssClass="NormalFooter">Nhập chuỗi ký tự ở trên (gồm 4-6 chữ cái)</asp:Label>
                <asp:Label ID="lblThongbao" runat="server" Visible="False" ForeColor="Red">Ký tự nhập vào không khớp</asp:Label></td>
        </tr>
        <tr>
            <td class="SubHead" colspan="2" align="left">
                <hr class="DividerLine" />
                Thoản thuận với GVNet Passport</td>
        </tr>
        <tr>
            <td colspan="2" align="center" valign="top">
                Nội dung thỏa thuận<br />
                <asp:TextBox ID="txtThoathuan" runat="server" CssClass="NormalTextBox" Width="90%"
                    TextMode="MultiLine" Height="242px" ReadOnly="True"></asp:TextBox><br />
                <asp:RadioButton ID="rdoDongY" runat="server" Text="Tôi đồng ý" GroupName="dy" EnableViewState="false"/>
                &nbsp;
                <asp:RadioButton ID="rdoKhongdongy" runat="server" Text="Tôi không đồng ý" GroupName="dy"  /></td>
        </tr>
        <tr>
            <td colspan="2" align="center">
                <asp:Button ID="cmddangky" runat="server" Text="Đăng ký" CssClass="Button " />&nbsp;
                <asp:Button ID="cmdhuybo" runat="server" Text="Hủy bỏ" CssClass="Button " CausesValidation="False" />
            </td>
        </tr>
    </table>
</asp:Panel>
</center>