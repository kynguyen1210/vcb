<%@ WebHandler Language="VB" Class="GetExchange" %>
Imports System.Globalization
Imports System
Imports System.Web
Imports SV.Portal.BANKING
Public Class GetExchange : Implements IHttpHandler
    Private CURR, CURR0, code, FeeCode As String
    Private amount As Decimal
    Public Sub ProcessRequest(ByVal context As HttpContext) Implements IHttpHandler.ProcessRequest

        context.Response.ContentType = "text/html"
        If context.Request.Item("CURR") IsNot Nothing Then
            CURR = context.Request.Item("CURR")
        Else
            CURR = ""
        End If
        If context.Request.Item("code") IsNot Nothing Then
            code = context.Request.Item("code")
        Else
            code = ""
        End If
        If context.Request.Item("CURR0") IsNot Nothing Then
            CURR0 = context.Request.Item("CURR0")
        Else
            CURR0 = ""
        End If
        If context.Request.Item("FeeCode") IsNot Nothing Then
            FeeCode = context.Request.Item("FeeCode")
        Else
            FeeCode = ""
        End If
        If context.Request.Item("Amount") IsNot Nothing Then
            amount = context.Request.Item("Amount")
        Else
            amount = 0
        End If
        Dim html = Math.Round(GetExchange(CURR, CURR0), 6).ToString() & "|" & Math.Round(GetFee(code, CURR, FeeCode, amount), 5).ToString()
        context.Response.Write(html)
    End Sub
    Private Function GetExchange(CURR As String, CURR_From As String) As Decimal
        Dim _html = ""
        Dim ctl As New BSILSVCUREXCHController()
        Dim obj As New BSILSVCUREXCHInfo
        obj = ctl.GetAll(CURR, CURR0)
        If obj IsNot Nothing Then
            _html = obj.VALUE
        End If
        Return _html
    End Function
    Private Function GetFee(code As String, curr0 As String, feeCode As String, amount As Decimal) As Decimal
        Dim vl As Decimal = 0
        If feeCode = "" Then
            vl = New BLIBCODEController().GetTransactionFee(code)
            Dim objEXCH As BSILSVCUREXCHInfo
            objEXCH = New BSILSVCUREXCHController().GetAll(curr0, "VND")
            If objEXCH IsNot Nothing Then
                Dim nRate As Decimal = objEXCH.VALUE
                Return CDec(vl) / nRate
            Else
                Return CDec(vl)
            End If
        Else
            Dim objFeeCode = New BSILFEEController().GetByCode(feeCode)
            If objFeeCode IsNot Nothing Then
                Dim percent As Decimal = objFeeCode.PercentValue
                Dim MinValue As Decimal = objFeeCode.MinValue
                Dim MaxValue As Decimal = objFeeCode.MaxValue
                Dim CurrentValue = amount * percent / 100
                If CurrentValue < MinValue Then
                    CurrentValue = MinValue
                End If
                If CurrentValue > MaxValue Then
                    CurrentValue = MaxValue
                End If
                vl = CurrentValue * 1.1
            End If
            Return vl
        End If
    End Function
    Public ReadOnly Property IsReusable() As Boolean Implements IHttpHandler.IsReusable
        Get
            Return False
        End Get
    End Property

End Class