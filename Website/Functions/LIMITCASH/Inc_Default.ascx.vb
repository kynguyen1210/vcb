Imports RandomIMG
Imports SV.Portal.BANKING
Imports SV.Portal.Library
Imports SV.Portal.Common
Imports DevExpress.Web.Data

Namespace SV.Portal.UI.Functions.SETTING
    Partial Class Inc_Category
        Inherits AdminToolboxBase
#Region "Fields"
        Public lbId As String
        Public lbRoleId As String
        Public lbCurr As String
        Public lbACCType As String
        Public lbLimit As String
        Public lbIsNotCheck As String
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
                hashField = New ResourceController().GetAll("B_SIL_LIMITCASH", language)

                lbId = hashField.Item("Admin.B_SIL_LIMITCASH.Id").ToString()
                lbRoleId = hashField.Item("Admin.B_SIL_LIMITCASH.RoleId").ToString()
                lbCurr = hashField.Item("Admin.B_SIL_LIMITCASH.Curr").ToString()
                lbACCType = hashField.Item("Admin.B_SIL_LIMITCASH.ACCType").ToString()
                lbLimit = hashField.Item("Admin.B_SIL_LIMITCASH.Limit").ToString()
                lbIsNotCheck = hashField.Item("Admin.B_SIL_LIMITCASH.IsNotCheck").ToString()

                grid.Columns("RoleId").Caption = lbRoleId
                grid.Columns("Curr").Caption = lbCurr
                grid.Columns("ACCType").Caption = lbACCType
                grid.Columns("Limit").Caption = lbLimit
                grid.Columns("IsNotCheck").Caption = lbIsNotCheck
            Catch ex As Exception

            End Try
        End Sub
        Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load
            GetText()
        End Sub
    End Class
End Namespace

