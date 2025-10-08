Imports RandomIMG
Imports SV.Portal.BANKING
Imports SV.Portal.Library
Imports SV.Portal.Common
Imports DevExpress.Web.Data

Namespace SV.Portal.UI.Functions.SETTING
    Partial Class Inc_Category
        Inherits AdminToolboxBase
        Public lbCODE As String
        Public lbNAME As String
        Public lbDESCR As String
        Public lbCATE As String
        Public lbSTATUS As String
        Public lbSTT As String
        Public lbPARENT As String

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load
            SQLDataSource.SelectParameters("code").DefaultValue = Request.Item("t").ToString()
            ParentDataSource.SelectParameters("code").DefaultValue = Request.Item("t").ToString()
            Dim language As String = Session("lang")
            Dim hashField As Hashtable
            hashField = New ResourceController().GetAll("B_LIB_CODE", language)
            lbCODE = hashField.Item("Admin.B_LIB_CODE.CODE").ToString()
            lbNAME = hashField.Item("Admin.B_LIB_CODE.NAME").ToString()
            lbDESCR = hashField.Item("Admin.B_LIB_CODE.DESCR").ToString()
            lbCATE = hashField.Item("Admin.B_LIB_CODE.CATE").ToString()
            lbSTATUS = hashField.Item("Admin.B_LIB_CODE.STATUS").ToString()
            lbSTT = hashField.Item("Admin.B_LIB_CODE.STT").ToString()
            lbPARENT = hashField.Item("Admin.B_LIB_CODE.PARENT").ToString()
            grid.Columns("CODE").Caption = lbCODE
            grid.Columns("NAME").Caption = lbNAME
            grid.Columns("DESCR").Caption = lbDESCR
            grid.Columns("STATUS").Caption = lbSTATUS
            grid.Columns("STT").Caption = lbSTT
            grid.Columns("PARENT").Caption = lbPARENT
        End Sub
        Protected Sub grid_RowUpdating(sender As Object, e As ASPxDataUpdatingEventArgs) Handles grid.RowUpdating
            SQLDataSource.UpdateParameters("CATE").DefaultValue = Request.Item("t").ToString()

        End Sub

        Protected Sub grid_RowInserting(sender As Object, e As ASPxDataInsertingEventArgs) Handles grid.RowInserting
            SQLDataSource.InsertParameters("CATE").DefaultValue = Request.Item("t").ToString()
        End Sub

    End Class
End Namespace

