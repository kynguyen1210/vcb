Imports RandomIMG
Imports SV.Portal.Library

Namespace SV.Portal.UI.Modules.Login
    Partial Class ChangePass
        Inherits AdminPortalModuleBase

        Private mOK As Boolean = True

#Region "Member"
        Private Sub Taoanh()
            Dim color As String = "FFFFFF" '"E0E0E0"
            '' Set image
            Dim s As String = RandomText.Generate()

            '' Encrypt
            Dim ens As String = Encryptor.Encrypt(s, "srgerg$%^bg", Convert.FromBase64String("srfjuoxp"))

            '' Save to session
            lblMangaunhien.Text = s
            Session("randomcode") = s.ToLower()
            '' Set url
            imgMaNgaunhien.ImageUrl = "~/Handler.ashx?w=305&h=92&c=" + ens + "&bc=" + color
        End Sub

        Private Sub CheckOk()
            If txtPassword.Text.Length < 6 Then
                lblPassword.ForeColor = Drawing.Color.Red
                mOK = False
            Else
                lblPassword.ForeColor = Drawing.Color.Black
                mOK = (mOK And True)
            End If

            If Session("randomcode") <> txtMangaunhien.Text.ToLower Then
                mOK = False
                lblThongbao.Visible = True
                Taoanh()
            Else
                mOK = (mOK And True)
                lblThongbao.Visible = False
            End If

        End Sub
#End Region
#Region "Fields"
        Public lbTitle As String
        Public lbUserName As String
        Public lbOldPass As String
        Public lbNewPass As String
        Public lbConfirm As String
        Public lbNotification As String
        Public lbRandom As String
#End Region
        Private Sub GetText()
            Try
                Dim language As String = Session("lang")
                Dim hashField As Hashtable
                hashField = New ResourceController().GetAll("ChangePassword", language)
                lbTitle = hashField.Item("Admin.Site.Title").ToString()
                lbUserName = hashField.Item("Admin.Site.UserName").ToString()
                lbOldPass = hashField.Item("Admin.Site.OldPassword").ToString()
                lbNewPass = hashField.Item("Admin.Site.NewPassword").ToString()
                lbConfirm = hashField.Item("Admin.Site.ConfirmPassword").ToString()
                lbNotification = hashField.Item("Admin.Site.Notification").ToString()
                lbRandom = hashField.Item("Admin.Site.RandomText").ToString()

            Catch ex As Exception
            End Try
        End Sub
        Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load
            txtusername.Focus()
            GetText()
            If Not IsPostBack Then
                Taoanh()
            End If
        End Sub

        Protected Sub cmdReset_Click(ByVal sender As Object, ByVal e As System.Web.UI.ImageClickEventArgs) Handles cmdReset.Click
            Taoanh()
        End Sub

        Protected Sub cmdUpdate_Click(ByVal sender As Object, ByVal e As System.EventArgs) Handles cmdUpdate.Click
            CheckOk()
            lblMessage.Text = ""
            'kiem tra xem da dang nhap chua
            If mOK = True Then
                Dim ctlUser As New UserController
                Dim objUser As UserInfo
                objUser = ctlUser.GetByUsername(txtUsername.Text)

                If Not objUser Is Nothing Then 'kiem tra username co ton tai khong
                    If ctlUser.CheckPassword(objUser, txtPassword_old.Text) Then 'kiem tra password
                        If objUser.IsVerified = True Then 'kiem tra tai khoan da duoc kich hoat chua
                            'thuc hien doi pass
                            ctlUser.ChangePassword(txtUsername.Text, txtPassword.Text)
                            lblMessage.Text = "Đổi mật khẩu thành công"
                        Else
                            lblMessage.Text = "Tài khoản đang bị khóa hoặc chưa được kích hoạt"
                        End If
                    Else
                        lblMessage.Text = "Username hay Password cũ không đúng" ' pass khong dung
                    End If
                Else
                    lblMessage.Text = "Username hay Password cũ không đúng" ' username khong ton tai
                End If
            End If
        End Sub

        Protected Sub cmdCancel_Click(ByVal sender As Object, ByVal e As System.EventArgs) Handles cmdCancel.Click
            Response.Redirect(EditURL(5))
        End Sub

        Protected Sub txtMangaunhien_TextChanged(ByVal sender As Object, ByVal e As System.EventArgs) Handles txtMangaunhien.TextChanged

        End Sub
    End Class
End Namespace