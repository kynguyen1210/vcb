
Imports Microsoft.VisualBasic
Imports System
Imports System.Web.UI
Imports System.Web.UI.WebControls
Imports DevExpress.Web.Data
Imports DevExpress.Web
Imports SV.Portal.Library
Imports SV.Portal.Banking
Namespace SV.Portal.UI.Functions.SIL_CO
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
            Dim objCon As New BSILCOController
            Dim objInfo As BSILCOInfo
            objInfo = objCon.GetById(_ItemId)
            If objInfo IsNot Nothing Then
                txtNT4.Text = objInfo.NT4
                txtCCDCID.Text = objInfo.CCDCID
                txtCCDNAM.Text = objInfo.CCDNAM
                txtXCDAMT.Text = objInfo.XCDAMT
                txtCIF.Text = objInfo.CIF
                txtSOHD.Text = objInfo.SOHD
                txtSTAT.Text = objInfo.STAT
                txtCATE.Text = objInfo.CATE
                '---------------------
                txtNT4.Enabled = False
                txtCCDCID.Enabled = False
                txtCCDNAM.Enabled = False
                txtXCDAMT.Enabled = False
                txtCIF.Enabled = False
                txtSOHD.Enabled = False
                txtSTAT.Enabled = False
                txtCATE.Enabled = False
                '---------------------
            End If
        End Sub

        Private Function GetInfo() As BSILCOInfo
            Dim objInfo As New BSILCOInfo
            Try
                objInfo.NT4 = txtNT4.Text
                objInfo.CCDCID = txtCCDCID.Text
                objInfo.CCDNAM = txtCCDNAM.Text
                objInfo.XCDAMT = txtXCDAMT.Text
                objInfo.CIF = txtCIF.Text
                objInfo.SOHD = txtSOHD.Text
                objInfo.STAT = txtSTAT.Text
                objInfo.CATE = txtCATE.Text
                Return objInfo
            Catch
                Return Nothing
            End Try
        End Function

        Public Overrides Sub Delete(ByVal sender As Object, ByVal args As ToolboxEventArgs)
            MyBase.Delete(sender, args)
            Try
                Dim ctl As New BSILCOController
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
                Dim ctl As New BSILCOController
                Response.Redirect(EditURL(TabId))
            Catch ex As Exception

            End Try
        End Sub
        Public Overrides Sub Save(ByVal sender As Object, ByVal args As ToolboxEventArgs)
            MyBase.Save(sender, args)
            '   Try
            Dim ctl As New BSILCOController
            Dim obj As New BSILCOInfo
            obj = GetInfo()
            If obj IsNot Nothing Then
                If Request.Item("objId") IsNot Nothing Then
                    obj.CCDCID = Request.Item("objId")
                    ctl.Update(obj)
                Else
                    obj.CCDCID = txtCCDCID.Text
                    ctl.Insert(obj)
                End If
            End If
            'Catch ex As Exception

            'End Try
        End Sub
    End Class
End Namespace

