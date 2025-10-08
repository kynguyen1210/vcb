
Imports Microsoft.VisualBasic
Imports System
Imports System.Web.UI
Imports System.Web.UI.WebControls
Imports DevExpress.Web.Data
Imports DevExpress.Web
Imports SV.Portal.Library
Imports SV.Portal.Banking
Namespace SV.Portal.UI.Functions.SIL_CM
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
            Dim objCon As New BSILCMController
            Dim objInfo As New BSILCMInfo
            objInfo = objCon.GetById(_ItemId)
            txtTK.Text = objInfo.TK
            txtTKTYPE.Text = objInfo.TKTYPE
            txtNT4.Text = objInfo.NT4
            txtAFCPNO.Text = objInfo.AFCPNO
            txtTERM.Text = objInfo.TERM
            txtDORM.Text = objInfo.DORM
            txtNPDD.Text = objInfo.NPDD
            txtNIPDD.Text = objInfo.NIPDD
            txtMATDAT.Text = objInfo.MATDAT
            txtOFFICR.Text = objInfo.OFFICR
            txtGLGRUP.Text = objInfo.GLGRUP
            txtXRLIMT.Text = objInfo.XRLIMT
            txtIFREQ.Text = objInfo.IFREQ
            txtPIPDD.Text = objInfo.PIPDD
            txtDEPTCD.Text = objInfo.DEPTCD
            txtGOODCD.Text = objInfo.GOODCD
            txtUNDLIE.Text = objInfo.UNDLIE
            txtREVOLV.Text = objInfo.REVOLV
            txtXDRINT.Text = objInfo.XDRINT
            txtDATEFD.Text = objInfo.DATEFD
            txtXILINT.Text = objInfo.XILINT
            txtXILLC.Text = objInfo.XILLC
            '---------------------
            txtTK.Enabled = False
            txtTKTYPE.Enabled = False
            txtNT4.Enabled = False
            txtAFCPNO.Enabled = False
            txtTERM.Enabled = False
            txtDORM.Enabled = False
            txtNPDD.Enabled = False
            txtNIPDD.Enabled = False
            txtMATDAT.Enabled = False
            txtOFFICR.Enabled = False
            txtGLGRUP.Enabled = False
            txtXRLIMT.Enabled = False
            txtIFREQ.Enabled = False
            txtPIPDD.Enabled = False
            txtDEPTCD.Enabled = False
            txtGOODCD.Enabled = False
            txtUNDLIE.Enabled = False
            txtREVOLV.Enabled = False
            txtXDRINT.Enabled = False
            txtDATEFD.Enabled = False
            txtXILINT.Enabled = False
            txtXILLC.Enabled = False
            '---------------------
        End Sub
        Private Function GetInfo() As BSILCMInfo
            Dim objInfo As New BSILCMInfo
            Try
                objInfo.TK = txtTK.Text
                objInfo.TKTYPE = txtTKTYPE.Text
                objInfo.NT4 = txtNT4.Text
                objInfo.AFCPNO = txtAFCPNO.Text
                objInfo.TERM = txtTERM.Text
                objInfo.DORM = txtDORM.Text
                objInfo.NPDD = txtNPDD.Text
                objInfo.NIPDD = txtNIPDD.Text
                objInfo.MATDAT = txtMATDAT.Text
                objInfo.OFFICR = txtOFFICR.Text
                objInfo.GLGRUP = txtGLGRUP.Text
                objInfo.XRLIMT = txtXRLIMT.Text
                objInfo.IFREQ = txtIFREQ.Text
                objInfo.PIPDD = txtPIPDD.Text
                objInfo.DEPTCD = txtDEPTCD.Text
                objInfo.GOODCD = txtGOODCD.Text
                objInfo.UNDLIE = txtUNDLIE.Text
                objInfo.REVOLV = txtREVOLV.Text
                objInfo.XDRINT = txtXDRINT.Text
                objInfo.DATEFD = txtDATEFD.Text
                objInfo.XILINT = txtXILINT.Text
                objInfo.XILLC = txtXILLC.Text
                Return objInfo
            Catch
                Return Nothing
            End Try
        End Function
        Public Overrides Sub Delete(ByVal sender As Object, ByVal args As ToolboxEventArgs)
            MyBase.Delete(sender, args)
            Try
                Dim ctl As New BSILCMController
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
                Dim ctl As New BSILCMController
                Response.Redirect(EditURL(TabId))
            Catch ex As Exception

            End Try
        End Sub
        Public Overrides Sub Save(ByVal sender As Object, ByVal args As ToolboxEventArgs)
            MyBase.Save(sender, args)
            '   Try
            Dim ctl As New BSILCMController
                Dim obj As New BSILCMInfo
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
            'Catch ex As Exception

            'End Try
        End Sub
    End Class
End Namespace

