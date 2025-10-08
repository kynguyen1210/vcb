<%@ WebHandler Language="VB" Class="Find" %>

Imports System
Imports System.Web
Imports SV.Portal.BANKING
Imports Microsoft.ApplicationBlocks.Data
Public Class Find : Implements IHttpHandler
    Private u, h As String
    Public Sub ProcessRequest(ByVal context As HttpContext) Implements IHttpHandler.ProcessRequest
        context.Response.ContentType = "text/html"
        If context.Request.Item("u") IsNot Nothing Then
            u = context.Request.Item("u")
        Else
            u = ""
        End If
        If context.Request.Item("h") IsNot Nothing Then
            h = context.Request.Item("h")
        Else
            h = ""
        End If
        Dim html As String = ""
        html = getContext(u, h)
        context.Response.Write(html)
    End Sub
    Private Function getContext(u As String, h As String) As String
        Dim _html = ""
        Dim connectstr As String = ConfigurationManager.AppSettings("CorePortalConnectionString").ToString()
        Dim count As Integer = Convert.ToInt32(SqlHelper.ExecuteScalar(connectstr, CommandType.Text, "select count(*) from UserLicense where userid='" & u & "' and Host='" & h & "'"))
        If count > 0 Then
            Return "True"
        Else
            Return "False"
        End If
    End Function
    Public ReadOnly Property IsReusable() As Boolean Implements IHttpHandler.IsReusable
        Get
            Return False
        End Get
    End Property

End Class