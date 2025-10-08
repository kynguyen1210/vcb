<%@ WebHandler Language="VB" Class="GetWithdrawal" %>

Imports System
Imports System.Web
Imports SV.Portal.BANKING
Public Class GetWithdrawal : Implements IHttpHandler
    Private id As Guid
    Public Sub ProcessRequest(ByVal context As HttpContext) Implements IHttpHandler.ProcessRequest
        context.Response.ContentType = "application/json; charset=utf-8"
        If context.Request.Item("ID") IsNot Nothing Then
            id = New Guid(context.Request.Item("ID").ToString())
        Else
            id = Nothing
        End If
        Dim html As String = ""
        html = getContext(id)
        context.Response.Write(html)
    End Sub
    Private Function getContext(id As Guid) As String
        Dim _html = ""
        Dim serializer = New System.Web.Script.Serialization.JavaScriptSerializer()
        Dim ctl As New BSILSVCTACCController()
        Dim obj As New BSILSVCTACCInfo
        obj = ctl.GetById(id)
        Return serializer.Serialize(obj)
    End Function
    Public ReadOnly Property IsReusable() As Boolean Implements IHttpHandler.IsReusable
        Get
            Return False
        End Get
    End Property
End Class