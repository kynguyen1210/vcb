<%@ WebHandler Language="VB" Class="dmtinhthanh" %>

Imports System
Imports System.Web
Imports SV.Portal.Library
Imports Newtonsoft.Json
Public Class dmtinhthanh : Implements IHttpHandler
    Dim uid As Integer
    Dim action As String
    Dim id As Integer
    Public Sub ProcessRequest(ByVal context As HttpContext) Implements IHttpHandler.ProcessRequest
       
        Dim uname As String = HttpContext.Current.User.Identity.Name
        Dim action = HttpContext.Current.Request("act")
        Dim id = HttpContext.Current.Request("id")
        If uname.Length > 0 And uname <> "Guest" Then
            Select Case action
                Case "select"
                    context.Response.ContentType = "application/json"
                    Dim ctl As New ModuleDefinitionController
                    Dim ar_dmtinhthanh As ArrayList = ctl.GetAll()
                    Dim st_json As String = JsonConvert.SerializeObject(ar_dmtinhthanh, Formatting.Indented)
                    context.Response.Write(st_json)
                Case "getid"
                    context.Response.ContentType = "application/json"
                    Dim ctl As New ModuleDefinitionController
                    Dim obj As ModuleDefinitionInfo
                    obj = ctl.GetByID(id)
                    Dim st_json As String = JsonConvert.SerializeObject(obj)
                    context.Response.Write(st_json)
                Case "delete"
                    context.Response.ContentType = "text/plain"
                    Dim ctl As New ModuleDefinitionController
                    ctl.Delete(id)
                    context.Response.Write("Cập nhật thành công!")
                Case Else
                    context.Response.ContentType = "application/json"
                    Dim ctl As New ModuleDefinitionController
                    Dim ar_dmtinhthanh As ArrayList = ctl.GetAll()
                    Dim st_json As String = JsonConvert.SerializeObject(ar_dmtinhthanh, Formatting.Indented)
                    context.Response.Write(st_json)
            End Select
        End If
      
    End Sub
 
    Public ReadOnly Property IsReusable() As Boolean Implements IHttpHandler.IsReusable
        Get
            Return False
        End Get
    End Property

End Class