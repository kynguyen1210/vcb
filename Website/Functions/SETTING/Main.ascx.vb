Imports SV.Portal.UI.ToolboxActionInfo
Imports SV.Portal.Library
Imports SV.Portal.Common
Imports SV.Portal.BANKING
Namespace SV.Portal.UI.Functions.SETTING
    Public Class Main
        Inherits AdminPortalModuleBase
        Private objPortalSettings As PortalSettings
        Protected tabName, HomeTab As String
        Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load
            Dim strAction As String = ""
            GetText()
            Dim hashModuleSettings As Hashtable
            hashModuleSettings = ModuleSettingController.ModuleSetting_GetAllByModuleId(ModuleId)
            strAction = hashModuleSettings.Item("DisplayControl")
            Dim arrActions As New ArrayList
            If Request.Item("t") IsNot Nothing Then
                strAction = "Inc_Category.ascx"
                arrActions.Add(New ToolboxActionInfo(EToolboxAction.Save, "Import", "", "", "OnClick", "ShowInfo('/Pages/VCB/SIL_Import.aspx?TabId=" & TabId & "&cate=" & Request.Item("t") & "'); return false;"))
            Else
                strAction = "Inc_Default.ascx"
            End If
            Dim oControl As AdminToolboxBase
            oControl = LoadControl(strAction)
            toolbox.Actions = arrActions
            toolbox.DelegateHandlers(oControl)
            Me.phdContent.Controls.Add(oControl)
        End Sub
        Private Sub GetText()
            Try
                Dim language As String = Session("lang")
                Dim hashField As Hashtable
                hashField = New ResourceController().GetAll("Tabs", language)
                HomeTab = hashField.Item("Admin.Tabs.HomeTab").ToString()
                If (Session("lang") = "vi-VN") Then
                    tabName = New TabController().GetByID(TabId).TabName
                Else
                    tabName = New TabController().GetByID(TabId).TabName_en
                End If

            Catch ex As Exception

            End Try

        End Sub
    End Class
End Namespace

