<%@ WebHandler Language="VB" Class="GetPeriod" %>

Imports System
Imports System.Web
Imports SV.Portal.BANKING
Public Class GetPeriod : Implements IHttpHandler
    Private tinhid, huyenid As String
    Public Sub ProcessRequest(ByVal context As HttpContext) Implements IHttpHandler.ProcessRequest
        context.Response.ContentType = "text/html"
        If context.Request.Item("CITYID") IsNot Nothing Then
            tinhid = context.Request.Item("CITYID")
        Else
            tinhid = 0
        End If
        If context.Request.Item("DISTRICTID") IsNot Nothing Then
            huyenid = context.Request.Item("DISTRICTID")
        Else
            huyenid = 0
        End If
        Dim html As String = ""
        html = getContext(tinhid)
        context.Response.Write(html)
    End Sub
    Private Function getContext(id As String) As String
        Dim _html = "<option value='0'>===Select===</option>"
        Dim ctl As New BLIBCODEController
        Dim dt As New ArrayList
        dt = ctl.GetAll("QUAN", tinhid, "CITY")
        For Each obj As BLIBCODEInfo In dt
            If obj.NAME = huyenid Then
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