Imports SV.Portal.Library
Imports SV.Portal.Workflow
Imports Microsoft.VisualBasic
Imports System
Imports System.Web.UI
Imports System.Web.UI.WebControls
Imports DevExpress.Web.Data
Imports DevExpress.Web
Imports DevExpress.Export
Imports SV.Portal.BANKING


Namespace SV.Portal.UI.TCDB.DanhMuc.chuong
    Partial Class Inc_Default
        Inherits AdminToolboxBase

        Protected Sub hyperNextLink_Init(ByVal sender As Object, ByVal e As EventArgs)
            Try
                Dim link As ASPxHyperLink = CType(sender, ASPxHyperLink)
                Dim templateContainer As GridViewDataItemTemplateContainer = CType(link.NamingContainer, GridViewDataItemTemplateContainer)
                Dim rowVisibleIndex As Integer = templateContainer.VisibleIndex
                Dim currentAssignId As String = templateContainer.Grid.GetRowValues(rowVisibleIndex, "ID").ToString()
                Dim ActionTypeId As String = templateContainer.Grid.GetRowValues(rowVisibleIndex, "ActionTypeId").ToString()
                Dim ObjId As String = templateContainer.Grid.GetRowValues(rowVisibleIndex, "ObjectID").ToString()
                Dim ObjectType As String = templateContainer.Grid.GetRowValues(rowVisibleIndex, "ObjectType").ToString()
                Dim IsFinal As String = templateContainer.Grid.GetRowValues(rowVisibleIndex, "IsFinal").ToString()
                Dim contentUrl As String
                If ActionTypeId = "1" Then
                    If (CBool(IsFinal)) Then
                        contentUrl = String.Format("{0}?objid={1}&userid={2}&username={3}&currentAssignId={4}&objType={5}", "/Pages/FinalComplete.aspx", ObjId, UserId, Username, currentAssignId, ObjectType)
                    Else
                        contentUrl = String.Format("{0}?objid={1}&userid={2}&username={3}&currentAssignId={4}&objType={5}", "/Pages/CompleteMoveNext.aspx", ObjId, UserId, Username, currentAssignId, ObjectType)
                    End If
                    link.ImageUrl = "/images/admin/next.png"
                    link.NavigateUrl = "javascript:void(0);"
                    link.Text = String.Format("Bước")
                    link.ToolTip = "Chuyển tiếp"
                    link.ClientSideEvents.Click = String.Format("function(s, e) {{ ShowInfo('{0}'); }}", contentUrl)
                End If
            Catch
            End Try

        End Sub
        Protected Sub hyperHistoryLink_Init(ByVal sender As Object, ByVal e As EventArgs)
            Try
                Dim link As ASPxHyperLink = CType(sender, ASPxHyperLink)
                Dim templateContainer As GridViewDataItemTemplateContainer = CType(link.NamingContainer, GridViewDataItemTemplateContainer)
                Dim rowVisibleIndex As Integer = templateContainer.VisibleIndex
                Dim currentAssignId As String = templateContainer.Grid.GetRowValues(rowVisibleIndex, "ID").ToString()
                Dim ActionTypeId As String = templateContainer.Grid.GetRowValues(rowVisibleIndex, "ActionTypeId").ToString()
                Dim ObjId As String = templateContainer.Grid.GetRowValues(rowVisibleIndex, "ObjectID").ToString()
                Dim ObjectType As String = templateContainer.Grid.GetRowValues(rowVisibleIndex, "ObjectType").ToString()

                Dim contentUrl As String = String.Format("{0}?objid={1}&userid={2}&username={3}&currentAssignId={4}&objType={5}", "/Pages/History.aspx", ObjId, UserId, Username, currentAssignId, ObjectType)
                link.ImageUrl = "/images/admin/history.png"
                link.NavigateUrl = "javascript:void(0);"
                link.Text = String.Format("Lịch sử")
                link.ToolTip = "Lịch sử phê duyệt"
                popupHistory.Maximized = True
                link.ClientSideEvents.Click = String.Format("function(s, e) {{ ShowHistoryInfo('{0}'); }}", contentUrl)
            Catch
            End Try
        End Sub

        Protected Sub hyperRejectLink_Init(ByVal sender As Object, ByVal e As EventArgs)
            Try
                Dim link As ASPxHyperLink = CType(sender, ASPxHyperLink)
                Dim templateContainer As GridViewDataItemTemplateContainer = CType(link.NamingContainer, GridViewDataItemTemplateContainer)
                Dim rowVisibleIndex As Integer = templateContainer.VisibleIndex
                Dim currentAssignId As String = templateContainer.Grid.GetRowValues(rowVisibleIndex, "ID").ToString()
                Dim ActionTypeId As String = templateContainer.Grid.GetRowValues(rowVisibleIndex, "ActionTypeId").ToString()
                Dim ObjId As String = templateContainer.Grid.GetRowValues(rowVisibleIndex, "ObjectID").ToString()
                Dim ObjectType As String = templateContainer.Grid.GetRowValues(rowVisibleIndex, "ObjectType").ToString()
                Dim CurrentWorkflowStepId As String = templateContainer.Grid.GetRowValues(rowVisibleIndex, "CurrentWorkflowStepId").ToString()

                If ActionTypeId = "1" Then
                    Dim objStep As New WFWorkflowStepInfo
                    objStep = New WFWorkflowStepController().GetById(CurrentWorkflowStepId)
                    If (objStep IsNot Nothing) Then
                        If (Not objStep.IsFirst) Then
                            Dim contentUrl As String = String.Format("{0}?objid={1}&userid={2}&username={3}&currentAssignId={4}&objType={5}", "/Pages/Reject.aspx", ObjId, UserId, Username, currentAssignId, ObjectType)
                            link.ImageUrl = "/images/admin/reject.png"
                            link.NavigateUrl = "javascript:void(0);"
                            link.Text = String.Format("Bước")
                            link.ToolTip = "Hủy xem xét"
                            link.ClientSideEvents.Click = String.Format("function(s, e) {{ ShowInfo('{0}'); }}", contentUrl)
                        End If
                    End If

                End If
            Catch
            End Try
        End Sub
        Protected Sub hyperReAssignLink_Init(ByVal sender As Object, ByVal e As EventArgs)
            Try
                Dim link As ASPxHyperLink = CType(sender, ASPxHyperLink)
                Dim templateContainer As GridViewDataItemTemplateContainer = CType(link.NamingContainer, GridViewDataItemTemplateContainer)
                Dim rowVisibleIndex As Integer = templateContainer.VisibleIndex
                Dim currentAssignId As String = templateContainer.Grid.GetRowValues(rowVisibleIndex, "ID").ToString()
                Dim ActionTypeId As String = templateContainer.Grid.GetRowValues(rowVisibleIndex, "ActionTypeId").ToString()
                Dim ObjId As String = templateContainer.Grid.GetRowValues(rowVisibleIndex, "ObjectID").ToString()
                Dim ObjectType As String = templateContainer.Grid.GetRowValues(rowVisibleIndex, "ObjectType").ToString()
                If ActionTypeId = "2" Then
                    Dim contentUrl As String = String.Format("{0}?objid={1}&userid={2}&username={3}&currentAssignId={4}&objType={5}", "/Pages/RessignWorkingPIC.aspx", ObjId, UserId, Username, currentAssignId, ObjectType)
                    link.ImageUrl = "/images/admin/assign.png"
                    link.NavigateUrl = "javascript:void(0);"
                    link.Text = String.Format("Bước")
                    link.ToolTip = "Chuyển việc cho người khác"
                    link.ClientSideEvents.Click = String.Format("function(s, e) {{ ShowInfo('{0}'); }}", contentUrl)
                End If
            Catch
            End Try
        End Sub
        Protected Sub grid_CustomCallback(sender As Object, e As ASPxGridViewCustomCallbackEventArgs)
            TryCast(sender, ASPxGridView).DataBind()
        End Sub
        Protected Sub grid_RowUpdated(sender As Object, e As ASPxDataUpdatedEventArgs)

        End Sub

        Protected Sub Page_Load(sender As Object, e As EventArgs) Handles Me.Load
            Try
                SQLDataSource.SelectParameters("userid").DefaultValue = UserId
                grid.Settings.VerticalScrollableHeight = hdHeight.Value

            Catch ex As Exception

            End Try


        End Sub

        Protected Sub hyperDetailLink_Init(ByVal sender As Object, ByVal e As EventArgs)
            Try
                Dim link As ASPxHyperLink = CType(sender, ASPxHyperLink)
                Dim templateContainer As GridViewDataItemTemplateContainer = CType(link.NamingContainer, GridViewDataItemTemplateContainer)
                Dim rowVisibleIndex As Integer = templateContainer.VisibleIndex
                Dim currentAssignId As String = templateContainer.Grid.GetRowValues(rowVisibleIndex, "ID").ToString()
                Dim ActionTypeId As String = templateContainer.Grid.GetRowValues(rowVisibleIndex, "ActionTypeId").ToString()
                Dim ObjId As String = templateContainer.Grid.GetRowValues(rowVisibleIndex, "ObjectID").ToString()
                Dim ObjectType As String = templateContainer.Grid.GetRowValues(rowVisibleIndex, "ObjectType").ToString()
                Dim ObjectTitle As String = templateContainer.Grid.GetRowValues(rowVisibleIndex, "ObjectTitle").ToString()
                Dim contentUrl As String = ""
                Select Case ObjectType
                    Case "SILTL"
                        Dim obj As New BSILTLInfo
                        obj = New BSILTLController().GetByTK(New Guid(ObjId))
                        If obj IsNot Nothing Then
                            If obj.TKTYPE = "D" Then
                                contentUrl = "Pages/VCB/DEPOSIT.aspx?objId=" & ObjId & "&TabId=372&CIF=" & obj.CFNO
                            Else
                                If obj.TKTYPE = "T" Then
                                    contentUrl = "Pages/VCB/SAVING.aspx?objId=" & ObjId & "&TabId=373&CIF=" & obj.CFNO
                                Else
                                    contentUrl = "Pages/VCB/LOAN.aspx?objId=" & ObjId & "&TabId=312&CIF=" & obj.CFNO
                                End If
                            End If
                        End If
                    Case "TRANSC"
                        Dim obj As New BSILSVTRANSCInfo
                        obj = New BSILSVTRANSCController().GetById(New Guid(ObjId))
                        If obj IsNot Nothing Then
                            If obj.TYPE = 1 Then ' nạp tiền
                                Select Case obj.ACC_TYPE
                                    Case "D"
                                        contentUrl = "Pages/VCB/TRANSC_D.aspx?objId=" & ObjId & "&AT=D" & "&TabId=320"
                                    Case "L"
                                        contentUrl = "Pages/VCB/TRANSC_L.aspx?objId=" & ObjId & "&AT=L" & "&TabId=320"
                                    Case "T"
                                        contentUrl = "Pages/VCB/TRANSC_T.aspx?objId=" & ObjId & "&AT=T" & "&TabId=320"
                                End Select
                            Else
                                Select Case obj.ACC_TYPE
                                    Case "D"
                                        contentUrl = "Pages/VCB/TRANSC_WD_D.aspx?objId=" & ObjId & "&AT=D" & "&TabId=321"
                                    Case "L"
                                        contentUrl = "Pages/VCB/TRANSC_WD_L.aspx?objId=" & ObjId & "&AT=L" & "&TabId=321"
                                    Case "T"
                                        contentUrl = "Pages/VCB/TRANSC_WD_T.aspx?objId=" & ObjId & "&AT=T" & "&TabId=321"
                                End Select
                            End If
                        End If
                    Case "TRANSCTRF"
                        contentUrl = "Pages/VCB/TRANSC_TF.aspx?objId=" & ObjId & "&TabId=322"
                    Case "ARREAR"
                        contentUrl = "Pages/VCB/SIL_ARREAR.aspx?objId=" & ObjId & "&TabId=356"
                    Case "CHEQUEISSUE"
                        contentUrl = "Pages/VCB/SIL_CHEQUE_ISSUE.aspx?objId=" & ObjId & "&TabId=324"
                    Case "CHEQUELOCK"
                        contentUrl = "Pages/VCB/SIL_Cheque_Lock.aspx?objId=" & ObjId & "&TabId=327"
                    Case "CHEQUETRANFER"
                        contentUrl = "Pages/VCB/SIL_CHEQUE_TRANFER.aspx?objId=" & ObjId & "&TabId=326"
                    Case "CHEQUETRANS"
                        contentUrl = "Pages/VCB/SIL_CHEQUE_TRANS.aspx?objId=" & ObjId & "&TabId=325"
                    Case "CTACC"
                        contentUrl = "Pages/VCB/SIL_CT_ACC.aspx?objId=" & ObjId & "&TabId=333"
                    Case "CTCASH"
                        contentUrl = "Pages/VCB/SIL_CT_CASH.aspx?objId=" & ObjId & "&TabId=329"
                    Case "CTPCA"
                        contentUrl = "Pages/VCB/SIL_CT_PCA.aspx?objId=" & ObjId & "&TabId=332"
                    Case "CTWD"
                        contentUrl = "Pages/VCB/SIL_CT_WD.aspx?objId=" & ObjId & "&TabId=331"
                    Case "FEEACC"
                        contentUrl = "Pages/VCB/SIL_FEE_ACC.aspx?objId=" & ObjId & "&TabId=342"
                    Case "FEECASH"
                        contentUrl = "Pages/VCB/SIL_FEE_CASH.aspx?objId=" & ObjId & "&TabId=343"
                    Case "PAYWU"
                        contentUrl = "Pages/VCB/SIL_PAY_WU.aspx?objId=" & ObjId & "&TabId=363"
                    Case "PERIODIC"
                        contentUrl = "Pages/VCB/SIL_PREODIC.aspx?objId=" & ObjId & "&TabId=357"
                    Case "TRANFERCURR"
                        contentUrl = "Pages/VCB/SIL_TRANFER_CURR.aspx?objId=" & ObjId & "&TabId=364"
                    Case "TRANFERMULTICURR"
                        contentUrl = "Pages/VCB/SIL_TRANFER_MULTI_CURR.aspx?objId=" & ObjId & "&TabId=365"
                    Case "TRANSCCREDIT"
                        contentUrl = "Pages/VCB/SIL_TRANSC_CREDIT.aspx?objId=" & ObjId & "&TabId=339"
                    Case "TRANSCCREDITTF"
                        contentUrl = "Pages/VCB/SIL_TRANSC_CREDIT_TF.aspx?objId=" & ObjId & "&TabId=339"
                    Case "SIGNATURE"
                        contentUrl = "Pages/VCB/SIL_CF_SIGN.aspx?objId=" & ObjId & "&TabId=316"
                    Case "CONTRACT"
                        contentUrl = "Pages/VCB/LOAN_CONTRACT.aspx?objId=" & ObjId & "&TabId=369"
                    Case Else
                        contentUrl = EditURL(20)
                End Select
                link.Text = IIf(ObjectTitle.Trim() = "", ObjectType, ObjectTitle)
                link.ToolTip = ObjectTitle
                popupDetail.Maximized = True
                link.ClientSideEvents.Click = String.Format("function(s, e) {{ ShowHistoryInfo('{0}'); }}", contentUrl)
            Catch ex As Exception

            End Try
        End Sub
        'Protected Function GetUrl(objId As Object, objType As Object) As String
        '    Dim result As String = ""
        '    Select Case objType
        '        Case "ARREAR"
        '            result = EditURL(356, "objId=" & objId.ToString())
        '        Case "CHEQUEISSUE"
        '            result = EditURL(324, "objId=" & objId.ToString())
        '        Case "CHEQUELOCK"
        '            result = EditURL(327, "objId=" & objId.ToString())
        '        Case "CHEQUETRANFER"
        '            result = EditURL(326, "objId=" & objId.ToString())
        '        Case "CHEQUETRANS"
        '            result = EditURL(325, "objId=" & objId.ToString())
        '        Case "CTACC"
        '            result = EditURL(333, "objId=" & objId.ToString())
        '        Case "CTCASH"
        '            result = EditURL(329, "objId=" & objId.ToString())
        '        Case "CTPCA"
        '            result = EditURL(332, "objId=" & objId.ToString())
        '        Case "CTWD"
        '            result = EditURL(331, "objId=" & objId.ToString())
        '        Case "FEEACC"
        '            result = EditURL(342, "objId=" & objId.ToString())
        '        Case "FEECASH"
        '            result = EditURL(343, "objId=" & objId.ToString())
        '        Case "PAYWU"
        '            result = EditURL(363, "objId=" & objId.ToString())
        '        Case "PERIODIC"
        '            result = EditURL(357, "objId=" & objId.ToString())
        '        Case "TRANFERCURR"
        '            result = EditURL(364, "objId=" & objId.ToString())
        '        Case "TRANFERMULTICURR"
        '            result = EditURL(365, "objId=" & objId.ToString())
        '        Case "TRANSC"
        '            Dim objTrans As New BSILSVTRANSCInfo
        '            objTrans = New BSILSVTRANSCController().GetById(New Guid(objId.ToString()))
        '            If objTrans.TYPE = 1 Then
        '                result = EditURL(320, "objId=" & objId.ToString())
        '            Else
        '                result = EditURL(321, "objId=" & objId.ToString())
        '            End If
        '        Case "TRANSCCREDIT"
        '            result = EditURL(339, "objId=" & objId.ToString())
        '        Case "TRANSCTRF"
        '            result = EditURL(322, "objId=" & objId.ToString())
        '        Case "TRANSCCREDITTF"
        '            result = EditURL(340, "objId=" & objId.ToString())
        '        Case "SIGNATURE"
        '            result = EditURL(316, "objId=" & objId.ToString())
        '        Case Else
        '            result = EditURL(20)
        '    End Select
        '    Return result
        'End Function
    End Class
End Namespace

