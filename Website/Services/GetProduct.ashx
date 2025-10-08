<%@ WebHandler Language="VB" Class="FilterCIFNO" %>

Imports System
Imports System.Web
Imports SV.Portal.BANKING
Public Class FilterCIFNO : Implements IHttpHandler
    Private code As String
    Public Sub ProcessRequest(ByVal context As HttpContext) Implements IHttpHandler.ProcessRequest
        context.Response.ContentType = "application/json; charset=utf-8"
        If context.Request.Item("code") IsNot Nothing Then
            code = context.Request.Item("code")
        Else
            code = ""
        End If
        Dim html As String = ""
        html = getContext(code)
        context.Response.Write(html)
    End Sub
    Private Function getContext(code As String) As String
        Dim _html = ""
        Dim serializer = New System.Web.Script.Serialization.JavaScriptSerializer()
        Dim ctl As New BSILPRODUCTController()
        Dim arr As New BSILPRODUCTInfo
        arr = ctl.GetByCode(code)
        Return serializer.Serialize(arr)
    End Function
    Public ReadOnly Property IsReusable() As Boolean Implements IHttpHandler.IsReusable
        Get
            Return False
        End Get
    End Property

End Class