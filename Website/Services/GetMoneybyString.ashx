<%@ WebHandler Language="VB" Class="GetNumberbyString" %>

Imports System
Imports System.Web
Imports SV.Portal.BANKING
Public Class GetNumberbyString : Implements IHttpHandler
    Private total As String
    Public Sub ProcessRequest(ByVal context As HttpContext) Implements IHttpHandler.ProcessRequest
        context.Response.ContentType = "text/html"
        If context.Request.Item("NUM") IsNot Nothing Then
            total = context.Request.Item("NUM")
        Else
            total = "0"
        End If
        Dim html As String = ""
        html = getContext(total)
        context.Response.Write(html)
    End Sub
    Private Function getContext(total As String) As String
        Dim _html = ""
        Dim ctl As New CommonController()
        Return ctl.getMoneyByString(total)
    End Function
    Public ReadOnly Property IsReusable() As Boolean Implements IHttpHandler.IsReusable
        Get
            Return False
        End Get
    End Property

End Class