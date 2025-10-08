Imports SV.Portal.Library
Imports SV.Portal.Workflow
Imports Microsoft.VisualBasic
Imports System
Imports System.Web.UI
Imports System.Web.UI.WebControls
Imports DevExpress.Web.Data
Imports DevExpress.Web
Imports DevExpress.Export

Namespace SV.Portal.UI.TCDB.DanhMuc.chuong
    Partial Class Inc_Default
        Inherits AdminToolboxBase


        Protected Sub grid_RowUpdating(sender As Object, e As ASPxDataUpdatingEventArgs) Handles grid.RowUpdating
            SQLDataSource.UpdateParameters("updatedby").DefaultValue = UserId
            Dim pid = e.NewValues("ProjectID")
            Dim oid = e.NewValues("ObjectTypeId")
            If (pid > 0) Then
                Dim pname As String = New OrganizationController().GetById(pid).name
                SQLDataSource.UpdateParameters("ProjectName").DefaultValue = pname
            End If
            If (oid > 0) Then
                Dim oname As String = New WFObjectController().GetById(pid).Name
                SQLDataSource.UpdateParameters("ObjectTypeName").DefaultValue = oname
            End If
        End Sub

        Protected Sub grid_RowInserting(sender As Object, e As ASPxDataInsertingEventArgs) Handles grid.RowInserting
            SQLDataSource.InsertParameters("createdby").DefaultValue = UserId
            Dim pid = e.NewValues("ProjectID")
            Dim oid = e.NewValues("ObjectTypeId")
            If (pid > 0) Then
                Dim pname As String = New OrganizationController().GetById(pid).name
                SQLDataSource.UpdateParameters("ProjectName").DefaultValue = pname
            End If
            If (oid > 0) Then
                Dim oname As String = New WFObjectController().GetById(pid).Name
                SQLDataSource.UpdateParameters("ObjectTypeName").DefaultValue = oname
            End If
        End Sub
        Protected Sub hyperLink_Init(ByVal sender As Object, ByVal e As EventArgs)
            Dim link As ASPxHyperLink = CType(sender, ASPxHyperLink)

            Dim templateContainer As GridViewDataItemTemplateContainer = CType(link.NamingContainer, GridViewDataItemTemplateContainer)

            Dim rowVisibleIndex As Integer = templateContainer.VisibleIndex
            Dim ID As String = templateContainer.Grid.GetRowValues(rowVisibleIndex, "ID").ToString()
            Dim proId As String = templateContainer.Grid.GetRowValues(rowVisibleIndex, "ProjectID").ToString()
            Dim contentUrl As String = String.Format("{0}?wfId={1}&userid={2}&username={3}&proId={4}", "/Pages/AddSteps.aspx", ID, UserId, Username, proId)
            link.ImageUrl = "/images/admin/report6.png"
            link.NavigateUrl = "javascript:void(0);"
            link.Text = String.Format("Bước")
            link.ToolTip = "Cấu hình các bước trong quy trình"
            link.ClientSideEvents.Click = String.Format("function(s, e) {{ ShowInfo('{0}'); }}", contentUrl)
        End Sub
        Protected Sub hyperDetailLink_Init(ByVal sender As Object, ByVal e As EventArgs)
            Dim link As ASPxHyperLink = CType(sender, ASPxHyperLink)
            Dim templateContainer As GridViewDataItemTemplateContainer = CType(link.NamingContainer, GridViewDataItemTemplateContainer)
            Dim rowVisibleIndex As Integer = templateContainer.VisibleIndex
            Dim ID As String = templateContainer.Grid.GetRowValues(rowVisibleIndex, "ID").ToString()
            Dim proId As String = templateContainer.Grid.GetRowValues(rowVisibleIndex, "ProjectID").ToString()
            Dim contentUrl As String = String.Format("{0}?wfId={1}&userid={2}&username={3}&proId={4}", "/Pages/DetailStep.aspx", ID, UserId, Username, proId)
            link.ImageUrl = "/images/admin/report25.png"
            link.NavigateUrl = "javascript:void(0);"
            link.Text = String.Format("Bước")
            link.ToolTip = "Cấu hình chi tiết quy trình"
            popupDetail.Maximized = True
            link.ClientSideEvents.Click = String.Format("function(s, e) {{ ShowInfoDetail('{0}'); }}", contentUrl)
        End Sub
        Protected Sub grid_CustomCallback(sender As Object, e As ASPxGridViewCustomCallbackEventArgs)
            TryCast(sender, ASPxGridView).DataBind()
        End Sub
        Protected Sub grid_RowUpdated(sender As Object, e As ASPxDataUpdatedEventArgs)

        End Sub

    End Class
End Namespace

