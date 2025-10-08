<%@ WebHandler Language="VB" Class="GetTinh" %>

Imports System
Imports System.Web
Imports SV.Portal.BANKING
Public Class GetTinh : Implements IHttpHandler
    Private mainsector, subSector As String
    Public Sub ProcessRequest(ByVal context As HttpContext) Implements IHttpHandler.ProcessRequest
        context.Response.ContentType = "text/html"
        If context.Request.Item("MainSector") IsNot Nothing Then
            mainsector = context.Request.Item("MainSector")
        Else
            mainsector = ""
        End If
        If context.Request.Item("SubSector") IsNot Nothing Then
            subSector = context.Request.Item("SubSector")
        Else
            subSector = ""
        End If
        Dim html As String = ""
        html = getContext(mainsector)
        context.Response.Write(html)
    End Sub
    Private Function getContext(id As String) As String
        Dim _html = "<option value='0'>===Chọn===</option>"
        Dim ctl As New BLIBCODEController()
        Dim dt As New ArrayList
        dt = ctl.GetAll("NGHE", id, "NGHE")
        For Each obj As BLIBCODEInfo In dt

            If obj.NAME = subSector Then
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