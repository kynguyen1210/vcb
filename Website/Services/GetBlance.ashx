<%@ WebHandler Language="VB" Class="GetBlance" %>

Imports System
Imports System.Web
Imports SV.Portal.BANKING
Public Class GetBlance : Implements IHttpHandler
    Private account, tinh_id As String
    Public Sub ProcessRequest(ByVal context As HttpContext) Implements IHttpHandler.ProcessRequest
        context.Response.ContentType = "text/html"
        If context.Request.Item("ACC") IsNot Nothing Then
            account = context.Request.Item("ACC")
        Else
            account = ""
        End If
        Dim html As String = ""
        html = getContext(account)
        context.Response.Write(html)
    End Sub
    Private Function getContext(id As String) As String
        Dim _html = ""
        Dim ctl As New BSILSVTRANSCController()
        Dim objTK As New BSILTLInfo
        objTK = New BSILTLController().GetById(account)
        Dim vl As New Decimal
        vl = ctl.GetBlance(account, objTK.TKTYPE)
        _html &= vl
        Return _html
    End Function
    Public ReadOnly Property IsReusable() As Boolean Implements IHttpHandler.IsReusable
        Get
            Return False
        End Get
    End Property

End Class