<%@ WebHandler Language="VB" Class="GetPaymentCard" %>
Imports System.Globalization
Imports System
Imports System.Web
Imports SV.Portal.Banking
Public Class GetPaymentCard : Implements IHttpHandler
    Private NO, ACC_NO, TYPE As String
    Private amount As Decimal
    Public Sub ProcessRequest(ByVal context As HttpContext) Implements IHttpHandler.ProcessRequest

        context.Response.ContentType = "text/html"
        If context.Request.Item("NO") IsNot Nothing Then
            NO = context.Request.Item("NO")
        Else
            NO = ""
        End If
        If context.Request.Item("ACC_NO") IsNot Nothing Then
            ACC_NO = context.Request.Item("ACC_NO")
        Else
            ACC_NO = ""
        End If
        If context.Request.Item("TYPE") IsNot Nothing Then
            TYPE = context.Request.Item("TYPE")
        Else
            TYPE = ""
        End If
        Dim obj As New BSILTTCARDInfo
        Dim ctl As New BSILTTCARDController
        obj = ctl.GetById(NO, ACC_NO)
        Dim html As String
        If obj IsNot Nothing Then
            Select Case TYPE
                Case "DNTT"
                    html = obj.DNMIN & "|" & obj.NAME
                Case "DNSK"
                    html = obj.DNSK & "|" & obj.NAME
                Case "DNHM"
                    html = obj.DNHM & "|" & obj.NAME
                Case "DNPM"
                    html = obj.DNPAYMENT & "|" & obj.NAME
                Case "OTHER"
                    html = "0|" & obj.NAME
                Case Else
                    html = "0|" & obj.NAME
            End Select

        Else
            html = "|"
        End If
        context.Response.Write(html)
    End Sub

    Public ReadOnly Property IsReusable() As Boolean Implements IHttpHandler.IsReusable
        Get
            Return False
        End Get
    End Property

End Class