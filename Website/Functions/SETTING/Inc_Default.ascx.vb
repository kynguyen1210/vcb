
Imports Microsoft.VisualBasic
Imports System
Imports System.Web.UI
Imports System.Web.UI.WebControls
Imports DevExpress.Web.Data
Imports DevExpress.Web
Imports SV.Portal.Library
Imports SV.Portal.BANKING
Namespace SV.Portal.UI.Functions.SETTING
    Partial Class Inc_Default
        Inherits AdminToolboxBase

        Protected Sub Page_Load(sender As Object, e As EventArgs) Handles Me.Load

        End Sub
        Protected Function GetName(st1 As String, st2 As String)
            Return IIf(Session("lang") = "vi-VN", st1, st2)
        End Function

    End Class
End Namespace

