Imports SV.Portal.UI.ToolboxActionInfo
Imports SV.Portal.Library
Imports SV.Portal.Common
Imports SV.Portal.Banking
Namespace SV.Portal.UI.Functions.SIL_CM
    Public Class Main
        Inherits AdminPortalModuleBase
        Private objPortalSettings As PortalSettings
        Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load
            Getdata()
            Dim strAction As String = ""
            Dim hashModuleSettings As Hashtable
            hashModuleSettings = ModuleSettingController.ModuleSetting_GetAllByModuleId(ModuleId)
            strAction = hashModuleSettings.Item("DisplayControl")
            Dim arrActions As New ArrayList
            Dim oControl As AdminToolboxBase
            Try
                oControl = LoadControl(strAction)
            Catch ex As Exception
                oControl = LoadControl("Inc_Default.ascx")
            End Try
            arrActions.Add(New ToolboxActionInfo(EToolboxAction.Add, "Thêm mới", "", "CheckInput"))
            arrActions.Add(New ToolboxActionInfo(EToolboxAction.Save, "Cập nhật", "", "CheckInput"))
            arrActions.Add(New ToolboxActionInfo(EToolboxAction.Delete, "Xóa", "", "", "OnClick", "javascript:return confirm('Bạn có chắc chắn muốn xóa thông tin này không?')"))
            oControl.ModuleConfiguration = Me.ModuleConfiguration
            toolbox.Actions = arrActions
            toolbox.DelegateHandlers(oControl)
            Me.phdContent.Controls.Add(oControl)
        End Sub
        Private Sub Getdata()
            Dim ctl As New BSILCMController
            rptData.DataSource = ctl.GetAll()
            rptData.DataBind()
        End Sub
    End Class
End Namespace

