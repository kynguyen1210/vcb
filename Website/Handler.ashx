<%@ WebHandler Language="VB" Class="Handler" %>

Imports System
Imports System.Web
Imports System.Drawing.Imaging
Imports System.Drawing
Imports RandomIMG


Public Class Handler : Implements IHttpHandler
    
    Public Sub ProcessRequest(ByVal context As HttpContext) Implements IHttpHandler.ProcessRequest
        'context.Response.ContentType = "text/plain"
        'context.Response.Write("Hello World")
               
        context.Response.ContentType = "image/jpeg"
        context.Response.Cache.SetCacheability(HttpCacheability.NoCache)
        context.Response.BufferOutput = False
        
        '' Get text
        Dim s As String = "No Text"
        If (Not context.Request.QueryString("c") Is Nothing) And (context.Request.QueryString("c") <> "") Then
            Dim enc As String = context.Request.QueryString("c").ToString()
            '' space was replaced with + to prevent error
            enc = enc.Replace(" ", "+")
                        Try                
                s = Encryptor.Decrypt(enc, "srgerg$%^bg", Convert.FromBase64String("srfjuoxp"))
            Catch ex As Exception

            End Try
        End If
       
        '' Get dimensions
        Dim w As Integer = 100
        Dim h As Integer = 30
        '' Width
        If (Not context.Request.QueryString("w") Is Nothing) And (context.Request.QueryString("w") <> "") Then
            Try
                w = Convert.ToInt32(context.Request.QueryString("w"))
            Catch ex As Exception
            End Try
        End If
        '' Height
        If (Not context.Request.QueryString("h") Is Nothing) And (context.Request.QueryString("h") <> "") Then
            Try
                h = Convert.ToInt32(context.Request.QueryString("h"))
            Catch ex As Exception
            End Try
        End If
        '' Color
        Dim Bc As Color = Color.White
        
        If (Not context.Request.QueryString("bc") Is Nothing) And (context.Request.QueryString("bc") <> "") Then
        
            Try
            
                Dim bc1 As String = context.Request.QueryString("bc").ToString().Insert(0, "#")
                Bc = ColorTranslator.FromHtml(bc1)
            Catch ex As Exception
            End Try
        End If
        '' Generate image
        Dim ci As RandomImage = New RandomImage(s, Bc, w, h)
        
        
        '' Return
        ci.Image.Save(context.Response.OutputStream, ImageFormat.Jpeg)
        '' Dispose
        ''ci.Dispose()          
                  
    End Sub
 
    Public ReadOnly Property IsReusable() As Boolean Implements IHttpHandler.IsReusable
        Get
            Return False
        End Get
    End Property

End Class