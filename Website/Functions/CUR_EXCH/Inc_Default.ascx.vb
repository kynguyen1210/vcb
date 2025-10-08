Imports RandomIMG
Imports SV.Portal.BANKING
Imports SV.Portal.Library
Imports SV.Portal.Common
Imports DevExpress.Web.Data

Namespace SV.Portal.UI.Functions.SETTING
    Partial Class Inc_Category
        Inherits AdminToolboxBase
#Region "Fields"
        Public lbID As String
        Public lbFROMCURR As String
        Public lbTOCURR As String
        Public lbVALUE As String
        Public lbFROMDATE As String
        Public lbTODATE As String
        Public lbTYPE As String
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
                hashField = New ResourceController().GetAll("B_SIL_SV_CUREXCH", language)

                lbID = hashField.Item("Admin.B_SIL_SV_CUREXCH.ID").ToString()
                lbFROMCURR = hashField.Item("Admin.B_SIL_SV_CUREXCH.FROMCURR").ToString()
                lbTOCURR = hashField.Item("Admin.B_SIL_SV_CUREXCH.TOCURR").ToString()
                lbVALUE = hashField.Item("Admin.B_SIL_SV_CUREXCH.VALUE").ToString()
                lbFROMDATE = hashField.Item("Admin.B_SIL_SV_CUREXCH.FROMDATE").ToString()
                lbTODATE = hashField.Item("Admin.B_SIL_SV_CUREXCH.TODATE").ToString()
                lbTYPE = hashField.Item("Admin.B_SIL_SV_CUREXCH.TYPE").ToString()

                grid.Columns("FROMCURR").Caption = lbFROMCURR
                grid.Columns("TOCURR").Caption = lbTOCURR
                grid.Columns("VALUE").Caption = lbVALUE
                grid.Columns("FROMDATE").Caption = lbFROMDATE
                grid.Columns("TODATE").Caption = lbTODATE
                grid.Columns("TYPE").Caption = lbTYPE
            Catch ex As Exception

            End Try
        End Sub
        Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load
            GetText()
        End Sub
    End Class
End Namespace

