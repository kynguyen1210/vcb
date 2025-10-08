Public Class rptDepositSlip
    Inherits DevExpress.XtraReports.UI.XtraReport

#Region " Designer generated code "

    Public Sub New()
        MyBase.New()

        'This call is required by the Designer.
        InitializeComponent()

        'Add any initialization after the InitializeComponent() call

    End Sub

    'XtraReport overrides dispose to clean up the component list.
    <System.Diagnostics.DebuggerNonUserCode()>
    Protected Overrides Sub Dispose(ByVal disposing As Boolean)
        If disposing AndAlso components IsNot Nothing Then
            components.Dispose()
        End If
        MyBase.Dispose(disposing)
    End Sub
    Private WithEvents xrTable1 As DevExpress.XtraReports.UI.XRTable
    Private WithEvents xrTableRow1 As DevExpress.XtraReports.UI.XRTableRow
    Private WithEvents xrTableCell1 As DevExpress.XtraReports.UI.XRTableCell
    Private WithEvents xrTableRow3 As DevExpress.XtraReports.UI.XRTableRow
    Private WithEvents xrTableCell3 As DevExpress.XtraReports.UI.XRTableCell
    Private WithEvents xrTableRow2 As DevExpress.XtraReports.UI.XRTableRow
    Private WithEvents xrTableCell2 As DevExpress.XtraReports.UI.XRTableCell
    Private WithEvents xrTableRow4 As DevExpress.XtraReports.UI.XRTableRow
    Private WithEvents xrTableCell4 As DevExpress.XtraReports.UI.XRTableCell
    Private WithEvents xrLabel4 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLine1 As DevExpress.XtraReports.UI.XRLine
    Private WithEvents xrLabel3 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel2 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel1 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrPictureBox1 As DevExpress.XtraReports.UI.XRPictureBox
    Private WithEvents xrLabel26 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel25 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel24 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel22 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents PageFooter As DevExpress.XtraReports.UI.PageFooterBand
    Private WithEvents ID As DevExpress.XtraReports.Parameters.Parameter
    Private WithEvents sqlDataSource1 As DevExpress.DataAccess.Sql.SqlDataSource
    Private WithEvents xrLabel30 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel29 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel32 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel31 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel37 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel55 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel56 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel50 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel7 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrTableCell5 As DevExpress.XtraReports.UI.XRTableCell
    Private WithEvents xrTableCell6 As DevExpress.XtraReports.UI.XRTableCell
    Private WithEvents xrTableCell7 As DevExpress.XtraReports.UI.XRTableCell
    Private WithEvents xrLabel5 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel6 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrTableCell8 As DevExpress.XtraReports.UI.XRTableCell
    Private WithEvents sqlDataSource2 As DevExpress.DataAccess.Sql.SqlDataSource
    Private WithEvents xrLabel8 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel9 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel10 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrTableRow5 As DevExpress.XtraReports.UI.XRTableRow
    Private WithEvents xrTableCell9 As DevExpress.XtraReports.UI.XRTableCell
    Private WithEvents xrLabel12 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel11 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrTableCell10 As DevExpress.XtraReports.UI.XRTableCell
    Private WithEvents xrLabel16 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel15 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel14 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel13 As DevExpress.XtraReports.UI.XRLabel

    'Required by the Designer
    Private components As System.ComponentModel.IContainer

    'NOTE: The following procedure is required by the Designer
    'It can be modified using the Designer.  
    'Do not modify it using the code editor.
    <System.Diagnostics.DebuggerStepThrough()>
    Private Sub InitializeComponent()
        Dim resourceFileName As String = "rptDepositSlip.resx"
        Dim resources As System.Resources.ResourceManager = Global.Resources.rptDepositSlip.ResourceManager
        Me.components = New System.ComponentModel.Container()
        Dim storedProcQuery1 As DevExpress.DataAccess.Sql.StoredProcQuery = New DevExpress.DataAccess.Sql.StoredProcQuery()
        Dim queryParameter1 As DevExpress.DataAccess.Sql.QueryParameter = New DevExpress.DataAccess.Sql.QueryParameter()
        Dim storedProcQuery2 As DevExpress.DataAccess.Sql.StoredProcQuery = New DevExpress.DataAccess.Sql.StoredProcQuery()
        Dim queryParameter2 As DevExpress.DataAccess.Sql.QueryParameter = New DevExpress.DataAccess.Sql.QueryParameter()
        Me.Detail = New DevExpress.XtraReports.UI.DetailBand()
        Me.xrLabel7 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel55 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel56 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel50 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel37 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel26 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel25 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel24 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel22 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrTable1 = New DevExpress.XtraReports.UI.XRTable()
        Me.xrTableRow1 = New DevExpress.XtraReports.UI.XRTableRow()
        Me.xrTableCell1 = New DevExpress.XtraReports.UI.XRTableCell()
        Me.xrTableCell5 = New DevExpress.XtraReports.UI.XRTableCell()
        Me.xrTableRow5 = New DevExpress.XtraReports.UI.XRTableRow()
        Me.xrTableCell9 = New DevExpress.XtraReports.UI.XRTableCell()
        Me.xrLabel12 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel11 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrTableCell10 = New DevExpress.XtraReports.UI.XRTableCell()
        Me.xrTableRow3 = New DevExpress.XtraReports.UI.XRTableRow()
        Me.xrTableCell3 = New DevExpress.XtraReports.UI.XRTableCell()
        Me.xrLabel30 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel29 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrTableCell6 = New DevExpress.XtraReports.UI.XRTableCell()
        Me.xrLabel8 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrTableRow2 = New DevExpress.XtraReports.UI.XRTableRow()
        Me.xrTableCell2 = New DevExpress.XtraReports.UI.XRTableCell()
        Me.xrLabel32 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel31 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrTableCell7 = New DevExpress.XtraReports.UI.XRTableCell()
        Me.xrLabel9 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrTableRow4 = New DevExpress.XtraReports.UI.XRTableRow()
        Me.xrTableCell4 = New DevExpress.XtraReports.UI.XRTableCell()
        Me.xrLabel5 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel6 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrTableCell8 = New DevExpress.XtraReports.UI.XRTableCell()
        Me.xrLabel10 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel4 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrPictureBox1 = New DevExpress.XtraReports.UI.XRPictureBox()
        Me.xrLabel1 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel2 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel3 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLine1 = New DevExpress.XtraReports.UI.XRLine()
        Me.TopMargin = New DevExpress.XtraReports.UI.TopMarginBand()
        Me.BottomMargin = New DevExpress.XtraReports.UI.BottomMarginBand()
        Me.PageFooter = New DevExpress.XtraReports.UI.PageFooterBand()
        Me.ID = New DevExpress.XtraReports.Parameters.Parameter()
        Me.sqlDataSource1 = New DevExpress.DataAccess.Sql.SqlDataSource(Me.components)
        Me.sqlDataSource2 = New DevExpress.DataAccess.Sql.SqlDataSource(Me.components)
        Me.xrLabel13 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel14 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel15 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel16 = New DevExpress.XtraReports.UI.XRLabel()
        CType(Me.xrTable1, System.ComponentModel.ISupportInitialize).BeginInit()
        CType(Me, System.ComponentModel.ISupportInitialize).BeginInit()
        '
        'Detail
        '
        Me.Detail.Controls.AddRange(New DevExpress.XtraReports.UI.XRControl() {Me.xrLabel16, Me.xrLabel15, Me.xrLabel14, Me.xrLabel13, Me.xrLabel7, Me.xrLabel55, Me.xrLabel56, Me.xrLabel50, Me.xrLabel37, Me.xrLabel26, Me.xrLabel25, Me.xrLabel24, Me.xrLabel22, Me.xrTable1, Me.xrLabel4, Me.xrPictureBox1, Me.xrLabel1, Me.xrLabel2, Me.xrLabel3, Me.xrLine1})
        Me.Detail.Dpi = 100.0!
        Me.Detail.HeightF = 1170.125!
        Me.Detail.Name = "Detail"
        Me.Detail.Padding = New DevExpress.XtraPrinting.PaddingInfo(0, 0, 0, 0, 100.0!)
        Me.Detail.TextAlignment = DevExpress.XtraPrinting.TextAlignment.TopLeft
        '
        'xrLabel7
        '
        Me.xrLabel7.Dpi = 100.0!
        Me.xrLabel7.LocationFloat = New DevExpress.Utils.PointFloat(652.1249!, 379.2915!)
        Me.xrLabel7.Multiline = True
        Me.xrLabel7.Name = "xrLabel7"
        Me.xrLabel7.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel7.SizeF = New System.Drawing.SizeF(133.0001!, 20.91669!)
        Me.xrLabel7.StylePriority.UseTextAlignment = False
        Me.xrLabel7.Text = "Thủ quỹ"
        Me.xrLabel7.TextAlignment = DevExpress.XtraPrinting.TextAlignment.TopCenter
        '
        'xrLabel55
        '
        Me.xrLabel55.Dpi = 100.0!
        Me.xrLabel55.LocationFloat = New DevExpress.Utils.PointFloat(7.166672!, 296.7083!)
        Me.xrLabel55.Name = "xrLabel55"
        Me.xrLabel55.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel55.SizeF = New System.Drawing.SizeF(105.875!, 23.0!)
        Me.xrLabel55.StylePriority.UseTextAlignment = False
        Me.xrLabel55.Text = "Số tiền bằng chữ"
        Me.xrLabel55.TextAlignment = DevExpress.XtraPrinting.TextAlignment.TopLeft
        '
        'xrLabel56
        '
        Me.xrLabel56.Dpi = 100.0!
        Me.xrLabel56.LocationFloat = New DevExpress.Utils.PointFloat(6.875006!, 319.7083!)
        Me.xrLabel56.Multiline = True
        Me.xrLabel56.Name = "xrLabel56"
        Me.xrLabel56.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel56.SizeF = New System.Drawing.SizeF(62.41677!, 21.95831!)
        Me.xrLabel56.StylePriority.UseTextAlignment = False
        Me.xrLabel56.Text = "Nội dung"
        Me.xrLabel56.TextAlignment = DevExpress.XtraPrinting.TextAlignment.TopLeft
        '
        'xrLabel50
        '
        Me.xrLabel50.DataBindings.AddRange(New DevExpress.XtraReports.UI.XRBinding() {New DevExpress.XtraReports.UI.XRBinding("Text", Nothing, "rpt_B_SIL_TL_DEP.Description")})
        Me.xrLabel50.Dpi = 100.0!
        Me.xrLabel50.LocationFloat = New DevExpress.Utils.PointFloat(69.29178!, 319.7083!)
        Me.xrLabel50.Name = "xrLabel50"
        Me.xrLabel50.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel50.SizeF = New System.Drawing.SizeF(716.1249!, 23.0!)
        Me.xrLabel50.StylePriority.UseTextAlignment = False
        Me.xrLabel50.TextAlignment = DevExpress.XtraPrinting.TextAlignment.TopLeft
        '
        'xrLabel37
        '
        Me.xrLabel37.DataBindings.AddRange(New DevExpress.XtraReports.UI.XRBinding() {New DevExpress.XtraReports.UI.XRBinding("Text", Nothing, "rpt_B_SIL_TL_DEP.Value_Char")})
        Me.xrLabel37.Dpi = 100.0!
        Me.xrLabel37.LocationFloat = New DevExpress.Utils.PointFloat(113.0417!, 296.7083!)
        Me.xrLabel37.Name = "xrLabel37"
        Me.xrLabel37.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel37.SizeF = New System.Drawing.SizeF(346.8753!, 23.0!)
        Me.xrLabel37.StylePriority.UseTextAlignment = False
        Me.xrLabel37.TextAlignment = DevExpress.XtraPrinting.TextAlignment.TopLeft
        '
        'xrLabel26
        '
        Me.xrLabel26.Dpi = 100.0!
        Me.xrLabel26.LocationFloat = New DevExpress.Utils.PointFloat(331.7083!, 379.2915!)
        Me.xrLabel26.Name = "xrLabel26"
        Me.xrLabel26.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel26.SizeF = New System.Drawing.SizeF(100.0!, 23.0!)
        Me.xrLabel26.StylePriority.UseTextAlignment = False
        Me.xrLabel26.Text = "Giám đốc"
        Me.xrLabel26.TextAlignment = DevExpress.XtraPrinting.TextAlignment.TopCenter
        '
        'xrLabel25
        '
        Me.xrLabel25.Dpi = 100.0!
        Me.xrLabel25.LocationFloat = New DevExpress.Utils.PointFloat(169.6668!, 379.2915!)
        Me.xrLabel25.Name = "xrLabel25"
        Me.xrLabel25.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel25.SizeF = New System.Drawing.SizeF(118.7499!, 23.0!)
        Me.xrLabel25.StylePriority.UseTextAlignment = False
        Me.xrLabel25.Text = "Kiểm soát"
        Me.xrLabel25.TextAlignment = DevExpress.XtraPrinting.TextAlignment.TopCenter
        '
        'xrLabel24
        '
        Me.xrLabel24.Dpi = 100.0!
        Me.xrLabel24.LocationFloat = New DevExpress.Utils.PointFloat(0.4583359!, 379.2915!)
        Me.xrLabel24.Name = "xrLabel24"
        Me.xrLabel24.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel24.SizeF = New System.Drawing.SizeF(115.9167!, 23.0!)
        Me.xrLabel24.StylePriority.UseTextAlignment = False
        Me.xrLabel24.Text = "Thanh toán viên"
        Me.xrLabel24.TextAlignment = DevExpress.XtraPrinting.TextAlignment.TopCenter
        '
        'xrLabel22
        '
        Me.xrLabel22.Dpi = 100.0!
        Me.xrLabel22.LocationFloat = New DevExpress.Utils.PointFloat(469.7495!, 379.2915!)
        Me.xrLabel22.Multiline = True
        Me.xrLabel22.Name = "xrLabel22"
        Me.xrLabel22.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel22.SizeF = New System.Drawing.SizeF(133.0001!, 20.91669!)
        Me.xrLabel22.StylePriority.UseTextAlignment = False
        Me.xrLabel22.Text = "Người nạp"
        Me.xrLabel22.TextAlignment = DevExpress.XtraPrinting.TextAlignment.TopCenter
        '
        'xrTable1
        '
        Me.xrTable1.Borders = CType((((DevExpress.XtraPrinting.BorderSide.Left Or DevExpress.XtraPrinting.BorderSide.Top) _
            Or DevExpress.XtraPrinting.BorderSide.Right) _
            Or DevExpress.XtraPrinting.BorderSide.Bottom), DevExpress.XtraPrinting.BorderSide)
        Me.xrTable1.Dpi = 100.0!
        Me.xrTable1.LocationFloat = New DevExpress.Utils.PointFloat(5.83334!, 133.5833!)
        Me.xrTable1.Name = "xrTable1"
        Me.xrTable1.Padding = New DevExpress.XtraPrinting.PaddingInfo(3, 0, 0, 0, 100.0!)
        Me.xrTable1.Rows.AddRange(New DevExpress.XtraReports.UI.XRTableRow() {Me.xrTableRow1, Me.xrTableRow5, Me.xrTableRow3, Me.xrTableRow2, Me.xrTableRow4})
        Me.xrTable1.SizeF = New System.Drawing.SizeF(779.2917!, 146.9791!)
        Me.xrTable1.StylePriority.UseBorders = False
        Me.xrTable1.StylePriority.UsePadding = False
        Me.xrTable1.StylePriority.UseTextAlignment = False
        Me.xrTable1.TextAlignment = DevExpress.XtraPrinting.TextAlignment.MiddleLeft
        '
        'xrTableRow1
        '
        Me.xrTableRow1.Cells.AddRange(New DevExpress.XtraReports.UI.XRTableCell() {Me.xrTableCell1, Me.xrTableCell5})
        Me.xrTableRow1.Dpi = 100.0!
        Me.xrTableRow1.Name = "xrTableRow1"
        Me.xrTableRow1.Weight = 1.0R
        '
        'xrTableCell1
        '
        Me.xrTableCell1.Dpi = 100.0!
        Me.xrTableCell1.Name = "xrTableCell1"
        Me.xrTableCell1.StylePriority.UseTextAlignment = False
        Me.xrTableCell1.Text = "TÀI KHOẢN (ACCOUNT)"
        Me.xrTableCell1.TextAlignment = DevExpress.XtraPrinting.TextAlignment.MiddleCenter
        Me.xrTableCell1.Weight = 1.0R
        '
        'xrTableCell5
        '
        Me.xrTableCell5.Dpi = 100.0!
        Me.xrTableCell5.Name = "xrTableCell5"
        Me.xrTableCell5.StylePriority.UseTextAlignment = False
        Me.xrTableCell5.Text = "SỐ TIỀN (AMOUNT)"
        Me.xrTableCell5.TextAlignment = DevExpress.XtraPrinting.TextAlignment.MiddleCenter
        Me.xrTableCell5.Weight = 1.0R
        '
        'xrTableRow5
        '
        Me.xrTableRow5.Cells.AddRange(New DevExpress.XtraReports.UI.XRTableCell() {Me.xrTableCell9, Me.xrTableCell10})
        Me.xrTableRow5.Dpi = 100.0!
        Me.xrTableRow5.Name = "xrTableRow5"
        Me.xrTableRow5.Weight = 1.0R
        '
        'xrTableCell9
        '
        Me.xrTableCell9.Controls.AddRange(New DevExpress.XtraReports.UI.XRControl() {Me.xrLabel12, Me.xrLabel11})
        Me.xrTableCell9.Dpi = 100.0!
        Me.xrTableCell9.Name = "xrTableCell9"
        Me.xrTableCell9.Weight = 1.0R
        '
        'xrLabel12
        '
        Me.xrLabel12.Borders = DevExpress.XtraPrinting.BorderSide.None
        Me.xrLabel12.Dpi = 100.0!
        Me.xrLabel12.LocationFloat = New DevExpress.Utils.PointFloat(51.83342!, 0!)
        Me.xrLabel12.Name = "xrLabel12"
        Me.xrLabel12.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel12.SizeF = New System.Drawing.SizeF(275.3334!, 23.00002!)
        Me.xrLabel12.StylePriority.UseBorders = False
        Me.xrLabel12.Text = "GL TIỀN MĂT GDV"
        '
        'xrLabel11
        '
        Me.xrLabel11.Borders = DevExpress.XtraPrinting.BorderSide.None
        Me.xrLabel11.Dpi = 100.0!
        Me.xrLabel11.LocationFloat = New DevExpress.Utils.PointFloat(4.166659!, 0!)
        Me.xrLabel11.Name = "xrLabel11"
        Me.xrLabel11.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel11.SizeF = New System.Drawing.SizeF(47.3751!, 23.0!)
        Me.xrLabel11.StylePriority.UseBorders = False
        Me.xrLabel11.Text = "NỢ :"
        '
        'xrTableCell10
        '
        Me.xrTableCell10.Dpi = 100.0!
        Me.xrTableCell10.Name = "xrTableCell10"
        Me.xrTableCell10.Weight = 1.0R
        '
        'xrTableRow3
        '
        Me.xrTableRow3.Cells.AddRange(New DevExpress.XtraReports.UI.XRTableCell() {Me.xrTableCell3, Me.xrTableCell6})
        Me.xrTableRow3.Dpi = 100.0!
        Me.xrTableRow3.Name = "xrTableRow3"
        Me.xrTableRow3.Weight = 1.0R
        '
        'xrTableCell3
        '
        Me.xrTableCell3.Controls.AddRange(New DevExpress.XtraReports.UI.XRControl() {Me.xrLabel30, Me.xrLabel29})
        Me.xrTableCell3.Dpi = 100.0!
        Me.xrTableCell3.Name = "xrTableCell3"
        Me.xrTableCell3.Weight = 1.0R
        '
        'xrLabel30
        '
        Me.xrLabel30.Borders = DevExpress.XtraPrinting.BorderSide.None
        Me.xrLabel30.Dpi = 100.0!
        Me.xrLabel30.LocationFloat = New DevExpress.Utils.PointFloat(51.54176!, 2.000046!)
        Me.xrLabel30.Name = "xrLabel30"
        Me.xrLabel30.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 96.0!)
        Me.xrLabel30.SizeF = New System.Drawing.SizeF(287.2501!, 23.00002!)
        Me.xrLabel30.StylePriority.UseBorders = False
        Me.xrLabel30.Text = "GL THU PHÍ DV"
        '
        'xrLabel29
        '
        Me.xrLabel29.Borders = DevExpress.XtraPrinting.BorderSide.None
        Me.xrLabel29.Dpi = 100.0!
        Me.xrLabel29.LocationFloat = New DevExpress.Utils.PointFloat(1.041667!, 2.000046!)
        Me.xrLabel29.Name = "xrLabel29"
        Me.xrLabel29.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel29.SizeF = New System.Drawing.SizeF(50.20843!, 23.0!)
        Me.xrLabel29.StylePriority.UseBorders = False
        Me.xrLabel29.Text = "CÓ 1:"
        '
        'xrTableCell6
        '
        Me.xrTableCell6.Controls.AddRange(New DevExpress.XtraReports.UI.XRControl() {Me.xrLabel8})
        Me.xrTableCell6.Dpi = 100.0!
        Me.xrTableCell6.Name = "xrTableCell6"
        Me.xrTableCell6.Weight = 1.0R
        '
        'xrLabel8
        '
        Me.xrLabel8.Borders = DevExpress.XtraPrinting.BorderSide.None
        Me.xrLabel8.DataBindings.AddRange(New DevExpress.XtraReports.UI.XRBinding() {New DevExpress.XtraReports.UI.XRBinding("Text", Nothing, "rpt_B_SIL_TL_DEP.TK1_DEBIT", "{0:#,#}")})
        Me.xrLabel8.Dpi = 100.0!
        Me.xrLabel8.LocationFloat = New DevExpress.Utils.PointFloat(54.52082!, 0!)
        Me.xrLabel8.Name = "xrLabel8"
        Me.xrLabel8.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel8.SizeF = New System.Drawing.SizeF(275.3334!, 23.00002!)
        Me.xrLabel8.StylePriority.UseBorders = False
        '
        'xrTableRow2
        '
        Me.xrTableRow2.Cells.AddRange(New DevExpress.XtraReports.UI.XRTableCell() {Me.xrTableCell2, Me.xrTableCell7})
        Me.xrTableRow2.Dpi = 100.0!
        Me.xrTableRow2.Name = "xrTableRow2"
        Me.xrTableRow2.Weight = 1.0R
        '
        'xrTableCell2
        '
        Me.xrTableCell2.Controls.AddRange(New DevExpress.XtraReports.UI.XRControl() {Me.xrLabel32, Me.xrLabel31})
        Me.xrTableCell2.Dpi = 100.0!
        Me.xrTableCell2.Name = "xrTableCell2"
        Me.xrTableCell2.Weight = 1.0R
        '
        'xrLabel32
        '
        Me.xrLabel32.Borders = DevExpress.XtraPrinting.BorderSide.None
        Me.xrLabel32.DataBindings.AddRange(New DevExpress.XtraReports.UI.XRBinding() {New DevExpress.XtraReports.UI.XRBinding("Text", Nothing, "rpt_B_SIL_TL_DEP.TK2")})
        Me.xrLabel32.Dpi = 100.0!
        Me.xrLabel32.LocationFloat = New DevExpress.Utils.PointFloat(37.33323!, 1.999982!)
        Me.xrLabel32.Name = "xrLabel32"
        Me.xrLabel32.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 96.0!)
        Me.xrLabel32.SizeF = New System.Drawing.SizeF(275.0418!, 23.0!)
        Me.xrLabel32.StylePriority.UseBorders = False
        '
        'xrLabel31
        '
        Me.xrLabel31.Borders = DevExpress.XtraPrinting.BorderSide.None
        Me.xrLabel31.Dpi = 100.0!
        Me.xrLabel31.LocationFloat = New DevExpress.Utils.PointFloat(1.333332!, 1.999982!)
        Me.xrLabel31.Name = "xrLabel31"
        Me.xrLabel31.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel31.SizeF = New System.Drawing.SizeF(35.70823!, 23.0!)
        Me.xrLabel31.StylePriority.UseBorders = False
        Me.xrLabel31.Text = "CÓ 2"
        '
        'xrTableCell7
        '
        Me.xrTableCell7.Controls.AddRange(New DevExpress.XtraReports.UI.XRControl() {Me.xrLabel9})
        Me.xrTableCell7.Dpi = 100.0!
        Me.xrTableCell7.Name = "xrTableCell7"
        Me.xrTableCell7.Weight = 1.0R
        '
        'xrLabel9
        '
        Me.xrLabel9.Borders = DevExpress.XtraPrinting.BorderSide.None
        Me.xrLabel9.DataBindings.AddRange(New DevExpress.XtraReports.UI.XRBinding() {New DevExpress.XtraReports.UI.XRBinding("Text", Nothing, "rpt_B_SIL_TL_DEP.TK2_DEBIT", "{0:#,#}")})
        Me.xrLabel9.Dpi = 100.0!
        Me.xrLabel9.LocationFloat = New DevExpress.Utils.PointFloat(54.8125!, 1.999985!)
        Me.xrLabel9.Name = "xrLabel9"
        Me.xrLabel9.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel9.SizeF = New System.Drawing.SizeF(275.3334!, 23.00002!)
        Me.xrLabel9.StylePriority.UseBorders = False
        '
        'xrTableRow4
        '
        Me.xrTableRow4.Cells.AddRange(New DevExpress.XtraReports.UI.XRTableCell() {Me.xrTableCell4, Me.xrTableCell8})
        Me.xrTableRow4.Dpi = 100.0!
        Me.xrTableRow4.Name = "xrTableRow4"
        Me.xrTableRow4.Weight = 1.0R
        '
        'xrTableCell4
        '
        Me.xrTableCell4.Controls.AddRange(New DevExpress.XtraReports.UI.XRControl() {Me.xrLabel5, Me.xrLabel6})
        Me.xrTableCell4.Dpi = 100.0!
        Me.xrTableCell4.Name = "xrTableCell4"
        Me.xrTableCell4.Weight = 1.0R
        '
        'xrLabel5
        '
        Me.xrLabel5.Borders = DevExpress.XtraPrinting.BorderSide.None
        Me.xrLabel5.Dpi = 100.0!
        Me.xrLabel5.LocationFloat = New DevExpress.Utils.PointFloat(1.624997!, 0!)
        Me.xrLabel5.Name = "xrLabel5"
        Me.xrLabel5.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel5.SizeF = New System.Drawing.SizeF(35.70823!, 23.0!)
        Me.xrLabel5.StylePriority.UseBorders = False
        Me.xrLabel5.Text = "CÓ 3"
        '
        'xrLabel6
        '
        Me.xrLabel6.Borders = DevExpress.XtraPrinting.BorderSide.None
        Me.xrLabel6.DataBindings.AddRange(New DevExpress.XtraReports.UI.XRBinding() {New DevExpress.XtraReports.UI.XRBinding("Text", Nothing, "rpt_B_SIL_TL_DEP.TK3")})
        Me.xrLabel6.Dpi = 100.0!
        Me.xrLabel6.LocationFloat = New DevExpress.Utils.PointFloat(37.6249!, 0!)
        Me.xrLabel6.Name = "xrLabel6"
        Me.xrLabel6.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel6.SizeF = New System.Drawing.SizeF(275.0418!, 23.0!)
        Me.xrLabel6.StylePriority.UseBorders = False
        '
        'xrTableCell8
        '
        Me.xrTableCell8.Controls.AddRange(New DevExpress.XtraReports.UI.XRControl() {Me.xrLabel10})
        Me.xrTableCell8.Dpi = 100.0!
        Me.xrTableCell8.Name = "xrTableCell8"
        Me.xrTableCell8.Weight = 1.0R
        '
        'xrLabel10
        '
        Me.xrLabel10.Borders = DevExpress.XtraPrinting.BorderSide.None
        Me.xrLabel10.DataBindings.AddRange(New DevExpress.XtraReports.UI.XRBinding() {New DevExpress.XtraReports.UI.XRBinding("Text", Nothing, "rpt_B_SIL_TL_DEP.TK3_DEBIT", "{0:#,#}")})
        Me.xrLabel10.Dpi = 100.0!
        Me.xrLabel10.LocationFloat = New DevExpress.Utils.PointFloat(54.52082!, 3.229233!)
        Me.xrLabel10.Name = "xrLabel10"
        Me.xrLabel10.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel10.SizeF = New System.Drawing.SizeF(275.3334!, 23.00002!)
        Me.xrLabel10.StylePriority.UseBorders = False
        '
        'xrLabel4
        '
        Me.xrLabel4.Dpi = 100.0!
        Me.xrLabel4.Font = New System.Drawing.Font("Times New Roman", 9.75!, System.Drawing.FontStyle.Bold)
        Me.xrLabel4.LocationFloat = New DevExpress.Utils.PointFloat(6.41667!, 110.5833!)
        Me.xrLabel4.Name = "xrLabel4"
        Me.xrLabel4.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel4.SizeF = New System.Drawing.SizeF(220.5833!, 22.99999!)
        Me.xrLabel4.StylePriority.UseFont = False
        Me.xrLabel4.Text = "1. ĐỀ NGHỊ GHI NỢ TÀI KHOẢN"
        '
        'xrPictureBox1
        '
        Me.xrPictureBox1.Dpi = 100.0!
        Me.xrPictureBox1.ImageUrl = "~\Images\logovcb.png"
        Me.xrPictureBox1.LocationFloat = New DevExpress.Utils.PointFloat(0.4583359!, 0!)
        Me.xrPictureBox1.Name = "xrPictureBox1"
        Me.xrPictureBox1.SizeF = New System.Drawing.SizeF(229.1667!, 57.83332!)
        Me.xrPictureBox1.Sizing = DevExpress.XtraPrinting.ImageSizeMode.StretchImage
        '
        'xrLabel1
        '
        Me.xrLabel1.Dpi = 100.0!
        Me.xrLabel1.Font = New System.Drawing.Font("Times New Roman", 9.75!, System.Drawing.FontStyle.Bold)
        Me.xrLabel1.LocationFloat = New DevExpress.Utils.PointFloat(273.5416!, 10.00001!)
        Me.xrLabel1.Multiline = True
        Me.xrLabel1.Name = "xrLabel1"
        Me.xrLabel1.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel1.SizeF = New System.Drawing.SizeF(419.7917!, 47.83331!)
        Me.xrLabel1.StylePriority.UseFont = False
        Me.xrLabel1.StylePriority.UseTextAlignment = False
        Me.xrLabel1.Text = "CHỨNG TỪ HẠCH TOÁN GIAO DỊCH" & Global.Microsoft.VisualBasic.ChrW(13) & Global.Microsoft.VisualBasic.ChrW(10) & "PHIẾU THU - DEPOSIT SLIP"
        Me.xrLabel1.TextAlignment = DevExpress.XtraPrinting.TextAlignment.TopCenter
        '
        'xrLabel2
        '
        Me.xrLabel2.Dpi = 100.0!
        Me.xrLabel2.LocationFloat = New DevExpress.Utils.PointFloat(320.9999!, 57.83332!)
        Me.xrLabel2.Name = "xrLabel2"
        Me.xrLabel2.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel2.SizeF = New System.Drawing.SizeF(89.58334!, 23.0!)
        Me.xrLabel2.Text = "Ngày (Date)"
        '
        'xrLabel3
        '
        Me.xrLabel3.DataBindings.AddRange(New DevExpress.XtraReports.UI.XRBinding() {New DevExpress.XtraReports.UI.XRBinding("Text", Nothing, "rpt_B_SIL_TL_DEP.CTDATE", "{0:dd/MM/yyyy}")})
        Me.xrLabel3.Dpi = 100.0!
        Me.xrLabel3.LocationFloat = New DevExpress.Utils.PointFloat(420.9999!, 57.83332!)
        Me.xrLabel3.Name = "xrLabel3"
        Me.xrLabel3.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel3.SizeF = New System.Drawing.SizeF(192.0!, 23.0!)
        '
        'xrLine1
        '
        Me.xrLine1.Dpi = 100.0!
        Me.xrLine1.LocationFloat = New DevExpress.Utils.PointFloat(5.958334!, 97.41666!)
        Me.xrLine1.Name = "xrLine1"
        Me.xrLine1.SizeF = New System.Drawing.SizeF(801.7916!, 13.16668!)
        '
        'TopMargin
        '
        Me.TopMargin.Dpi = 100.0!
        Me.TopMargin.HeightF = 14.0!
        Me.TopMargin.Name = "TopMargin"
        Me.TopMargin.Padding = New DevExpress.XtraPrinting.PaddingInfo(0, 0, 0, 0, 100.0!)
        Me.TopMargin.TextAlignment = DevExpress.XtraPrinting.TextAlignment.TopLeft
        '
        'BottomMargin
        '
        Me.BottomMargin.Dpi = 100.0!
        Me.BottomMargin.HeightF = 2.0!
        Me.BottomMargin.Name = "BottomMargin"
        Me.BottomMargin.Padding = New DevExpress.XtraPrinting.PaddingInfo(0, 0, 0, 0, 100.0!)
        Me.BottomMargin.TextAlignment = DevExpress.XtraPrinting.TextAlignment.TopLeft
        '
        'PageFooter
        '
        Me.PageFooter.Dpi = 100.0!
        Me.PageFooter.HeightF = 34.375!
        Me.PageFooter.Name = "PageFooter"
        '
        'ID
        '
        Me.ID.Name = "ID"
        Me.ID.Type = GetType(System.Guid)
        Me.ID.ValueInfo = "00000000-0000-0000-0000-000000000000"
        '
        'sqlDataSource1
        '
        Me.sqlDataSource1.ConnectionName = "PortalConnectionString"
        Me.sqlDataSource1.Name = "sqlDataSource1"
        storedProcQuery1.Name = "B_SIL_TRANSC_GetByID2"
        queryParameter1.Name = "@ID"
        queryParameter1.Type = GetType(DevExpress.DataAccess.Expression)
        queryParameter1.Value = New DevExpress.DataAccess.Expression("[Parameters.ID]", GetType(System.Guid))
        storedProcQuery1.Parameters.Add(queryParameter1)
        storedProcQuery1.StoredProcName = "B_SIL_TRANSC_GetByID2"
        Me.sqlDataSource1.Queries.AddRange(New DevExpress.DataAccess.Sql.SqlQuery() {storedProcQuery1})
        Me.sqlDataSource1.ResultSchemaSerializable = resources.GetString("sqlDataSource1.ResultSchemaSerializable")
        '
        'sqlDataSource2
        '
        Me.sqlDataSource2.ConnectionName = "PortalConnectionString"
        Me.sqlDataSource2.Name = "sqlDataSource2"
        storedProcQuery2.Name = "rpt_B_SIL_TL_DEP"
        queryParameter2.Name = "@ID"
        queryParameter2.Type = GetType(DevExpress.DataAccess.Expression)
        queryParameter2.Value = New DevExpress.DataAccess.Expression("[Parameters.ID]", GetType(System.Guid))
        storedProcQuery2.Parameters.Add(queryParameter2)
        storedProcQuery2.StoredProcName = "rpt_B_SIL_TL_DEP"
        Me.sqlDataSource2.Queries.AddRange(New DevExpress.DataAccess.Sql.SqlQuery() {storedProcQuery2})
        Me.sqlDataSource2.ResultSchemaSerializable = resources.GetString("sqlDataSource2.ResultSchemaSerializable")
        '
        'xrLabel13
        '
        Me.xrLabel13.DataBindings.AddRange(New DevExpress.XtraReports.UI.XRBinding() {New DevExpress.XtraReports.UI.XRBinding("Text", Nothing, "rpt_B_SIL_TL_DEP.Value_Char")})
        Me.xrLabel13.Dpi = 100.0!
        Me.xrLabel13.LocationFloat = New DevExpress.Utils.PointFloat(300.0!, 575.0!)
        Me.xrLabel13.Name = "xrLabel13"
        Me.xrLabel13.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel13.SizeF = New System.Drawing.SizeF(198.9586!, 23.0!)
        Me.xrLabel13.StylePriority.UseTextAlignment = False
        Me.xrLabel13.TextAlignment = DevExpress.XtraPrinting.TextAlignment.TopLeft
        '
        'xrLabel14
        '
        Me.xrLabel14.DataBindings.AddRange(New DevExpress.XtraReports.UI.XRBinding() {New DevExpress.XtraReports.UI.XRBinding("Text", Nothing, "rpt_B_SIL_TL_DEP.Value_Char")})
        Me.xrLabel14.Dpi = 100.0!
        Me.xrLabel14.LocationFloat = New DevExpress.Utils.PointFloat(300.0!, 575.0!)
        Me.xrLabel14.Name = "xrLabel14"
        Me.xrLabel14.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel14.SizeF = New System.Drawing.SizeF(198.9586!, 23.0!)
        Me.xrLabel14.StylePriority.UseTextAlignment = False
        Me.xrLabel14.TextAlignment = DevExpress.XtraPrinting.TextAlignment.TopLeft
        '
        'xrLabel15
        '
        Me.xrLabel15.DataBindings.AddRange(New DevExpress.XtraReports.UI.XRBinding() {New DevExpress.XtraReports.UI.XRBinding("Text", Nothing, "rpt_B_SIL_TL_DEP.Value_Char")})
        Me.xrLabel15.Dpi = 100.0!
        Me.xrLabel15.LocationFloat = New DevExpress.Utils.PointFloat(300.0!, 575.0!)
        Me.xrLabel15.Name = "xrLabel15"
        Me.xrLabel15.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel15.SizeF = New System.Drawing.SizeF(198.9586!, 23.0!)
        Me.xrLabel15.StylePriority.UseTextAlignment = False
        Me.xrLabel15.TextAlignment = DevExpress.XtraPrinting.TextAlignment.TopLeft
        '
        'xrLabel16
        '
        Me.xrLabel16.DataBindings.AddRange(New DevExpress.XtraReports.UI.XRBinding() {New DevExpress.XtraReports.UI.XRBinding("Text", Nothing, "rpt_B_SIL_TL_DEP.Value_Char")})
        Me.xrLabel16.Dpi = 100.0!
        Me.xrLabel16.LocationFloat = New DevExpress.Utils.PointFloat(300.0!, 575.0!)
        Me.xrLabel16.Name = "xrLabel16"
        Me.xrLabel16.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel16.SizeF = New System.Drawing.SizeF(198.9586!, 23.0!)
        Me.xrLabel16.StylePriority.UseTextAlignment = False
        Me.xrLabel16.TextAlignment = DevExpress.XtraPrinting.TextAlignment.TopLeft
        '
        'rptDepositSlip
        '
        Me.Bands.AddRange(New DevExpress.XtraReports.UI.Band() {Me.Detail, Me.TopMargin, Me.BottomMargin, Me.PageFooter})
        Me.ComponentStorage.AddRange(New System.ComponentModel.IComponent() {Me.sqlDataSource1, Me.sqlDataSource2})
        Me.DataMember = "rpt_B_SIL_TL_DEP"
        Me.DataSource = Me.sqlDataSource2
        Me.Landscape = True
        Me.Margins = New System.Drawing.Printing.Margins(18, 0, 14, 2)
        Me.PageHeight = 583
        Me.PageWidth = 827
        Me.PaperKind = System.Drawing.Printing.PaperKind.A5
        Me.Parameters.AddRange(New DevExpress.XtraReports.Parameters.Parameter() {Me.ID})
        Me.ScriptLanguage = DevExpress.XtraReports.ScriptLanguage.VisualBasic
        Me.ShowPreviewMarginLines = False
        Me.Version = "16.1"
        CType(Me.xrTable1, System.ComponentModel.ISupportInitialize).EndInit()
        CType(Me, System.ComponentModel.ISupportInitialize).EndInit()

    End Sub
    Friend WithEvents Detail As DevExpress.XtraReports.UI.DetailBand
    Friend WithEvents TopMargin As DevExpress.XtraReports.UI.TopMarginBand
    Friend WithEvents BottomMargin As DevExpress.XtraReports.UI.BottomMarginBand

    Private Sub rptTRANSC1_ParametersRequestBeforeShow(sender As Object, e As DevExpress.XtraReports.Parameters.ParametersRequestEventArgs) Handles MyBase.ParametersRequestBeforeShow
        Me.RequestParameters = False
        Me.Parameters("ID").Value = HttpContext.Current.Request("objId")
        Me.Parameters("ID").Visible = False
    End Sub

#End Region

End Class