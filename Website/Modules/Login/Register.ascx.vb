Imports RandomIMG
Imports System.Configuration
Imports SV.Portal.Library
Imports SV.Portal.Common

Namespace SV.Portal.UI.Modules.Login
    Partial Class Register
        Inherits PortalModuleBase

        Dim _ReturnURL As String = ""
#Region "Private"
        Private mOK As Boolean = True

        Private Sub SetCaptcha()
            '' Set image
            Dim s As String = RandomText.Generate()
            '' Encrypt
            Dim ens As String = Encryptor.Encrypt(s, "srgerg$%^bg", Convert.FromBase64String("srfjuoxp"))
            '' Save to session
            lblMangaunhien.Text = s
            Session("mangaunhien") = s
            '' Set url
            imgMaNgaunhien.ImageUrl = "~/Handlers/AntibotImage.ashx?c=" + ens
        End Sub

        Private Sub CreateCookies(ByVal Username As String)
            FormsAuthentication.SetAuthCookie(Username, True)
        End Sub

        Private Sub CheckUsername()
            If txtUserName.Text <> "" Then
                Dim objUserCon As New UserController
                Dim objUser As UserInfo
                objUser = objUserCon.GetByUsername(txtUserName.Text)
                If Not objUser Is Nothing Then 'user da ton tai
                    mOK = False
                    lblUsername.Visible = True
                    lblUsername.ForeColor = Drawing.Color.Red
                    lblUsername.Text = "Username đã tồn tại"
                Else
                    mOK = (mOK And True)
                    lblUsername.Visible = True
                    lblUsername.ForeColor = Drawing.Color.Green
                    lblUsername.Text = "Username có thể sử dụng"
                End If
            End If
        End Sub

        Private Sub CheckEmail()
            Dim objUserCon As New UserController
            Dim objUser As UserInfo
            objUser = objUserCon.SelectByUsernameOrEmail("", txtEmail.Text)
            If Not objUser Is Nothing Then ' email da ton tai
                mOK = False
                lblEmail.Visible = True
                lblEmail.Text = "Email này đã tồn tại trong hệ thống"
            Else
                mOK = (mOK And True)
                lblEmail.Visible = False
            End If
        End Sub

        Private Sub CheckPassword()
            If txtPassword.Text.Length < 6 Then
                lblPassword.ForeColor = Drawing.Color.Red
                mOK = False
            Else
                lblPassword.ForeColor = Drawing.Color.Black
                mOK = (mOK And True)
            End If
        End Sub

        Private Sub CheckOK()
            CheckUsername()
            CheckEmail()
            CheckPassword()

            Dim _lbmnn As String = lblMangaunhien.Text
            Dim _txtmnn As String = txtMangaunhien.Text
            lblMangaunhien.Text = Session("mangaunhien")
            If lblMangaunhien.Text.ToLower <> txtMangaunhien.Text.ToLower Then
                mOK = False
                lblThongbao.Visible = True
            Else
                mOK = (mOK And True)
                lblThongbao.Visible = False
            End If

            If Trim(txtSECRET_ANSWER.Text) = "" Or Trim(txtSECRET_ANSWER.Text) = " " Then
                mOK = False
                lblTraloi.Visible = True
            Else
                mOK = (mOK And True)
                lblTraloi.Visible = False
            End If

            If rdoDongY.Checked = True Then
                mOK = (mOK And True)
            Else
                mOK = False
            End If
        End Sub

        Private Function Nhanthongtin() As UserInfo
            Dim obj As New UserInfo
            Try
                obj.UserName = txtUserName.Text
                obj.Email = txtEmail.Text
                obj.Password = txtPassword.Text
                obj.JoinedDate = Now
                Return obj
            Catch ex As Exception
                Return Nothing
            End Try

        End Function

        Private Sub AddJS()
            Dim theScript As New StringBuilder
            Dim jsCtrlStr As String

            ' js header
            theScript.Append("<script type='text/javascript'>" + vbCrLf)
            theScript.Append("function AnHien(x){" + vbCrLf)

            jsCtrlStr = "document.getElementById('" & cmddangky.ClientID & "')"
            theScript.Append("if (x==1){" + vbCrLf)
            theScript.Append(jsCtrlStr & ".disabled='';}" + vbCrLf)
            theScript.Append("if (x==0){" + vbCrLf)
            theScript.Append(jsCtrlStr & ".disabled='t';}" + vbCrLf)
            theScript.Append("}" + vbCrLf)

            ' js close block
            theScript.Append("</script>")

            Page.ClientScript.RegisterClientScriptBlock(GetType(String), _
                         "LinhNN", theScript.ToString)
        End Sub

        Private Function CreateBodyMail(ByVal UserName, ByVal strCode) As String
            Dim sb As New System.Text.StringBuilder

            sb.Append("Xin chào " & UserName & " ! <br/>" & vbCrLf)
            sb.Append("Cám ơn bạn đã đăng ký dịch vụ của chúng tôi. Bạn hãy click vào đường link dưới đây để kích hoạt tài khoản. <br/>" & vbCrLf)
            sb.Append("http://" & Request.Url.Host & "/confirm.aspx?code=" & strCode & "<br/>" & vbCrLf)
            sb.Append("Username: " & UserName & "<br/>" & vbCrLf)
            sb.Append("Password: chỉ riêng bạn mới biết <br/>" & vbCrLf)

            Return sb.ToString
        End Function

#End Region
        Protected Sub cmdhuybo_Click(ByVal sender As Object, ByVal e As System.EventArgs) Handles cmdhuybo.Click, cmdTrove.Click
            Response.Redirect(EditURL(1, "Trang-chu"), False)
        End Sub

        Protected Sub cmdCheckUser_Click(ByVal sender As Object, ByVal e As System.Web.UI.ImageClickEventArgs) Handles cmdCheckUser.Click
            CheckUsername()
        End Sub

        Protected Sub cmdReset_Click(ByVal sender As Object, ByVal e As System.Web.UI.ImageClickEventArgs) Handles cmdReset.Click
            SetCaptcha()
        End Sub

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load
            txtUserName.Focus()

            AddJS()
            rdoKhongdongy.Attributes.Add("onclick", "javascript:AnHien(0)")
            rdoDongY.Attributes.Add("onclick", "javascript:AnHien(1)")

            cmddangky.Enabled = rdoDongY.Checked
            If Not IsPostBack Then
                SetCaptcha()
            End If

            If Request.QueryString("urlreturn") <> "" Then
                _ReturnURL = Request.QueryString("urlreturn")
            End If
        End Sub

        Protected Sub cmddangky_Click(ByVal sender As Object, ByVal e As System.EventArgs) Handles cmddangky.Click
            rdoKhongdongy.Checked = True

            CheckOK()

            If mOK = True Then
                Dim objUserInfo As New UserInfo
                Dim objUserCon As New UserController
                '
                Dim objActiveCon As New UserActivateController
                Dim objActiveInfo As New UserActivateInfo

                Dim num As String = 7 ' ngay het hat cho viec active

                '
                objUserInfo = Nhanthongtin()
                Try
                    If Not objUserInfo Is Nothing Then
                        If objUserCon.Insert(objUserInfo) > 0 Then
                            Dim strRequireConfirm As String = ConfigurationManager.AppSettings("RequireConfirm")
                            If strRequireConfirm.ToLower = "yes" Then 'yeu cau confirm qua mail de active 
                                'ghi vao bang active
                                Dim strCode As String
                                strCode = RandomText.Generate(20, 20)
                                objActiveInfo.User_Relationship = objUserInfo.UserName
                                objActiveInfo.CODE = strCode
                                System.TimeSpan.Parse(num)
                                objActiveInfo.ExpireDate = Now.Date.Add(System.TimeSpan.Parse(num))
                                objActiveInfo.Data = "-1"
                                objActiveCon.UserActivate_Insert(objActiveInfo)

                                'gui mail
                                'Dim objMail As New VEPOneMail
                                'objMail.SendMail(objUserInfo.Email, "Bizweb - Xac nhan thong tin dang ky", CreateBodyMail(objUserInfo.UserName, strCode))

                                lblMsg.Text = "Tài khoản đã được tạo thành công."
                                CreateCookies(objUserInfo.UserName)
                            Else 'neu khong yeu cau xac thuc thi active luon
                                lblMsg.Text = "Tài khoản đã được tạo thành công"
                                objUserCon.UpdateVerified(objUserInfo.UserName, 1)
                            End If

                            plDetail.Visible = False
                            plMsg.Visible = True
                        Else
                            lblMsg.Text = "Tài khoản chưa được tạo"
                            plMsg.Visible = True
                        End If
                    End If
                Catch ex As Exception

                End Try
            End If
        End Sub


    End Class
End Namespace