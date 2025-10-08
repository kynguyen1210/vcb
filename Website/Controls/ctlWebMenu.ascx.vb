Imports SV.Portal.Library
Imports SV.Portal.Common
Imports SV.Portal.CMS
Namespace SV.Portal.UI.UserControls
    Partial Class ctlWebMenu
        Inherits PortalModuleBase
        Private _cate As Integer = -1
        Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load
            If Request.Item("pid") IsNot Nothing Then
                _cate = Request.Item("pid")
            End If
            ' LoadTab()
        End Sub
        Private Function getUrl(ByVal TabId As Integer, ByVal tabname As String) As String
            Return EditURL(TabId, tabname)
        End Function

        Private Sub LoadTab()
            Dim arrCate As New ArrayList
            Dim ctr As New TabController
            arrCate = ctr.GetByTabType(0, 1)
            Dim i As Integer
            Dim arrTabSite As ArrayList
            If Not HttpContext.Current.Cache.Item("Menu") Is Nothing Then
                arrTabSite = HttpContext.Current.Cache.Item("Menu")
            Else
                arrTabSite = ctr.GetByTabType(1, 1)
                Dim arrtemp As New ArrayList
                For i = 0 To arrTabSite.Count - 1
                    If CType(arrTabSite(i), TabInfo).IsVisible Then
                        arrtemp.Add(arrTabSite(i))
                    End If
                Next
                HttpContext.Current.Cache.Insert("Menu", arrtemp, Nothing, Now.AddSeconds(5), TimeSpan.Zero)
            End If

            Dim count As Integer = arrCate.Count
            Dim pMenu As String = "<ul>"
            For i = 0 To arrCate.Count - 1
                Dim obj As TabInfo = CType(arrCate(i), TabInfo)
                If obj.ParentId = 0 Then
                    If Security.CheckTabRole(Username, obj.TabID) <> -1 Then
                        If _cate = obj.TabID Then
                            pMenu = pMenu & "<li id='li" & obj.TabID & "' class='actived'><a href='" & GetUrl(obj.TabID, obj.TabName) & "'>" & obj.TabName & "</a>" & _
                                  LoadSubcate(obj.TabID) & "</li><li class='space'></li>"
                        Else
                            pMenu = pMenu & "<li id='li" & obj.TabID & "'><a href='" & GetUrl(obj.TabID, obj.TabName) & "'>" & obj.TabName & "</a>" & _
                                  LoadSubcate(obj.TabID) & "</li><li class='space'></li>"
                        End If
                    End If

                End If

            Next
            pMenu = pMenu & "</ul>"
            divMenu.InnerHtml = pMenu
        End Sub
        Private Function LoadSubcate(ByVal id As Integer) As String
            Dim result As String = ""
            Dim arr As ArrayList
            Dim ctr As New TabController
            arr = ctr.GetByParent(id, 1, 1)
            If arr.Count > 0 Then
                result = "<ul>"
                For i As Integer = 0 To arr.Count - 1
                    Dim obj As TabInfo = CType(arr(i), TabInfo)
                    If Security.CheckTabRole(Username, obj.TabID) <> -1 Then
                        result &= "<li><a href='" & GetUrl(obj.TabID, obj.TabName) & "'>" & obj.TabName & "</a></li>"
                    End If
                Next
                result &= "</ul>"
            End If
            Return result
        End Function

    End Class
End Namespace
