
Imports Microsoft.VisualBasic
Imports System
Imports System.Web.UI
Imports System.Web.UI.WebControls
Imports DevExpress.Web.Data
Imports DevExpress.Web
Imports SV.Portal.BANKING
Imports SV.Portal.Library

Namespace SV.Portal.UI.Dashboard
    Partial Class Inc_Default
        Inherits AdminToolboxBase
        Private dvid As Integer
        Protected Title1, Title2, Title3, UOM, Title As String
        Protected Sub Page_Load(sender As Object, e As EventArgs) Handles Me.Load
            WebChartControl1.Width = Request.Browser.ScreenPixelsWidth * 2 - 270
            lb1.Text = New CommonController().GetValue("Deposit")
            lb2.Text = New CommonController().GetValue("Withdraw")
            lb3.Text = New CommonController().GetValue("Transfer")
            BindText()
        End Sub
        Private Sub BindText()
            Try
                Dim hashField As Hashtable
                hashField = New ResourceController().GetAll("Dashboard", Session("lang"))
                Title1 = hashField.Item("Admin.Home.Dashboard_Title1").ToString()
                Title2 = hashField.Item("Admin.Home.Dashboard_Title2").ToString()
                Title3 = hashField.Item("Admin.Home.Dashboard_Title3").ToString()
                UOM = hashField.Item("Admin.Home.Dashboard_UOM").ToString()
                Title = hashField.Item("Admin.Home.Dashboard_Title").ToString()
                WebChartControl1.Titles(0).Text = Title
            Catch ex As Exception

            End Try
        End Sub
    End Class
End Namespace

