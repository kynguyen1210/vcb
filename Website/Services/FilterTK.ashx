<%@ WebHandler Language="VB" Class="FilterCIFNO" %>

Imports System
Imports System.Web
Imports SV.Portal.BANKING
Public Class FilterCIFNO : Implements IHttpHandler
    Private CFINo, TK, CustNo, CustType, CustName As String
    Public Sub ProcessRequest(ByVal context As HttpContext) Implements IHttpHandler.ProcessRequest
        context.Response.ContentType = "application/json; charset=utf-8"
        If context.Request.Item("CFINO") IsNot Nothing Then
            CFINo = context.Request.Item("CFINO")
        Else
            CFINo = ""
        End If
        If context.Request.Item("TK") IsNot Nothing Then
            TK = context.Request.Item("TK")
        Else
            TK = ""
        End If
        If context.Request.Item("CustName") IsNot Nothing Then
            CustName = context.Request.Item("CustName")
        Else
            CustName = ""
        End If
        If context.Request.Item("CustNo") IsNot Nothing Then
            CustNo = context.Request.Item("CustNo")
        Else
            CustNo = ""
        End If
        If context.Request.Item("CustType") IsNot Nothing Then
            CustType = context.Request.Item("CustType")
        Else
            CustType = ""
        End If

        Dim html As String = ""
        html = getContext(CFINo, TK, CustName, CustType, CustNo)
        context.Response.Write(html)
    End Sub
    Private Function getContext(id As String, TK As String, custname As String, DocId As String, DocType As String) As String
        Dim _html = ""
        Dim serializer = New System.Web.Script.Serialization.JavaScriptSerializer()
        Dim ctl As New BSILTLController()
        Dim arr As New ArrayList
        arr = ctl.Filter(id, TK, custname, DocId, DocType)
        Return serializer.Serialize(arr)
    End Function
    Public ReadOnly Property IsReusable() As Boolean Implements IHttpHandler.IsReusable
        Get
            Return False
        End Get
    End Property

End Class