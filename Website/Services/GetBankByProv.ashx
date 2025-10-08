<%@ WebHandler Language="VB" Class="GetBankByProv" %>

Imports System
Imports System.Web
Imports SV.Portal.Banking
Public Class GetBankByProv : Implements IHttpHandler
    Private tinhid, bankid As String
    Public Sub ProcessRequest(ByVal context As HttpContext) Implements IHttpHandler.ProcessRequest
        context.Response.ContentType = "text/html"
        If context.Request.Item("ProId") IsNot Nothing Then
            tinhid = context.Request.Item("ProId")
        Else
            tinhid = 0
        End If
        If context.Request.Item("Bankid") IsNot Nothing Then
            bankid = context.Request.Item("Bankid")
        Else
            bankid = 0
        End If
        Dim html As String = ""
        html = getContext(tinhid)
        context.Response.Write(html)
    End Sub
    Private Function getContext(id As String) As String
        Dim _html = "<option value='0'>===Select===</option>"
        Dim ctl As New BLIBCODEController
        Dim dt As New ArrayList
        dt = ctl.GetbyProvinceId(id)
        For Each obj As BLIBCODEInfo In dt
            If obj.NAME = bankid Then
                _html &= " <option value='" & obj.NAME & "' selected='true'>" & obj.DESCR & "</option>"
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