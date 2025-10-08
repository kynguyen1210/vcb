Imports SV.Portal.UI.ToolboxActionInfo
Imports SV.Portal.Library
Imports SV.Portal.Common
Imports SV.Portal.BANKING
Namespace SV.Portal.UI.Functions.Resource
    Public Class Main
        Inherits AdminPortalModuleBase
        Private objPortalSettings As PortalSettings
        Protected tabName, HomeTab As String

#Region "Fields"
        Public code As String
        Public viVN As String
        Public enEn As String
#End Region
        Private Sub GetText()
            Try
                Dim hashField As Hashtable
                Dim language As String = Session("lang")
                hashField = New ResourceController().GetAll("Tabs", language)
                HomeTab = hashField.Item("Admin.Tabs.HomeTab").ToString()
                If (Session("lang") = "vi-VN") Then
                    tabName = New TabController().GetByID(TabId).TabName
                Else
                    tabName = New TabController().GetByID(TabId).TabName_en
                End If

                hashField = New ResourceController().GetAll("Resources", language)

                code = hashField.Item("Admin.Resources.code").ToString()
                viVN = hashField.Item("Admin.Resources.viVN").ToString()
                enEn = hashField.Item("Admin.Resources.enEn").ToString()


            Catch ex As Exception

            End Try
        End Sub
        Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load
            Dim strAction As String = ""
            GetText()
            Dim hashModuleSettings As Hashtable
            hashModuleSettings = ModuleSettingController.ModuleSetting_GetAllByModuleId(ModuleId)
            strAction = hashModuleSettings.Item("DisplayControl")
            Dim arrActions As New ArrayList
            strAction = "Inc_Default.ascx"
            Dim oControl As AdminToolboxBase
            oControl = LoadControl(strAction)
            Me.phdContent.Controls.Add(oControl)
        End Sub

    End Class
End Namespace

