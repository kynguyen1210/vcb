<%@ WebHandler Language="VB" Class="GetWithdrawT" %>

Imports System
Imports System.Web
Imports SV.Portal.BANKING
Public Class GetWithdrawT : Implements IHttpHandler
    Private account, type As String
    Public Sub ProcessRequest(ByVal context As HttpContext) Implements IHttpHandler.ProcessRequest
        context.Response.ContentType = "text/html"
        If context.Request.Item("ACCNO") IsNot Nothing Then
            account = context.Request.Item("ACCNO")
        Else
            account = ""
        End If
        If context.Request.Item("type") IsNot Nothing Then
            type = context.Request.Item("type")
        Else
            type = 1
        End If
        Dim html As String = ""
        html = getContext(account, type)
        context.Response.Write(html)
    End Sub
    Private Function getContext(id As String, type As String) As String
        Dim _html = ""
        Dim ctl As New BSILSVTRANSCController()
        Dim objTK As New BSILTLInfo
        objTK = New BSILTLController().GetById(account)
        Dim vl As New Decimal
        If type = 1 Then
            vl = ctl.GetBlance(account, objTK.TKTYPE)
        Else
            vl = ctl.getLai(account)
        End If
        _html &= vl
        Return _html
    End Function
    Public ReadOnly Property IsReusable() As Boolean Implements IHttpHandler.IsReusable
        Get
            Return False
        End Get
    End Property

End Class