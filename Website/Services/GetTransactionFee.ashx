<%@ WebHandler Language="VB" Class="GetTransactionFee" %>

Imports System
Imports System.Web
Imports SV.Portal.BANKING
Public Class GetTransactionFee : Implements IHttpHandler
    Private code, CURR0 As String
    Public Sub ProcessRequest(ByVal context As HttpContext) Implements IHttpHandler.ProcessRequest
        context.Response.ContentType = "text/html"
        If context.Request.Item("code") IsNot Nothing Then
            code = context.Request.Item("code")
        Else
            code = ""
        End If
        If context.Request.Item("CURR0") IsNot Nothing Then
            CURR0 = context.Request.Item("CURR0")
        Else
            CURR0 = "VND"
        End If
        Dim html = getContext(code, CURR0)
        context.Response.Write(html)
    End Sub
    Private Function getContext(code As String, curr0 As String) As String
        Dim _html = New BLIBCODEController().GetTransactionFee(code)
        Dim objEXCH As BSILSVCUREXCHInfo
        objEXCH = New BSILSVCUREXCHController().GetAll(curr0, "VND")
        If objEXCH IsNot Nothing Then
            Dim nRate As Decimal = objEXCH.VALUE
            Return CDec(_html) / nRate
        Else
            Return CDec(_html)
        End If
    End Function
    Public ReadOnly Property IsReusable() As Boolean Implements IHttpHandler.IsReusable
        Get
            Return False
        End Get
    End Property

End Class