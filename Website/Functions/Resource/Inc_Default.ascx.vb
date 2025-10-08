Imports RandomIMG
Imports SV.Portal.BANKING
Imports SV.Portal.Library
Imports SV.Portal.Common
Imports DevExpress.Web.Data

Namespace SV.Portal.UI.Functions.Resource
    Partial Class Inc_Default
        Inherits AdminToolboxBase


#Region "Fields"
        Public code As String
        Public viVN As String
        Public enEn As String
#End Region
        Private Sub GetText()
            Try
                Dim language As String = "vi-VN"
                Dim objUser As New UserInfo
                objUser = New UserController().GetByID(UserId)
                If objUser IsNot Nothing Then
                    If (objUser.LanguageFile.Trim().ToString() <> "") Then
                        language = objUser.LanguageFile
                    End If
                End If
                Dim hashField As Hashtable
                hashField = New ResourceController().GetAll("Resources", language)

                code = hashField.Item("Admin.Resources.code").ToString()
                viVN = hashField.Item("Admin.Resources.viVN").ToString()
                enEn = hashField.Item("Admin.Resources.enEn").ToString()


                grid.Columns("code").Caption = code
                grid.Columns("viVN").Caption = viVN
                grid.Columns("enEn").Caption = enEn

            Catch ex As Exception

            End Try
        End Sub
        Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load
            GetText()
        End Sub
    End Class
End Namespace

