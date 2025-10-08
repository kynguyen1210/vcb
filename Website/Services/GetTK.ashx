<%@ WebHandler Language="VB" Class="GetTK" %>

Imports System
Imports System.Web
Imports SV.Portal.BANKING
Public Class GetTK : Implements IHttpHandler
    Private CFINo, TK, AT As String
    Public Sub ProcessRequest(ByVal context As HttpContext) Implements IHttpHandler.ProcessRequest
        context.Response.ContentType = "text/html"
        If context.Request.Item("CFINO") IsNot Nothing Then
            CFINo = context.Request.Item("CFINO")
        Else
            CFINo = ""
        End If
        If context.Request.Item("AT") IsNot Nothing Then
            AT = context.Request.Item("AT")
        Else
            AT = ""
        End If

        If context.Request.Item("TK") IsNot Nothing Then
            TK = context.Request.Item("TK")
        Else
            TK = ""
        End If
        Dim html As String = ""
        html = getContext(CFINo, AT)
        context.Response.Write(html)
    End Sub
    Private Function getContext(id As String, AT As String) As String
        Dim _html = "<option value='0'>===Chọn===</option>"
        Dim ctl As New BSILTLController()
        Dim dt As DataTable
        dt = ctl.GetbyCFI(CFINo)
        For Each obj As DataRow In dt.Rows
            If (obj("TKTYPE") = AT Or AT = "") Then
                If (obj("CLOSE_STATUS") = "0") Then
                    If obj("TK").ToString() = TK Then
                        _html &= " <option value='" & obj("TK") & "' selected='true'>" & obj("TK") & "</option>"
                    Else
                        _html &= "<option value='" & obj("TK") & "'>" & obj("TK") & "</option>"
                    End If
                End If
            End If
        Next
        Return _html
    End Function
    Public ReadOnly Property IsReusable() As Boolean Implements IHttpHandler.IsReusable
        Get
            Return False
        End Get
    End Property

End Class