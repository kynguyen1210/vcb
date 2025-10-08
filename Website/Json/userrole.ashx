<%@ WebHandler Language="VB" Class="userrole" %>

Imports System
Imports System.Web
Imports SV.Portal.Library
Imports Newtonsoft.Json
Public Class userrole : Implements IHttpHandler
    Dim uid As Integer
    Dim action As String
    Dim id As Integer
    Public Sub ProcessRequest(ByVal context As HttpContext) Implements IHttpHandler.ProcessRequest
       
        Dim uname As String = HttpContext.Current.User.Identity.Name
        Dim action = HttpContext.Current.Request("act")
        If uname.Length > 0 And uname <> "Guest" Then
            Select Case action
                Case "select"
                    context.Response.ContentType = "application/json"
                    Dim ctl As New UserRoleController
                    Dim ar_role As ArrayList = ctl.GetAll()
                    Dim st_json As String = JsonConvert.SerializeObject(ar_role, Formatting.Indented)
                    context.Response.Write(st_json)
                Case "search"
                    context.Response.ContentType = "application/json"
                    Dim u As String = HttpContext.Current.Request("u")
                    Dim e As String = HttpContext.Current.Request("e")
                    Dim ctl As New UserController
                    Dim ar_role As ArrayList = ctl.GetByUsernameAndEmail(u, e)
                    Dim st_json As String = JsonConvert.SerializeObject(ar_role, Formatting.Indented)
                    context.Response.Write(st_json)
                Case "insert"
                    Dim uid As String = HttpContext.Current.Request("uid")
                    Dim rid As String = HttpContext.Current.Request("rid")
                    Dim obj As New UserRoleInfo
                    obj.UserID = uid
                    obj.RoleID = rid
                    obj.Enable = True
                    obj.StartDate = Now
                    obj.EndDate = Now.AddYears(100)
                    Dim ctl As New UserRoleController
                    ctl.Insert(obj)
                    context.Response.ContentType = "text/plain"
                    context.Response.Write("Cập nhật thành công!")
                Case "getid"
                    Dim id = HttpContext.Current.Request("id")
                    context.Response.ContentType = "application/json"
                    Dim ctl As New UserRoleController
                    Dim arr As ArrayList
                    arr = ctl.Filter(id, "", "")
                    Dim st_json As String = JsonConvert.SerializeObject(arr)
                    context.Response.Write(st_json)
                Case "delete"
                    context.Response.ContentType = "text/plain"
                    Dim ctl As New UserRoleController
                    ctl.Delete(id)
                    context.Response.Write("Cập nhật thành công!")
                Case Else
                    context.Response.ContentType = "application/json"
                    Dim ctl As New UserRoleController
                    Dim ar_role As ArrayList = ctl.GetAll()
                    Dim st_json As String = JsonConvert.SerializeObject(ar_role, Formatting.Indented)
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