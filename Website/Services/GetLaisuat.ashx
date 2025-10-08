<%@ WebHandler Language="VB" Class="GetLaisuat" %>

Imports System
Imports System.Web
Imports SV.Portal.BANKING
Public Class GetLaisuat : Implements IHttpHandler
    Private Type, LS As String
    Public Sub ProcessRequest(ByVal context As HttpContext) Implements IHttpHandler.ProcessRequest
        context.Response.ContentType = "text/html"
        If context.Request.Item("AT") IsNot Nothing Then
            Type = context.Request.Item("AT")
        Else
            Type = ""
        End If
        If context.Request.Item("LS") IsNot Nothing Then
            LS = context.Request.Item("LS")
        Else
            LS = 0
        End If
        Dim html As String = ""
        html = getContext(Type)
        context.Response.Write(html)
    End Sub
    Private Function getContext(id As String) As String
        Dim _html = "<option value='0'>===Chọn===</option>"
        Dim ctl As New BLIBCODEController
        Dim objTKTYPE As New BLIBCODEInfo
        Dim arrItems As ArrayList
        arrItems = ctl.GetbyCate("TKTYPE1")
        For Each obj As BLIBCODEInfo In arrItems
            If (obj.NAME = Type) Then
                objTKTYPE = obj
            End If
        Next
        Dim dt As New ArrayList
        dt = ctl.GetAll("SUBSP", Type, "TKTYPE1")
        For Each obj As BLIBCODEInfo In dt
            If obj.PARENT = objTKTYPE.CODE Then
                If obj.NAME = LS Then
                    _html &= " <option value='" & obj.NAME & "' selected='true'>" & obj.DESCR & "</option>"
                Else
                    _html &= "<option value='" & obj.NAME & "'>" & obj.DESCR & "</option>"
                End If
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