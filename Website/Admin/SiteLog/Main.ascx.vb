'*****************************************
'Author         :KyNX 
'Created Date   :
'Edit           :KyNX 01/10/2006
'Comment        :
'               :
'History        :
'******************************************
Imports SV.Portal.UI.ToolboxActionInfo
Imports SV.Portal.Library
Imports SV.Portal.Common

Namespace SV.Portal.UI.Admin.ManageUsers
    Partial Class Main
        Inherits PortalModuleBase

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load
            Dim strAction As String = ""
            Dim oControl As AdminToolboxBase
            toolbox.ImageHeader = "~/images/header/icon-48-category.png"
            toolbox.Title = "Lưu vết hệ thống"
            Dim arrActions As New ArrayList
            If Security.CheckModuleRole(Username, TabId, ModuleId) <> -1 Then
                oControl = LoadControl("inc_LogList.ascx")
                oControl.ModuleConfiguration = Me.ModuleConfiguration
                arrActions.Add(New ToolboxActionInfo(EToolboxAction.Delete, "Xóa"))
                arrActions.Add(New ToolboxActionInfo(EToolboxAction.Back, "Đóng"))
                toolbox.Actions = arrActions
                toolbox.DelegateHandlers(oControl)
                phdContent.Controls.Add(oControl)
            Else
                ModuleException.PortalLoadException(phdContent, "Bạn chưa có quyền sử dụng chức năng này!", ModuleException.ExceptionType.Warning)
            End If
        End Sub
    End Class
End Namespace
