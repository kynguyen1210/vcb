<%@ WebHandler Language="VB" Class="GetTKForTransfer" %>

Imports System
Imports System.Web
Imports SV.Portal.BANKING
Public Class GetTKForTransfer : Implements IHttpHandler
    Private TK As String
    Public Sub ProcessRequest(ByVal context As HttpContext) Implements IHttpHandler.ProcessRequest
        context.Response.ContentType = "application/json; charset=utf-8"
        If context.Request.Item("TK") IsNot Nothing Then
            TK = context.Request.Item("TK")
        Else
            TK = ""
        End If
        Dim html As String = ""
        html = getContext(TK)
        context.Response.Write(html)
    End Sub
    Private Function getContext(id As String) As String
        Dim _html = ""
        Dim serializer = New System.Web.Script.Serialization.JavaScriptSerializer()
        Dim ctl As New BSILTLController()
        Dim dt As BSILTLInfo
        dt = ctl.SearchCIF(id)
        Return serializer.Serialize(dt)
    End Function
    Public ReadOnly Property IsReusable() As Boolean Implements IHttpHandler.IsReusable
        Get
            Return False
        End Get
    End Property

End Class