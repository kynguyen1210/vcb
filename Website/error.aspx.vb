Imports SV.Portal.Library

Partial Class errorClass
    Inherits System.Web.UI.Page

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load
        If Session("error") IsNot Nothing Then
            lbError.Text = Session("error").ToString()
        Else
            lbError.Text = "no problems"
        End If

    End Sub
End Class
