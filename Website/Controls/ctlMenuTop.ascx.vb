'*****************************************
Imports SV.Portal.Library
Imports SV.Portal.Common
Imports System.Collections.Generic
Namespace SV.Portal.UI.UserControls
    Partial Class ctlWebControlMenu2
        Inherits PortalModuleBase
        Private _cate As Integer = -1
        Public lineage As String = ""
        Public parentTabid As String = ""
        Protected _Fullname As String = ""
        Protected _Depname As String = ""
        Protected array As ArrayList
        Protected arrayParent As New ArrayList
        Protected linkSession As String = ""
        Protected Dashboardname As String = ""
        Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load
            If Session("Expand") = "True" Then
                divLeft.Visible = True
            Else
                divLeft.Visible = False
            End If

            Dim objCurrentTab = New TabController().GetByID(TabId)
            parentTabid = objCurrentTab.ParentId
            lineage = objCurrentTab.Lineage
            Dim obj = New UserController().GetByID(UserId)
            If obj IsNot Nothing Then
                _Fullname = obj.FullName
                If obj.LanguageFile = "vi-VN" Then
                    Dashboardname = "Màn hình chính"
                Else
                    Dashboardname = "Main"
                End If
            End If
            array = LoadTab()
            For i As Integer = 0 To array.Count - 1
                Dim objtab As New TabInfo
                objtab = CType(array(i), TabInfo)
                If (objtab.ParentId <= 0) Then
                    arrayParent.Add(objtab)
                End If
            Next
            rptTab.DataSource = arrayParent
            rptTab.DataBind()
        End Sub
        Protected Function getUrl(ByVal TabId As Integer, ByVal tabname As String) As String
            Return EditURL(TabId)
        End Function
        Protected Function GetTabName(ByVal tab_vi As String, ByVal tab_en As String) As String
            If (Session("lang") = "en-US") Then
                Return tab_en
            Else
                Return tab_vi
            End If
        End Function
        Private Function LoadTab() As ArrayList
            Dim arrCate As New ArrayList
            Dim arrtemp As New ArrayList
            Dim ctr As New TabController
            Dim i As Integer
            Dim arrTabSite As ArrayList
            If Not HttpContext.Current.Cache.Item("Menu") Is Nothing Then
                arrTabSite = HttpContext.Current.Cache.Item("Menu")
                Return arrTabSite
            Else
                arrTabSite = ctr.GetByTabType(1, 1)
                For i = 0 To arrTabSite.Count - 1
                    Dim obj As New TabInfo
                    obj = CType(arrTabSite(i), TabInfo)
                    If obj.IsVisible And Security.CheckTabRole(Username, obj.TabID) <> -1 Then
                        arrtemp.Add(arrTabSite(i))
                    End If
                Next
                HttpContext.Current.Cache.Insert("Menu", arrtemp, Nothing, Now.AddSeconds(5), TimeSpan.Zero)
                Return arrtemp
            End If
        End Function


        Protected Function getSubTab(ByVal id As Integer) As ArrayList
            Dim result As New ArrayList
            Dim ctr As New TabController
            If array.Count > 0 Then
                For i As Integer = 0 To array.Count - 1
                    Dim obj As TabInfo = CType(array(i), TabInfo)
                    If obj.ParentId = id Then
                        result.Add(obj)
                    End If
                Next
            End If
            Return result
        End Function
        Protected Function gethtmlSubItem(ByVal id As Integer, chirld As Integer) As String
            Dim arr = New TabController().GetByParent(id, True, True)
            If arr.Count = 0 Then
                Return ""
            Else
                Dim str = ""
                If (lineage.Contains("/" & id & "/")) Then
                    str = "<ul class= 'nav nav-group-sub' style='display: block;'>"
                Else
                    str = "<ul class= 'nav nav-group-sub' style='display: none;'>"
                End If
                For Each obj As TabInfo In arr
                    str &= "<li Class='nav-item'>"
                    str &= "<a href ='" & getUrl(obj.TabID, obj.TabName) & "' class='nav-link'>" & GetTabName(obj.TabName, obj.TabName_en) & "</a></li>"
                Next
                str &= "</ul>"
                Return str
            End If
        End Function
    End Class
End Namespace
