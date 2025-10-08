<%@ WebHandler Language="VB" Class="GetTinh" %>

Imports System
Imports System.Web
Imports SV.Portal.BANKING
Public Class GetTinh : Implements IHttpHandler
    Private id, tinh_id As String
    Public Sub ProcessRequest(ByVal context As HttpContext) Implements IHttpHandler.ProcessRequest
        context.Response.ContentType = "text/html"
        If context.Request.Item("COUNTRYID") IsNot Nothing Then
            id = context.Request.Item("COUNTRYID")
        Else
            id = ""
        End If
        If context.Request.Item("CITYID") IsNot Nothing Then
            tinh_id = context.Request.Item("CITYID")
        Else
            tinh_id = 0
        End If
        Dim html As String = ""
        html = getContext(id)
        context.Response.Write(html)
    End Sub
    Private Function getContext(id As String) As String
        Dim _html = "<option value='0'>===Select===</option>"
        Dim ctl As New BLIBCODEController()
        Dim dt As New ArrayList

        dt = ctl.GetAll("CITY", id, "QT")
        For Each obj As BLIBCODEInfo In dt
            If obj.NAME = tinh_id Then
                _html &= "<option value='" & obj.NAME & "' selected='true'>" & obj.DESCR & "</option>"
            Else
                _html &= "<option value='" & obj.NAME & "'>" & obj.DESCR & "</option>"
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