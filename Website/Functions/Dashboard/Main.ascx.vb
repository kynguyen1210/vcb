Imports SV.Portal.UI.ToolboxActionInfo
Imports SV.Portal.CMS
Imports SV.Portal.Library
Imports SV.Portal.Common

Namespace SV.Portal.UI.TCDB.DanhMuc.Donvi
    Public Class Main
        Inherits AdminPortalModuleBase
        Private objPortalSettings As PortalSettings
        Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load
            Dim strAction As String = ""
            Dim hashModuleSettings As Hashtable
            hashModuleSettings = ModuleSettingController.ModuleSetting_GetAllByModuleId(ModuleId)
            strAction = hashModuleSettings.Item("DisplayControl")
            Dim arrActions As New ArrayList
            Dim oControl As AdminToolboxBase
            Try
                oControl = LoadControl(strAction)
            Catch ex As Exception
                oControl = LoadControl("Inc_System.ascx")
            End Try
            oControl.ModuleConfiguration = Me.ModuleConfiguration
            Me.phdContent.Controls.Add(oControl)
        End Sub
    End Class
End Namespace

