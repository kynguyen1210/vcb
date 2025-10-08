<%@ WebHandler Language="VB" Class="AntiBotImage" %>
Imports System.Data
Imports System.Configuration
Imports System.Web
Imports System.Web.SessionState
Imports System.Web.Security
Imports System.Web.UI
Imports System.Web.UI.WebControls
Imports System.Web.UI.WebControls.WebParts
Imports System.Web.UI.HtmlControls
Imports System.Drawing
Imports System.Drawing.Drawing2D
Imports System.Drawing.Imaging
Imports System.Text
Imports RandomIMG

''' <summary>
''' This Handler renders out a so called Anti-Bot image. It is used to prevent bots from making automatic entries in the guestbook.
''' The random text for the image is taken out of the session-variable "antibotimage". If this value is not present in the session, a empty gif is returned.
''' </summary>
Public Class SetSession
    Implements IHttpHandler, IRequiresSessionState
#Region "IHttpHandler Members"

    Public ReadOnly Property IsReusable() As Boolean Implements IHttpHandler.IsReusable
        Get
            Return True
        End Get
    End Property

    Public Sub ProcessRequest(ByVal context As HttpContext) Implements IHttpHandler.ProcessRequest
        If (HttpContext.Current.Session("Expand") = "True") Then
            HttpContext.Current.Session.Add("Expand", True)
        Else
            HttpContext.Current.Session.Add("Expand", False)
        End If
    End Sub

#End Region



End Class
