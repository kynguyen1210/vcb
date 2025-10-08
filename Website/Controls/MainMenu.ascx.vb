Imports SV.Portal.Library
Imports SV.Portal.Common
Imports SV.Portal.UI.WebControls
Imports SV.Portal.UI

Namespace SV.Portal.UI.Controls
    Partial Class MainMenu
        Inherits PortalModuleBase

        Private Function GetUrl(ByVal Id As Integer, ByVal Name As String) As String
            Return EditURLNoTabName2(Id, Nothing, Name)
        End Function

        Private Sub LoadTab()
            Dim arrTabs As New ArrayList
            Dim objTabControl As New TabController
            arrTabs = objTabControl.GetByParent(0, True, True)

            Dim count As Integer = arrTabs.Count, i As Integer = 1
            Dim pMenu As String = "<ul>"
            For i = 0 To arrTabs.Count - 1
                Dim obj As TabInfo = CType(arrTabs(i), TabInfo)
                If TabId = obj.TabID Then
                    pMenu = pMenu & "<li id='li" & obj.TabID & "' class='actived'><a href='" & GetUrl(obj.TabID, obj.TabName) & "'>" & obj.TabName & "</a></li><li class='space'></li>"
                Else
                    pMenu = pMenu & "<li id='li" & obj.TabID & "'><a href='" & GetUrl(obj.TabID, obj.TabName) & "'>" & obj.TabName & "</a></li><li class='space'></li>"
                End If
            Next
            pMenu = pMenu & "</ul>"
            divMenu.InnerHtml = pMenu
        End Sub

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load
            LoadTab()
        End Sub

    End Class
End Namespace

