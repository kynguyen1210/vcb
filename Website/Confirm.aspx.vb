Imports SV.Portal.Library
Namespace SV.Portal.UI
    Partial Class Confirm
        Inherits System.Web.UI.Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load
            Dim objActivateCon As New UserActivateController
            Dim objActivateInfo As New UserActivateInfo
            Dim objUserCon As New UserController

            Dim strCode As String = ""
            Try
                If Not Request.QueryString("code") Is Nothing Then
                    strCode = Request.QueryString("code")
                    objActivateInfo = objActivateCon.UserActivate_GetByID(strCode)
                    If Not objActivateInfo Is Nothing Then
                        If objActivateInfo.ExpireDate < Now And objActivateInfo.Data = "-1" Then
                            'het han
                            img.ImageUrl = "~/images/red-error.gif"
                            lblThongbao.ForeColor = Drawing.Color.Red
                            lblThongbao.Text = "Tài khoản của bạn bị xóa vì quá hạn kích hoạt"

                            'xoa thong tin trong ban activate va bang user
                            objActivateCon.UserActivate_Delete(strCode)
                            objUserCon.DeletebyUserName(strCode)
                            Return
                        End If

                        If objActivateInfo.Data = "-1" Then
                            'cap nhat trang thai IsConfirm=true
                            objUserCon.UpdateVerified(objActivateInfo.User_Relationship, 1)
                            lblThongbao.Text = "Tài khoản của bạn kích hoạt thành công"
                        Else
                            'cap nhat password moi
                            'Response.Write(objActivateInfo.User_Relationship)
                            'Response.Write(objActivateInfo.Data)
                            If objUserCon.ChangePassword(objActivateInfo.User_Relationship, objActivateInfo.Data) Then
                                lblThongbao.Text = "Mật khẩu của bạn đã được reset. Hãy đăng nhập bằng mật khẩu mới"
                            Else
                                lblThongbao.Text = "Không đổi mật khẩu thành công"
                            End If

                        End If

                        'xoa thong tin trong ban activate
                        objActivateCon.UserActivate_Delete(strCode)

                    Else
                        lblThongbao.Text = "Đường link không đúng hoặc tài khoản của bạn bị xóa vì quá hạn kích hoạt!"
                    End If
                End If
            Catch ex As Exception
                ' Response.Write(ex.ToString)
            End Try
        End Sub

        Protected Sub cmdDong_Click(ByVal sender As Object, ByVal e As System.EventArgs) Handles cmdDong.Click
            FormsAuthentication.SignOut()
            Response.Redirect(".")
        End Sub
    End Class
End Namespace

