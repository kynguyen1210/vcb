
Imports Microsoft.VisualBasic
Imports System
Imports System.Web.UI
Imports System.Web.UI.WebControls
Imports DevExpress.Web.Data
Imports DevExpress.Web
Imports SV.Portal.Library
Imports SV.Portal.Banking
Namespace SV.Portal.UI.Functions.SIL_KH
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
            Dim objCon As New BSILKHController
            Dim objInfo As New BSILKHInfo
            objInfo = objCon.GetById(_ItemId)
            txtTK.Text = objInfo.TK
            txtTKTYPE.Text = objInfo.TKTYPE
            txtNT4.Text = objInfo.NT4
            txtGLTYPE.Text = objInfo.GLTYPE
            txtBNKCOD.Text = objInfo.BNKCOD
            txtBNKTYP.Text = objInfo.BNKTYP
            txtCFNO.Text = objInfo.CFNO
            txtPRDTYP.Text = objInfo.PRDTYP
            txtGLGRCD.Text = objInfo.GLGRCD
            txtGLABAL.Text = objInfo.GLABAL
            txtVCBOFR.Text = objInfo.VCBOFR
            txtCFCUST.Text = objInfo.CFCUST
            txtCFCLSL.Text = objInfo.CFCLSL
            txtRSVCHA1.Text = objInfo.RSVCHA1
            txtRSVCHA2.Text = objInfo.RSVCHA2
            txtRSVCHA3.Text = objInfo.RSVCHA3
            txtRSVCHA4.Text = objInfo.RSVCHA4
            txtRSVCHA5.Text = objInfo.RSVCHA5
            txtRSVCHA6.Text = objInfo.RSVCHA6
            txtRSVCHA7.Text = objInfo.RSVCHA7
            txtRSVNUM1.Text = objInfo.RSVNUM1
            txtRSVNUM2.Text = objInfo.RSVNUM2
            txtRSVNUM3.Text = objInfo.RSVNUM3
            txtRSVNUM4.Text = objInfo.RSVNUM4
            '---------------------
            txtTK.Enabled = False
            txtTKTYPE.Enabled = False
            txtNT4.Enabled = False
            txtGLTYPE.Enabled = False
            txtBNKCOD.Enabled = False
            txtBNKTYP.Enabled = False
            txtCFNO.Enabled = False
            txtPRDTYP.Enabled = False
            txtGLGRCD.Enabled = False
            txtGLABAL.Enabled = False
            txtVCBOFR.Enabled = False
            txtCFCUST.Enabled = False
            txtCFCLSL.Enabled = False
            txtRSVCHA1.Enabled = False
            txtRSVCHA2.Enabled = False
            txtRSVCHA3.Enabled = False
            txtRSVCHA4.Enabled = False
            txtRSVCHA5.Enabled = False
            txtRSVCHA6.Enabled = False
            txtRSVCHA7.Enabled = False
            txtRSVNUM1.Enabled = False
            txtRSVNUM2.Enabled = False
            txtRSVNUM3.Enabled = False
            txtRSVNUM4.Enabled = False
            '---------------------
        End Sub

        Private Function GetInfo() As BSILKHInfo
            Dim objInfo As New BSILKHInfo
            Try
                objInfo.TK = txtTK.Text
                objInfo.TKTYPE = txtTKTYPE.Text
                objInfo.NT4 = txtNT4.Text
                objInfo.GLTYPE = txtGLTYPE.Text
                objInfo.BNKCOD = txtBNKCOD.Text
                objInfo.BNKTYP = txtBNKTYP.Text
                objInfo.CFNO = txtCFNO.Text
                objInfo.PRDTYP = txtPRDTYP.Text
                objInfo.GLGRCD = txtGLGRCD.Text
                objInfo.GLABAL = txtGLABAL.Text
                objInfo.VCBOFR = txtVCBOFR.Text
                objInfo.CFCUST = txtCFCUST.Text
                objInfo.CFCLSL = txtCFCLSL.Text
                objInfo.RSVCHA1 = txtRSVCHA1.Text
                objInfo.RSVCHA2 = txtRSVCHA2.Text
                objInfo.RSVCHA3 = txtRSVCHA3.Text
                objInfo.RSVCHA4 = txtRSVCHA4.Text
                objInfo.RSVCHA5 = txtRSVCHA5.Text
                objInfo.RSVCHA6 = txtRSVCHA6.Text
                objInfo.RSVCHA7 = txtRSVCHA7.Text
                objInfo.RSVNUM1 = txtRSVNUM1.Text
                objInfo.RSVNUM2 = txtRSVNUM2.Text
                objInfo.RSVNUM3 = txtRSVNUM3.Text
                objInfo.RSVNUM4 = txtRSVNUM4.Text
                Return objInfo
            Catch
                Return Nothing
            End Try
        End Function


        Public Overrides Sub Delete(ByVal sender As Object, ByVal args As ToolboxEventArgs)
            MyBase.Delete(sender, args)
            Try
                Dim ctl As New BSILKHController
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
                Dim ctl As New BSILKHController
                Response.Redirect(EditURL(TabId))
            Catch ex As Exception

            End Try
        End Sub
        Public Overrides Sub Save(ByVal sender As Object, ByVal args As ToolboxEventArgs)
            MyBase.Save(sender, args)
            Try
                Dim ctl As New BSILKHController
                Dim obj As New BSILKHInfo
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

