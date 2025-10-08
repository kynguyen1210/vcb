Imports SV.Portal.Library
Partial Class print
    Inherits System.Web.UI.Page

    Protected Sub Page_Load(sender As Object, e As EventArgs) Handles Me.Load
        Try
            Dim act As String
            act = Request.Item("act")
            Dim type As String = Request.Item("Type")
            Select Case act
                Case "SILCF"
                    ASPxDocumentViewer1.ReportTypeName = "rptSILCF"
                Case "CLOSEACC"
                    ASPxDocumentViewer1.ReportTypeName = "rptCloseAcc"
                Case "SILTL"
                    ASPxDocumentViewer1.ReportTypeName = "rptSILTL"
                Case "TRANSC"
                    If (type = "0") Then
                        ASPxDocumentViewer1.ReportTypeName = "rptWithdraw"
                    Else
                        ASPxDocumentViewer1.ReportTypeName = "rptTRANSC2"
                    End If
                Case "SAVING_ACC"
                    ASPxDocumentViewer1.ReportTypeName = "rptOpenAccount"
                Case "TRANSCTF"
                    ASPxDocumentViewer1.ReportTypeName = "rptTRANSCTF"
                Case "EXCHANGE1"
                    ASPxDocumentViewer1.ReportTypeName = "rptExchange"
                Case "EXCHANGEN"
                    ASPxDocumentViewer1.ReportTypeName = "rptExchange"
                Case "FEE_ACC"
                    ASPxDocumentViewer1.ReportTypeName = "rptDepositSlip"
                Case "FEE_CASH"
                    ASPxDocumentViewer1.ReportTypeName = "rptDepositSlip"
                Case Else
                    ASPxDocumentViewer1.ReportTypeName = "rptSILCF"
            End Select
        Catch ex As Exception
        End Try
    End Sub
End Class
