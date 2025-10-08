Imports SV.Portal.UI.ToolboxActionInfo
Imports SV.Portal.Library
Imports SV.Portal.Common

Namespace SV.Portal.UI.TCDB.DanhMuc.TinhThanh
    Public Class Main
        Inherits AdminPortalModuleBase
        Private objPortalSettings As PortalSettings

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load
            Try
                Dim arrActions As New ArrayList
                Dim oControl As AdminToolboxBase
                oControl = LoadControl("Inc_Default.ascx")
                Me.phdContent.Controls.Add(oControl)
            Catch ex As Exception
                NotificationStore.Add(New NotificationInfo(NotificationInfo.MessageType.Exception, ex.ToString))
            End Try
        End Sub
    End Class
End Namespace

