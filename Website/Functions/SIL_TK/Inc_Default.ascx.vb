
Imports Microsoft.VisualBasic
Imports System
Imports System.Web.UI
Imports System.Web.UI.WebControls
Imports DevExpress.Web.Data
Imports DevExpress.Web
Imports SV.Portal.Library
Imports SV.Portal.Banking
Namespace SV.Portal.UI.Functions.SIL_TK
    Partial Class Inc_Default
        Inherits AdminToolboxBase
        Private dvid As Integer
        Protected Sub Page_Load(sender As Object, e As EventArgs) Handles Me.Load
            If Not IsPostBack Then
                ShowInfo()
            End If
        End Sub

        Private Sub ShowInfo()
            If Request.Item("objId") Is Nothing Then
                Return
            End If
            Dim _ItemId As String = Request.Item("objId")
            Dim objCon As New BSILTKController
            Dim objInfo As New BSILTKInfo
            objInfo = objCon.GetById(_ItemId)
            txtTK.Text = objInfo.TK
            txtVCBTYP.Text = objInfo.VCBTYP
            txtBNKCOD.Text = objInfo.BNKCOD
            txtBNKTYP.Text = objInfo.BNKTYP
            '---------------------
            txtTK.Enabled = False
            txtVCBTYP.Enabled = False
            txtBNKCOD.Enabled = False
            txtBNKTYP.Enabled = False
            '---------------------
        End Sub
        Private Function GetInfo() As BSILTKInfo
            Dim objInfo As New BSILTKInfo
            Try

                objInfo.TK = txtTK.Text
                objInfo.VCBTYP = txtVCBTYP.Text
                objInfo.BNKCOD = txtBNKCOD.Text
                objInfo.BNKTYP = txtBNKTYP.Text
                Return objInfo
            Catch
                Return Nothing
            End Try
        End Function

        Public Overrides Sub Delete(ByVal sender As Object, ByVal args As ToolboxEventArgs)
            MyBase.Delete(sender, args)
            Try
                Dim ctl As New BSILTKController
                If Request.Item("objId") IsNot Nothing Then
                    Dim objId = Request.Item("objId")
                    ctl.Delete(objId)
                End If
            Catch ex As Exception

            End Try
        End Sub
        Public Overrides Sub Add(ByVal sender As Object, ByVal args As ToolboxEventArgs)
            MyBase.Add(sender, args)
            Try
                Dim ctl As New BSILTKController
                Response.Redirect(EditURL(TabId))
            Catch ex As Exception

            End Try
        End Sub
        Public Overrides Sub Save(ByVal sender As Object, ByVal args As ToolboxEventArgs)
            MyBase.Save(sender, args)
            Try
                Dim ctl As New BSILTKController
                Dim obj As New BSILTKInfo
                obj = GetInfo()
                If obj IsNot Nothing Then
                    If Request.Item("objId") IsNot Nothing Then
                        obj.TK = Request.Item("objId")
                        ctl.Update(obj)
                    Else
                        obj.TK = txtTK.Text
                        ctl.Insert(obj)
                    End If
                End If
            Catch ex As Exception
            End Try
        End Sub

    End Class
End Namespace

