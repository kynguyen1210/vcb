<%@ WebHandler Language="VB" Class="GetClassStyle" %>

Imports System
Imports System.Web
Imports SV.Portal.Library
Imports Newtonsoft.Json
Public Class GetClassStyle : Implements IHttpHandler
    Private code As String
    Public Sub ProcessRequest(ByVal context As HttpContext) Implements IHttpHandler.ProcessRequest
        context.Response.ContentType = "text/html"
        If context.Request.Item("code") IsNot Nothing Then
            code = context.Request.Item("code").ToString()
        Else
            code = ""
        End If
        Dim html As String
        html = getContext(code)
        context.Response.Write(html)
    End Sub
    Private Function getContext(id As String) As String
        Dim list As New ArrayList
        Dim ctl As New ClasController
        Dim obj As New ClasInfo
        list = ctl.GetAll
        Dim html As String = ""
        For i As Integer = 0 To list.Count - 1
            obj = CType(list(i), ClasInfo)
            If obj.class_code = code Then
                html &= "<option value='" & obj.class_code & "' selected='true' class='" & obj.class_code & "'>" & obj.class_name & "</option>"
            Else
                html &= "<option value='" & obj.class_code & "' class='" & obj.class_code & "'>" & obj.class_name & "</option>"
            End If
        Next
        Return html
    End Function
    Public ReadOnly Property IsReusable() As Boolean Implements IHttpHandler.IsReusable
        Get
            Return False
        End Get
    End Property

End Class