Public Class rptWithdraw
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

    Private WithEvents xrTable2 As DevExpress.XtraReports.UI.XRTable
    Private WithEvents xrTableRow5 As DevExpress.XtraReports.UI.XRTableRow
    Private WithEvents xrTableCell5 As DevExpress.XtraReports.UI.XRTableCell
    Private WithEvents xrLabel10 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel11 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrTableRow6 As DevExpress.XtraReports.UI.XRTableRow
    Private WithEvents xrTableCell6 As DevExpress.XtraReports.UI.XRTableCell
    Private WithEvents xrLabel8 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel13 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrTable1 As DevExpress.XtraReports.UI.XRTable
    Private WithEvents xrTableRow1 As DevExpress.XtraReports.UI.XRTableRow
    Private WithEvents xrTableCell1 As DevExpress.XtraReports.UI.XRTableCell
    Private WithEvents xrTableRow3 As DevExpress.XtraReports.UI.XRTableRow
    Private WithEvents xrTableCell3 As DevExpress.XtraReports.UI.XRTableCell
    Private WithEvents xrTableRow2 As DevExpress.XtraReports.UI.XRTableRow
    Private WithEvents xrTableCell2 As DevExpress.XtraReports.UI.XRTableCell
    Private WithEvents xrTableRow4 As DevExpress.XtraReports.UI.XRTableRow
    Private WithEvents xrTableCell4 As DevExpress.XtraReports.UI.XRTableCell
    Private WithEvents xrLabel7 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel6 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel5 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel4 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLine1 As DevExpress.XtraReports.UI.XRLine
    Private WithEvents xrLabel3 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel2 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel1 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrPictureBox1 As DevExpress.XtraReports.UI.XRPictureBox
    Private WithEvents xrLabel26 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel25 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel24 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel23 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLine2 As DevExpress.XtraReports.UI.XRLine
    Private WithEvents xrLabel22 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel21 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel18 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents PageFooter As DevExpress.XtraReports.UI.PageFooterBand
    Private WithEvents ID As DevExpress.XtraReports.Parameters.Parameter
    Private WithEvents sqlDataSource1 As DevExpress.DataAccess.Sql.SqlDataSource
    Private WithEvents xrLabel28 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel27 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel30 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel29 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel32 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel31 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel44 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel45 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel43 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel42 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel41 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel40 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel39 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel38 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel37 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel35 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel55 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel56 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel51 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel52 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel53 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel14 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel36 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel50 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel12 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel9 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel49 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel48 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel47 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel46 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents sqlDataSource2 As DevExpress.DataAccess.Sql.SqlDataSource
    Private WithEvents xrLabel16 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel15 As DevExpress.XtraReports.UI.XRLabel

    'Required by the Designer
    Private components As System.ComponentModel.IContainer

    'NOTE: The following procedure is required by the Designer
    'It can be modified using the Designer.  
    'Do not modify it using the code editor.
    <System.Diagnostics.DebuggerStepThrough()>
    Private Sub InitializeComponent()
        Dim resourceFileName As String = "rptWithdraw.resx"
        Dim resources As System.Resources.ResourceManager = Global.Resources.rptWithdraw.ResourceManager
        Me.components = New System.ComponentModel.Container()
        Dim storedProcQuery1 As DevExpress.DataAccess.Sql.StoredProcQuery = New DevExpress.DataAccess.Sql.StoredProcQuery()
        Dim queryParameter1 As DevExpress.DataAccess.Sql.QueryParameter = New DevExpress.DataAccess.Sql.QueryParameter()
        Dim storedProcQuery2 As DevExpress.DataAccess.Sql.StoredProcQuery = New DevExpress.DataAccess.Sql.StoredProcQuery()
        Dim queryParameter2 As DevExpress.DataAccess.Sql.QueryParameter = New DevExpress.DataAccess.Sql.QueryParameter()
        Me.Detail = New DevExpress.XtraReports.UI.DetailBand()
        Me.xrLabel55 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel56 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel51 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel52 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel53 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel14 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel36 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel50 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel12 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel9 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel49 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel48 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel47 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel46 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel44 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel45 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel43 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel42 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel41 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel40 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel39 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel38 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel37 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel35 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel26 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel25 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel24 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel23 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLine2 = New DevExpress.XtraReports.UI.XRLine()
        Me.xrLabel22 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel21 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel18 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrTable2 = New DevExpress.XtraReports.UI.XRTable()
        Me.xrTableRow5 = New DevExpress.XtraReports.UI.XRTableRow()
        Me.xrTableCell5 = New DevExpress.XtraReports.UI.XRTableCell()
        Me.xrLabel10 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel11 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrTableRow6 = New DevExpress.XtraReports.UI.XRTableRow()
        Me.xrTableCell6 = New DevExpress.XtraReports.UI.XRTableCell()
        Me.xrLabel8 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel13 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrTable1 = New DevExpress.XtraReports.UI.XRTable()
        Me.xrTableRow1 = New DevExpress.XtraReports.UI.XRTableRow()
        Me.xrTableCell1 = New DevExpress.XtraReports.UI.XRTableCell()
        Me.xrLabel28 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel27 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrTableRow3 = New DevExpress.XtraReports.UI.XRTableRow()
        Me.xrTableCell3 = New DevExpress.XtraReports.UI.XRTableCell()
        Me.xrLabel30 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel29 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrTableRow2 = New DevExpress.XtraReports.UI.XRTableRow()
        Me.xrTableCell2 = New DevExpress.XtraReports.UI.XRTableCell()
        Me.xrLabel32 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel31 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrTableRow4 = New DevExpress.XtraReports.UI.XRTableRow()
        Me.xrTableCell4 = New DevExpress.XtraReports.UI.XRTableCell()
        Me.xrLabel16 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel15 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel7 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel6 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel5 = New DevExpress.XtraReports.UI.XRLabel()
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
        CType(Me.xrTable2, System.ComponentModel.ISupportInitialize).BeginInit()
        CType(Me.xrTable1, System.ComponentModel.ISupportInitialize).BeginInit()
        CType(Me, System.ComponentModel.ISupportInitialize).BeginInit()
        '
        'Detail
        '
        Me.Detail.Controls.AddRange(New DevExpress.XtraReports.UI.XRControl() {Me.xrLabel55, Me.xrLabel56, Me.xrLabel51, Me.xrLabel52, Me.xrLabel53, Me.xrLabel14, Me.xrLabel36, Me.xrLabel50, Me.xrLabel12, Me.xrLabel9, Me.xrLabel49, Me.xrLabel48, Me.xrLabel47, Me.xrLabel46, Me.xrLabel44, Me.xrLabel45, Me.xrLabel43, Me.xrLabel42, Me.xrLabel41, Me.xrLabel40, Me.xrLabel39, Me.xrLabel38, Me.xrLabel37, Me.xrLabel35, Me.xrLabel26, Me.xrLabel25, Me.xrLabel24, Me.xrLabel23, Me.xrLine2, Me.xrLabel22, Me.xrLabel21, Me.xrLabel18, Me.xrTable2, Me.xrTable1, Me.xrLabel7, Me.xrLabel6, Me.xrLabel5, Me.xrLabel4, Me.xrPictureBox1, Me.xrLabel1, Me.xrLabel2, Me.xrLabel3, Me.xrLine1})
        Me.Detail.Dpi = 100.0!
        Me.Detail.HeightF = 594.0833!
        Me.Detail.Name = "Detail"
        Me.Detail.Padding = New DevExpress.XtraPrinting.PaddingInfo(0, 0, 0, 0, 100.0!)
        Me.Detail.TextAlignment = DevExpress.XtraPrinting.TextAlignment.TopLeft
        '
        'xrLabel55
        '
        Me.xrLabel55.Dpi = 100.0!
        Me.xrLabel55.Font = New System.Drawing.Font("Times New Roman", 9.75!, System.Drawing.FontStyle.Bold)
        Me.xrLabel55.LocationFloat = New DevExpress.Utils.PointFloat(7.291635!, 439.1875!)
        Me.xrLabel55.Name = "xrLabel55"
        Me.xrLabel55.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel55.SizeF = New System.Drawing.SizeF(86.08332!, 23.0!)
        Me.xrLabel55.StylePriority.UseFont = False
        Me.xrLabel55.StylePriority.UseTextAlignment = False
        Me.xrLabel55.Text = "3. Nội dung"
        Me.xrLabel55.TextAlignment = DevExpress.XtraPrinting.TextAlignment.TopLeft
        '
        'xrLabel56
        '
        Me.xrLabel56.DataBindings.AddRange(New DevExpress.XtraReports.UI.XRBinding() {New DevExpress.XtraReports.UI.XRBinding("Text", Nothing, "rpt_B_SIL_TL_WD.DESCIPTION")})
        Me.xrLabel56.Dpi = 100.0!
        Me.xrLabel56.LocationFloat = New DevExpress.Utils.PointFloat(6.708304!, 462.1875!)
        Me.xrLabel56.Multiline = True
        Me.xrLabel56.Name = "xrLabel56"
        Me.xrLabel56.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel56.SizeF = New System.Drawing.SizeF(350.9584!, 25.08331!)
        Me.xrLabel56.StylePriority.UseTextAlignment = False
        Me.xrLabel56.TextAlignment = DevExpress.XtraPrinting.TextAlignment.TopLeft
        '
        'xrLabel51
        '
        Me.xrLabel51.Borders = CType((((DevExpress.XtraPrinting.BorderSide.Left Or DevExpress.XtraPrinting.BorderSide.Top) _
            Or DevExpress.XtraPrinting.BorderSide.Right) _
            Or DevExpress.XtraPrinting.BorderSide.Bottom), DevExpress.XtraPrinting.BorderSide)
        Me.xrLabel51.DataBindings.AddRange(New DevExpress.XtraReports.UI.XRBinding() {New DevExpress.XtraReports.UI.XRBinding("Text", Nothing, "rpt_B_SIL_TL_WD.KHAC")})
        Me.xrLabel51.Dpi = 100.0!
        Me.xrLabel51.LocationFloat = New DevExpress.Utils.PointFloat(508.5831!, 335.7916!)
        Me.xrLabel51.Multiline = True
        Me.xrLabel51.Name = "xrLabel51"
        Me.xrLabel51.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel51.SizeF = New System.Drawing.SizeF(25.29161!, 25.08337!)
        Me.xrLabel51.StylePriority.UseBorders = False
        Me.xrLabel51.StylePriority.UseTextAlignment = False
        Me.xrLabel51.TextAlignment = DevExpress.XtraPrinting.TextAlignment.TopCenter
        '
        'xrLabel52
        '
        Me.xrLabel52.Dpi = 100.0!
        Me.xrLabel52.LocationFloat = New DevExpress.Utils.PointFloat(533.8748!, 335.7916!)
        Me.xrLabel52.Name = "xrLabel52"
        Me.xrLabel52.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel52.SizeF = New System.Drawing.SizeF(53.24976!, 23.0!)
        Me.xrLabel52.StylePriority.UseTextAlignment = False
        Me.xrLabel52.Text = "N.Tệ 2"
        Me.xrLabel52.TextAlignment = DevExpress.XtraPrinting.TextAlignment.TopLeft
        '
        'xrLabel53
        '
        Me.xrLabel53.DataBindings.AddRange(New DevExpress.XtraReports.UI.XRBinding() {New DevExpress.XtraReports.UI.XRBinding("Text", Nothing, "rpt_B_SIL_TL_WD.KHAC_AMOUNT", "{0:#,#}")})
        Me.xrLabel53.Dpi = 100.0!
        Me.xrLabel53.LocationFloat = New DevExpress.Utils.PointFloat(587.416!, 335.7916!)
        Me.xrLabel53.Name = "xrLabel53"
        Me.xrLabel53.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel53.SizeF = New System.Drawing.SizeF(181.2504!, 23.0!)
        Me.xrLabel53.StylePriority.UseTextAlignment = False
        Me.xrLabel53.TextAlignment = DevExpress.XtraPrinting.TextAlignment.TopLeft
        '
        'xrLabel14
        '
        Me.xrLabel14.Borders = CType((((DevExpress.XtraPrinting.BorderSide.Left Or DevExpress.XtraPrinting.BorderSide.Top) _
            Or DevExpress.XtraPrinting.BorderSide.Right) _
            Or DevExpress.XtraPrinting.BorderSide.Bottom), DevExpress.XtraPrinting.BorderSide)
        Me.xrLabel14.DataBindings.AddRange(New DevExpress.XtraReports.UI.XRBinding() {New DevExpress.XtraReports.UI.XRBinding("Text", Nothing, "rpt_B_SIL_TL_WD.USD")})
        Me.xrLabel14.Dpi = 100.0!
        Me.xrLabel14.LocationFloat = New DevExpress.Utils.PointFloat(508.5831!, 310.7082!)
        Me.xrLabel14.Multiline = True
        Me.xrLabel14.Name = "xrLabel14"
        Me.xrLabel14.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel14.SizeF = New System.Drawing.SizeF(25.29161!, 25.08337!)
        Me.xrLabel14.StylePriority.UseBorders = False
        Me.xrLabel14.StylePriority.UseTextAlignment = False
        Me.xrLabel14.TextAlignment = DevExpress.XtraPrinting.TextAlignment.TopCenter
        '
        'xrLabel36
        '
        Me.xrLabel36.Dpi = 100.0!
        Me.xrLabel36.LocationFloat = New DevExpress.Utils.PointFloat(534.1663!, 310.7082!)
        Me.xrLabel36.Name = "xrLabel36"
        Me.xrLabel36.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel36.SizeF = New System.Drawing.SizeF(53.24976!, 23.0!)
        Me.xrLabel36.StylePriority.UseTextAlignment = False
        Me.xrLabel36.Text = "N.Tệ 1"
        Me.xrLabel36.TextAlignment = DevExpress.XtraPrinting.TextAlignment.TopLeft
        '
        'xrLabel50
        '
        Me.xrLabel50.DataBindings.AddRange(New DevExpress.XtraReports.UI.XRBinding() {New DevExpress.XtraReports.UI.XRBinding("Text", Nothing, "rpt_B_SIL_TL_WD.USD_AMOUNT", "{0:#,#}")})
        Me.xrLabel50.Dpi = 100.0!
        Me.xrLabel50.LocationFloat = New DevExpress.Utils.PointFloat(587.416!, 310.7083!)
        Me.xrLabel50.Name = "xrLabel50"
        Me.xrLabel50.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel50.SizeF = New System.Drawing.SizeF(181.2504!, 23.0!)
        Me.xrLabel50.StylePriority.UseTextAlignment = False
        Me.xrLabel50.TextAlignment = DevExpress.XtraPrinting.TextAlignment.TopLeft
        '
        'xrLabel12
        '
        Me.xrLabel12.Borders = CType((((DevExpress.XtraPrinting.BorderSide.Left Or DevExpress.XtraPrinting.BorderSide.Top) _
            Or DevExpress.XtraPrinting.BorderSide.Right) _
            Or DevExpress.XtraPrinting.BorderSide.Bottom), DevExpress.XtraPrinting.BorderSide)
        Me.xrLabel12.DataBindings.AddRange(New DevExpress.XtraReports.UI.XRBinding() {New DevExpress.XtraReports.UI.XRBinding("Text", Nothing, "rpt_B_SIL_TL_WD.VND")})
        Me.xrLabel12.Dpi = 100.0!
        Me.xrLabel12.LocationFloat = New DevExpress.Utils.PointFloat(508.5831!, 285.6249!)
        Me.xrLabel12.Multiline = True
        Me.xrLabel12.Name = "xrLabel12"
        Me.xrLabel12.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel12.SizeF = New System.Drawing.SizeF(25.29161!, 25.08337!)
        Me.xrLabel12.StylePriority.UseBorders = False
        Me.xrLabel12.StylePriority.UseTextAlignment = False
        Me.xrLabel12.TextAlignment = DevExpress.XtraPrinting.TextAlignment.TopCenter
        '
        'xrLabel9
        '
        Me.xrLabel9.Dpi = 100.0!
        Me.xrLabel9.LocationFloat = New DevExpress.Utils.PointFloat(534.1663!, 287.7082!)
        Me.xrLabel9.Name = "xrLabel9"
        Me.xrLabel9.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel9.SizeF = New System.Drawing.SizeF(35.24994!, 23.0!)
        Me.xrLabel9.StylePriority.UseTextAlignment = False
        Me.xrLabel9.Text = "VND"
        Me.xrLabel9.TextAlignment = DevExpress.XtraPrinting.TextAlignment.TopLeft
        '
        'xrLabel49
        '
        Me.xrLabel49.Borders = CType((((DevExpress.XtraPrinting.BorderSide.Left Or DevExpress.XtraPrinting.BorderSide.Top) _
            Or DevExpress.XtraPrinting.BorderSide.Right) _
            Or DevExpress.XtraPrinting.BorderSide.Bottom), DevExpress.XtraPrinting.BorderSide)
        Me.xrLabel49.DataBindings.AddRange(New DevExpress.XtraReports.UI.XRBinding() {New DevExpress.XtraReports.UI.XRBinding("Text", Nothing, "rpt_B_SIL_TL_WD.PhiTrong")})
        Me.xrLabel49.Dpi = 100.0!
        Me.xrLabel49.LocationFloat = New DevExpress.Utils.PointFloat(759.8334!, 156.5!)
        Me.xrLabel49.Multiline = True
        Me.xrLabel49.Name = "xrLabel49"
        Me.xrLabel49.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel49.SizeF = New System.Drawing.SizeF(25.29161!, 25.08337!)
        Me.xrLabel49.StylePriority.UseBorders = False
        Me.xrLabel49.StylePriority.UseTextAlignment = False
        Me.xrLabel49.TextAlignment = DevExpress.XtraPrinting.TextAlignment.TopCenter
        '
        'xrLabel48
        '
        Me.xrLabel48.Borders = CType((((DevExpress.XtraPrinting.BorderSide.Left Or DevExpress.XtraPrinting.BorderSide.Top) _
            Or DevExpress.XtraPrinting.BorderSide.Right) _
            Or DevExpress.XtraPrinting.BorderSide.Bottom), DevExpress.XtraPrinting.BorderSide)
        Me.xrLabel48.DataBindings.AddRange(New DevExpress.XtraReports.UI.XRBinding() {New DevExpress.XtraReports.UI.XRBinding("Text", Nothing, "rpt_B_SIL_TL_WD.PhiNgoai")})
        Me.xrLabel48.Dpi = 100.0!
        Me.xrLabel48.LocationFloat = New DevExpress.Utils.PointFloat(759.8333!, 196.6874!)
        Me.xrLabel48.Multiline = True
        Me.xrLabel48.Name = "xrLabel48"
        Me.xrLabel48.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel48.SizeF = New System.Drawing.SizeF(25.29161!, 25.08337!)
        Me.xrLabel48.StylePriority.UseBorders = False
        Me.xrLabel48.StylePriority.UseTextAlignment = False
        Me.xrLabel48.TextAlignment = DevExpress.XtraPrinting.TextAlignment.TopCenter
        '
        'xrLabel47
        '
        Me.xrLabel47.Dpi = 100.0!
        Me.xrLabel47.LocationFloat = New DevExpress.Utils.PointFloat(685.125!, 186.2708!)
        Me.xrLabel47.Multiline = True
        Me.xrLabel47.Name = "xrLabel47"
        Me.xrLabel47.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel47.SizeF = New System.Drawing.SizeF(69.87498!, 35.50003!)
        Me.xrLabel47.StylePriority.UseTextAlignment = False
        Me.xrLabel47.Text = "Phí ngoài" & Global.Microsoft.VisualBasic.ChrW(13) & Global.Microsoft.VisualBasic.ChrW(10) & "Excluding"
        Me.xrLabel47.TextAlignment = DevExpress.XtraPrinting.TextAlignment.TopLeft
        '
        'xrLabel46
        '
        Me.xrLabel46.Dpi = 100.0!
        Me.xrLabel46.LocationFloat = New DevExpress.Utils.PointFloat(685.125!, 146.0833!)
        Me.xrLabel46.Multiline = True
        Me.xrLabel46.Name = "xrLabel46"
        Me.xrLabel46.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel46.SizeF = New System.Drawing.SizeF(69.87498!, 35.50003!)
        Me.xrLabel46.StylePriority.UseTextAlignment = False
        Me.xrLabel46.Text = "Phí trong" & Global.Microsoft.VisualBasic.ChrW(13) & Global.Microsoft.VisualBasic.ChrW(10) & "Including"
        Me.xrLabel46.TextAlignment = DevExpress.XtraPrinting.TextAlignment.TopLeft
        '
        'xrLabel44
        '
        Me.xrLabel44.Dpi = 100.0!
        Me.xrLabel44.LocationFloat = New DevExpress.Utils.PointFloat(7.5833!, 392.1249!)
        Me.xrLabel44.Multiline = True
        Me.xrLabel44.Name = "xrLabel44"
        Me.xrLabel44.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel44.SizeF = New System.Drawing.SizeF(85.79166!, 35.50003!)
        Me.xrLabel44.StylePriority.UseTextAlignment = False
        Me.xrLabel44.Text = "Nơi cấp" & Global.Microsoft.VisualBasic.ChrW(13) & Global.Microsoft.VisualBasic.ChrW(10) & "Place of issue"
        Me.xrLabel44.TextAlignment = DevExpress.XtraPrinting.TextAlignment.TopLeft
        '
        'xrLabel45
        '
        Me.xrLabel45.DataBindings.AddRange(New DevExpress.XtraReports.UI.XRBinding() {New DevExpress.XtraReports.UI.XRBinding("Text", Nothing, "rpt_B_SIL_TL_WD.DOC_ISSUE_PLACE")})
        Me.xrLabel45.Dpi = 100.0!
        Me.xrLabel45.LocationFloat = New DevExpress.Utils.PointFloat(95.87501!, 404.625!)
        Me.xrLabel45.Name = "xrLabel45"
        Me.xrLabel45.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel45.SizeF = New System.Drawing.SizeF(262.9584!, 23.0!)
        Me.xrLabel45.StylePriority.UseTextAlignment = False
        Me.xrLabel45.TextAlignment = DevExpress.XtraPrinting.TextAlignment.TopLeft
        '
        'xrLabel43
        '
        Me.xrLabel43.DataBindings.AddRange(New DevExpress.XtraReports.UI.XRBinding() {New DevExpress.XtraReports.UI.XRBinding("Text", Nothing, "rpt_B_SIL_TL_WD.DOC_ISSUE_DATE", "{0:dd/MM/yyyy}")})
        Me.xrLabel43.Dpi = 100.0!
        Me.xrLabel43.LocationFloat = New DevExpress.Utils.PointFloat(91.12479!, 356.6249!)
        Me.xrLabel43.Multiline = True
        Me.xrLabel43.Name = "xrLabel43"
        Me.xrLabel43.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel43.SizeF = New System.Drawing.SizeF(267.4169!, 35.50003!)
        Me.xrLabel43.StylePriority.UseTextAlignment = False
        Me.xrLabel43.TextAlignment = DevExpress.XtraPrinting.TextAlignment.TopLeft
        '
        'xrLabel42
        '
        Me.xrLabel42.Dpi = 100.0!
        Me.xrLabel42.LocationFloat = New DevExpress.Utils.PointFloat(7.5833!, 356.6249!)
        Me.xrLabel42.Multiline = True
        Me.xrLabel42.Name = "xrLabel42"
        Me.xrLabel42.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel42.SizeF = New System.Drawing.SizeF(83.54172!, 35.5!)
        Me.xrLabel42.StylePriority.UseTextAlignment = False
        Me.xrLabel42.Text = "Ngày cấp" & Global.Microsoft.VisualBasic.ChrW(13) & Global.Microsoft.VisualBasic.ChrW(10) & "Date of  issue"
        Me.xrLabel42.TextAlignment = DevExpress.XtraPrinting.TextAlignment.TopLeft
        '
        'xrLabel41
        '
        Me.xrLabel41.DataBindings.AddRange(New DevExpress.XtraReports.UI.XRBinding() {New DevExpress.XtraReports.UI.XRBinding("Text", Nothing, "rpt_B_SIL_TL_WD.DOCID")})
        Me.xrLabel41.Dpi = 100.0!
        Me.xrLabel41.LocationFloat = New DevExpress.Utils.PointFloat(67.58327!, 321.1249!)
        Me.xrLabel41.Multiline = True
        Me.xrLabel41.Name = "xrLabel41"
        Me.xrLabel41.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel41.SizeF = New System.Drawing.SizeF(290.9584!, 35.50003!)
        Me.xrLabel41.StylePriority.UseTextAlignment = False
        Me.xrLabel41.TextAlignment = DevExpress.XtraPrinting.TextAlignment.TopLeft
        '
        'xrLabel40
        '
        Me.xrLabel40.Dpi = 100.0!
        Me.xrLabel40.LocationFloat = New DevExpress.Utils.PointFloat(7.583269!, 321.1249!)
        Me.xrLabel40.Multiline = True
        Me.xrLabel40.Name = "xrLabel40"
        Me.xrLabel40.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel40.SizeF = New System.Drawing.SizeF(60.0!, 35.50003!)
        Me.xrLabel40.StylePriority.UseTextAlignment = False
        Me.xrLabel40.Text = "CMT số" & Global.Microsoft.VisualBasic.ChrW(13) & Global.Microsoft.VisualBasic.ChrW(10) & "ID/PP No"
        Me.xrLabel40.TextAlignment = DevExpress.XtraPrinting.TextAlignment.TopLeft
        '
        'xrLabel39
        '
        Me.xrLabel39.DataBindings.AddRange(New DevExpress.XtraReports.UI.XRBinding() {New DevExpress.XtraReports.UI.XRBinding("Text", Nothing, "rpt_B_SIL_TL_WD.CFSNME")})
        Me.xrLabel39.Dpi = 100.0!
        Me.xrLabel39.LocationFloat = New DevExpress.Utils.PointFloat(80.54174!, 298.1249!)
        Me.xrLabel39.Name = "xrLabel39"
        Me.xrLabel39.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel39.SizeF = New System.Drawing.SizeF(278.2916!, 23.00003!)
        Me.xrLabel39.StylePriority.UseTextAlignment = False
        Me.xrLabel39.TextAlignment = DevExpress.XtraPrinting.TextAlignment.TopLeft
        '
        'xrLabel38
        '
        Me.xrLabel38.Dpi = 100.0!
        Me.xrLabel38.LocationFloat = New DevExpress.Utils.PointFloat(7.583269!, 285.6249!)
        Me.xrLabel38.Multiline = True
        Me.xrLabel38.Name = "xrLabel38"
        Me.xrLabel38.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel38.SizeF = New System.Drawing.SizeF(72.95847!, 35.50006!)
        Me.xrLabel38.StylePriority.UseTextAlignment = False
        Me.xrLabel38.Text = "Người nhận" & Global.Microsoft.VisualBasic.ChrW(13) & Global.Microsoft.VisualBasic.ChrW(10) & "Receiver"
        Me.xrLabel38.TextAlignment = DevExpress.XtraPrinting.TextAlignment.TopLeft
        '
        'xrLabel37
        '
        Me.xrLabel37.Dpi = 100.0!
        Me.xrLabel37.LocationFloat = New DevExpress.Utils.PointFloat(569.4162!, 287.7083!)
        Me.xrLabel37.Name = "xrLabel37"
        Me.xrLabel37.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel37.SizeF = New System.Drawing.SizeF(198.9586!, 23.0!)
        Me.xrLabel37.StylePriority.UseTextAlignment = False
        Me.xrLabel37.TextAlignment = DevExpress.XtraPrinting.TextAlignment.TopLeft
        '
        'xrLabel35
        '
        Me.xrLabel35.Dpi = 100.0!
        Me.xrLabel35.Font = New System.Drawing.Font("Times New Roman", 9.75!, System.Drawing.FontStyle.Bold)
        Me.xrLabel35.LocationFloat = New DevExpress.Utils.PointFloat(396.2086!, 285.6249!)
        Me.xrLabel35.Multiline = True
        Me.xrLabel35.Name = "xrLabel35"
        Me.xrLabel35.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel35.SizeF = New System.Drawing.SizeF(95.87512!, 35.50003!)
        Me.xrLabel35.StylePriority.UseFont = False
        Me.xrLabel35.StylePriority.UseTextAlignment = False
        Me.xrLabel35.Text = "Trong đó" & Global.Microsoft.VisualBasic.ChrW(13) & Global.Microsoft.VisualBasic.ChrW(10) & "Of which"
        Me.xrLabel35.TextAlignment = DevExpress.XtraPrinting.TextAlignment.TopLeft
        '
        'xrLabel26
        '
        Me.xrLabel26.Dpi = 100.0!
        Me.xrLabel26.LocationFloat = New DevExpress.Utils.PointFloat(691.9999!, 536.229!)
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
        Me.xrLabel25.LocationFloat = New DevExpress.Utils.PointFloat(527.8752!, 536.2291!)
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
        Me.xrLabel24.LocationFloat = New DevExpress.Utils.PointFloat(364.0833!, 536.229!)
        Me.xrLabel24.Name = "xrLabel24"
        Me.xrLabel24.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel24.SizeF = New System.Drawing.SizeF(115.9167!, 23.0!)
        Me.xrLabel24.StylePriority.UseTextAlignment = False
        Me.xrLabel24.Text = "Thanh toán viên"
        Me.xrLabel24.TextAlignment = DevExpress.XtraPrinting.TextAlignment.TopCenter
        '
        'xrLabel23
        '
        Me.xrLabel23.Dpi = 100.0!
        Me.xrLabel23.Font = New System.Drawing.Font("Times New Roman", 9.75!, System.Drawing.FontStyle.Bold)
        Me.xrLabel23.LocationFloat = New DevExpress.Utils.PointFloat(6.875006!, 493.5208!)
        Me.xrLabel23.Name = "xrLabel23"
        Me.xrLabel23.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel23.SizeF = New System.Drawing.SizeF(335.4167!, 23.0!)
        Me.xrLabel23.StylePriority.UseFont = False
        Me.xrLabel23.Text = "DÀNH CHO NGÂN HÀNG (For bank's use only) Mã VAT"
        '
        'xrLine2
        '
        Me.xrLine2.Dpi = 100.0!
        Me.xrLine2.LocationFloat = New DevExpress.Utils.PointFloat(6.875006!, 487.2708!)
        Me.xrLine2.Name = "xrLine2"
        Me.xrLine2.SizeF = New System.Drawing.SizeF(801.0416!, 6.25!)
        '
        'xrLabel22
        '
        Me.xrLabel22.Dpi = 100.0!
        Me.xrLabel22.Font = New System.Drawing.Font("Times New Roman", 9.75!, System.Drawing.FontStyle.Bold)
        Me.xrLabel22.LocationFloat = New DevExpress.Utils.PointFloat(534.1662!, 404.6249!)
        Me.xrLabel22.Multiline = True
        Me.xrLabel22.Name = "xrLabel22"
        Me.xrLabel22.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel22.SizeF = New System.Drawing.SizeF(235.0834!, 35.50003!)
        Me.xrLabel22.StylePriority.UseFont = False
        Me.xrLabel22.StylePriority.UseTextAlignment = False
        Me.xrLabel22.Text = "CHỦ TÀI KHOẢN KÝ VÀ ĐÓNG DẤU" & Global.Microsoft.VisualBasic.ChrW(13) & Global.Microsoft.VisualBasic.ChrW(10) & "Acc. Hold and Stamp"
        Me.xrLabel22.TextAlignment = DevExpress.XtraPrinting.TextAlignment.TopCenter
        '
        'xrLabel21
        '
        Me.xrLabel21.Dpi = 100.0!
        Me.xrLabel21.Font = New System.Drawing.Font("Times New Roman", 9.75!, System.Drawing.FontStyle.Bold)
        Me.xrLabel21.LocationFloat = New DevExpress.Utils.PointFloat(379.1245!, 404.6249!)
        Me.xrLabel21.Multiline = True
        Me.xrLabel21.Name = "xrLabel21"
        Me.xrLabel21.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel21.SizeF = New System.Drawing.SizeF(154.7502!, 35.50003!)
        Me.xrLabel21.StylePriority.UseFont = False
        Me.xrLabel21.StylePriority.UseTextAlignment = False
        Me.xrLabel21.Text = "KẾ TOÁN TRƯỞNG KÝ" & Global.Microsoft.VisualBasic.ChrW(13) & Global.Microsoft.VisualBasic.ChrW(10) & "Chief Accountant"
        Me.xrLabel21.TextAlignment = DevExpress.XtraPrinting.TextAlignment.TopCenter
        '
        'xrLabel18
        '
        Me.xrLabel18.Dpi = 100.0!
        Me.xrLabel18.Font = New System.Drawing.Font("Times New Roman", 9.75!, System.Drawing.FontStyle.Bold)
        Me.xrLabel18.LocationFloat = New DevExpress.Utils.PointFloat(5.958334!, 262.6249!)
        Me.xrLabel18.Name = "xrLabel18"
        Me.xrLabel18.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel18.SizeF = New System.Drawing.SizeF(322.0833!, 23.0!)
        Me.xrLabel18.StylePriority.UseFont = False
        Me.xrLabel18.Text = " 2. NGƯỜI NHẬN TIỀN (Beneficiary's Information)"
        '
        'xrTable2
        '
        Me.xrTable2.Borders = CType((((DevExpress.XtraPrinting.BorderSide.Left Or DevExpress.XtraPrinting.BorderSide.Top) _
            Or DevExpress.XtraPrinting.BorderSide.Right) _
            Or DevExpress.XtraPrinting.BorderSide.Bottom), DevExpress.XtraPrinting.BorderSide)
        Me.xrTable2.Dpi = 100.0!
        Me.xrTable2.LocationFloat = New DevExpress.Utils.PointFloat(393.8749!, 133.5833!)
        Me.xrTable2.Name = "xrTable2"
        Me.xrTable2.Rows.AddRange(New DevExpress.XtraReports.UI.XRTableRow() {Me.xrTableRow5, Me.xrTableRow6})
        Me.xrTable2.SizeF = New System.Drawing.SizeF(288.4583!, 99.99998!)
        Me.xrTable2.StylePriority.UseBorders = False
        '
        'xrTableRow5
        '
        Me.xrTableRow5.Cells.AddRange(New DevExpress.XtraReports.UI.XRTableCell() {Me.xrTableCell5})
        Me.xrTableRow5.Dpi = 100.0!
        Me.xrTableRow5.Name = "xrTableRow5"
        Me.xrTableRow5.Weight = 1.0R
        '
        'xrTableCell5
        '
        Me.xrTableCell5.Controls.AddRange(New DevExpress.XtraReports.UI.XRControl() {Me.xrLabel10, Me.xrLabel11})
        Me.xrTableCell5.Dpi = 100.0!
        Me.xrTableCell5.Name = "xrTableCell5"
        Me.xrTableCell5.Text = "Bằng số (In figures):"
        Me.xrTableCell5.Weight = 1.0R
        '
        'xrLabel10
        '
        Me.xrLabel10.Borders = DevExpress.XtraPrinting.BorderSide.None
        Me.xrLabel10.Dpi = 100.0!
        Me.xrLabel10.LocationFloat = New DevExpress.Utils.PointFloat(1.458486!, 2.000014!)
        Me.xrLabel10.Name = "xrLabel10"
        Me.xrLabel10.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel10.SizeF = New System.Drawing.SizeF(115.625!, 23.0!)
        Me.xrLabel10.StylePriority.UseBorders = False
        Me.xrLabel10.Text = "Bằng số (In figures)"
        '
        'xrLabel11
        '
        Me.xrLabel11.Borders = DevExpress.XtraPrinting.BorderSide.None
        Me.xrLabel11.DataBindings.AddRange(New DevExpress.XtraReports.UI.XRBinding() {New DevExpress.XtraReports.UI.XRBinding("Text", Nothing, "rpt_B_SIL_TL_WD.AMT_PAID_TO_CUST", "{0:#,#}")})
        Me.xrLabel11.Dpi = 100.0!
        Me.xrLabel11.LocationFloat = New DevExpress.Utils.PointFloat(2.04188!, 25.00003!)
        Me.xrLabel11.Name = "xrLabel11"
        Me.xrLabel11.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel11.SizeF = New System.Drawing.SizeF(266.6667!, 23.00002!)
        Me.xrLabel11.StylePriority.UseBorders = False
        '
        'xrTableRow6
        '
        Me.xrTableRow6.Cells.AddRange(New DevExpress.XtraReports.UI.XRTableCell() {Me.xrTableCell6})
        Me.xrTableRow6.Dpi = 100.0!
        Me.xrTableRow6.Name = "xrTableRow6"
        Me.xrTableRow6.Weight = 1.0R
        '
        'xrTableCell6
        '
        Me.xrTableCell6.Controls.AddRange(New DevExpress.XtraReports.UI.XRControl() {Me.xrLabel8, Me.xrLabel13})
        Me.xrTableCell6.Dpi = 100.0!
        Me.xrTableCell6.Name = "xrTableCell6"
        Me.xrTableCell6.Weight = 1.0R
        '
        'xrLabel8
        '
        Me.xrLabel8.Borders = DevExpress.XtraPrinting.BorderSide.None
        Me.xrLabel8.Dpi = 100.0!
        Me.xrLabel8.LocationFloat = New DevExpress.Utils.PointFloat(1.750183!, 0.00003178914!)
        Me.xrLabel8.Name = "xrLabel8"
        Me.xrLabel8.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel8.SizeF = New System.Drawing.SizeF(116.5001!, 23.0!)
        Me.xrLabel8.StylePriority.UseBorders = False
        Me.xrLabel8.Text = "Bằng chữ (In words)"
        '
        'xrLabel13
        '
        Me.xrLabel13.Borders = DevExpress.XtraPrinting.BorderSide.None
        Me.xrLabel13.DataBindings.AddRange(New DevExpress.XtraReports.UI.XRBinding() {New DevExpress.XtraReports.UI.XRBinding("Text", Nothing, "rpt_B_SIL_TL_WD.AmountChar")})
        Me.xrLabel13.Dpi = 100.0!
        Me.xrLabel13.LocationFloat = New DevExpress.Utils.PointFloat(2.333705!, 23.00014!)
        Me.xrLabel13.Name = "xrLabel13"
        Me.xrLabel13.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel13.SizeF = New System.Drawing.SizeF(266.3749!, 22.99997!)
        Me.xrLabel13.StylePriority.UseBorders = False
        '
        'xrTable1
        '
        Me.xrTable1.Borders = CType((((DevExpress.XtraPrinting.BorderSide.Left Or DevExpress.XtraPrinting.BorderSide.Top) _
            Or DevExpress.XtraPrinting.BorderSide.Right) _
            Or DevExpress.XtraPrinting.BorderSide.Bottom), DevExpress.XtraPrinting.BorderSide)
        Me.xrTable1.Dpi = 100.0!
        Me.xrTable1.LocationFloat = New DevExpress.Utils.PointFloat(6.125005!, 133.5833!)
        Me.xrTable1.Name = "xrTable1"
        Me.xrTable1.Padding = New DevExpress.XtraPrinting.PaddingInfo(3, 0, 0, 0, 100.0!)
        Me.xrTable1.Rows.AddRange(New DevExpress.XtraReports.UI.XRTableRow() {Me.xrTableRow1, Me.xrTableRow3, Me.xrTableRow2, Me.xrTableRow4})
        Me.xrTable1.SizeF = New System.Drawing.SizeF(352.125!, 117.5833!)
        Me.xrTable1.StylePriority.UseBorders = False
        Me.xrTable1.StylePriority.UsePadding = False
        Me.xrTable1.StylePriority.UseTextAlignment = False
        Me.xrTable1.TextAlignment = DevExpress.XtraPrinting.TextAlignment.MiddleLeft
        '
        'xrTableRow1
        '
        Me.xrTableRow1.Cells.AddRange(New DevExpress.XtraReports.UI.XRTableCell() {Me.xrTableCell1})
        Me.xrTableRow1.Dpi = 100.0!
        Me.xrTableRow1.Name = "xrTableRow1"
        Me.xrTableRow1.Weight = 1.0R
        '
        'xrTableCell1
        '
        Me.xrTableCell1.Controls.AddRange(New DevExpress.XtraReports.UI.XRControl() {Me.xrLabel28, Me.xrLabel27})
        Me.xrTableCell1.Dpi = 100.0!
        Me.xrTableCell1.Name = "xrTableCell1"
        Me.xrTableCell1.Weight = 1.0R
        '
        'xrLabel28
        '
        Me.xrLabel28.Borders = DevExpress.XtraPrinting.BorderSide.None
        Me.xrLabel28.DataBindings.AddRange(New DevExpress.XtraReports.UI.XRBinding() {New DevExpress.XtraReports.UI.XRBinding("Text", Nothing, "rpt_B_SIL_TL_WD.CUST_ACC")})
        Me.xrLabel28.Dpi = 100.0!
        Me.xrLabel28.LocationFloat = New DevExpress.Utils.PointFloat(101.0417!, 2.000014!)
        Me.xrLabel28.Name = "xrLabel28"
        Me.xrLabel28.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 96.0!)
        Me.xrLabel28.SizeF = New System.Drawing.SizeF(211.3333!, 23.0!)
        Me.xrLabel28.StylePriority.UseBorders = False
        '
        'xrLabel27
        '
        Me.xrLabel27.Borders = DevExpress.XtraPrinting.BorderSide.None
        Me.xrLabel27.Dpi = 100.0!
        Me.xrLabel27.LocationFloat = New DevExpress.Utils.PointFloat(0.7500013!, 2.000014!)
        Me.xrLabel27.Name = "xrLabel27"
        Me.xrLabel27.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel27.SizeF = New System.Drawing.SizeF(100.0!, 23.0!)
        Me.xrLabel27.StylePriority.UseBorders = False
        Me.xrLabel27.Text = "Số TK (A/C No): "
        '
        'xrTableRow3
        '
        Me.xrTableRow3.Cells.AddRange(New DevExpress.XtraReports.UI.XRTableCell() {Me.xrTableCell3})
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
        Me.xrLabel30.DataBindings.AddRange(New DevExpress.XtraReports.UI.XRBinding() {New DevExpress.XtraReports.UI.XRBinding("Text", Nothing, "rpt_B_SIL_TL_WD.CFSNME")})
        Me.xrLabel30.Dpi = 100.0!
        Me.xrLabel30.LocationFloat = New DevExpress.Utils.PointFloat(122.4583!, 2.000014!)
        Me.xrLabel30.Name = "xrLabel30"
        Me.xrLabel30.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 96.0!)
        Me.xrLabel30.SizeF = New System.Drawing.SizeF(189.9167!, 23.00002!)
        Me.xrLabel30.StylePriority.UseBorders = False
        '
        'xrLabel29
        '
        Me.xrLabel29.Borders = DevExpress.XtraPrinting.BorderSide.None
        Me.xrLabel29.Dpi = 100.0!
        Me.xrLabel29.LocationFloat = New DevExpress.Utils.PointFloat(1.041667!, 2.000014!)
        Me.xrLabel29.Name = "xrLabel29"
        Me.xrLabel29.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel29.SizeF = New System.Drawing.SizeF(121.1249!, 23.0!)
        Me.xrLabel29.StylePriority.UseBorders = False
        Me.xrLabel29.Text = "Tên TK (A/C Name):"
        '
        'xrTableRow2
        '
        Me.xrTableRow2.Cells.AddRange(New DevExpress.XtraReports.UI.XRTableCell() {Me.xrTableCell2})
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
        Me.xrLabel32.DataBindings.AddRange(New DevExpress.XtraReports.UI.XRBinding() {New DevExpress.XtraReports.UI.XRBinding("Text", Nothing, "rpt_B_SIL_TL_WD.ADDRESS")})
        Me.xrLabel32.Dpi = 100.0!
        Me.xrLabel32.LocationFloat = New DevExpress.Utils.PointFloat(117.5417!, 1.999982!)
        Me.xrLabel32.Name = "xrLabel32"
        Me.xrLabel32.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 96.0!)
        Me.xrLabel32.SizeF = New System.Drawing.SizeF(194.8333!, 23.0!)
        Me.xrLabel32.StylePriority.UseBorders = False
        '
        'xrLabel31
        '
        Me.xrLabel31.Borders = DevExpress.XtraPrinting.BorderSide.None
        Me.xrLabel31.Dpi = 100.0!
        Me.xrLabel31.LocationFloat = New DevExpress.Utils.PointFloat(1.333332!, 1.999982!)
        Me.xrLabel31.Name = "xrLabel31"
        Me.xrLabel31.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel31.SizeF = New System.Drawing.SizeF(115.9167!, 23.0!)
        Me.xrLabel31.StylePriority.UseBorders = False
        Me.xrLabel31.Text = "Địa chỉ (Address):"
        '
        'xrTableRow4
        '
        Me.xrTableRow4.Cells.AddRange(New DevExpress.XtraReports.UI.XRTableCell() {Me.xrTableCell4})
        Me.xrTableRow4.Dpi = 100.0!
        Me.xrTableRow4.Name = "xrTableRow4"
        Me.xrTableRow4.Weight = 1.0R
        '
        'xrTableCell4
        '
        Me.xrTableCell4.Controls.AddRange(New DevExpress.XtraReports.UI.XRControl() {Me.xrLabel16, Me.xrLabel15})
        Me.xrTableCell4.Dpi = 100.0!
        Me.xrTableCell4.Name = "xrTableCell4"
        Me.xrTableCell4.Weight = 1.0R
        '
        'xrLabel16
        '
        Me.xrLabel16.Borders = DevExpress.XtraPrinting.BorderSide.None
        Me.xrLabel16.DataBindings.AddRange(New DevExpress.XtraReports.UI.XRBinding() {New DevExpress.XtraReports.UI.XRBinding("Text", Nothing, "rpt_B_SIL_TL_WD.BANKNAME")})
        Me.xrLabel16.Dpi = 100.0!
        Me.xrLabel16.LocationFloat = New DevExpress.Utils.PointFloat(90.04167!, 0!)
        Me.xrLabel16.Name = "xrLabel16"
        Me.xrLabel16.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel16.SizeF = New System.Drawing.SizeF(252.375!, 23.0!)
        Me.xrLabel16.StylePriority.UseBorders = False
        '
        'xrLabel15
        '
        Me.xrLabel15.Borders = DevExpress.XtraPrinting.BorderSide.None
        Me.xrLabel15.Dpi = 100.0!
        Me.xrLabel15.LocationFloat = New DevExpress.Utils.PointFloat(1.16663!, 0!)
        Me.xrLabel15.Name = "xrLabel15"
        Me.xrLabel15.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel15.SizeF = New System.Drawing.SizeF(86.37498!, 23.0!)
        Me.xrLabel15.StylePriority.UseBorders = False
        Me.xrLabel15.Text = "Tại ngân hàng"
        '
        'xrLabel7
        '
        Me.xrLabel7.DataBindings.AddRange(New DevExpress.XtraReports.UI.XRBinding() {New DevExpress.XtraReports.UI.XRBinding("Text", Nothing, "rpt_B_SIL_TL_WD.Value", "{0:#,#}")})
        Me.xrLabel7.Dpi = 100.0!
        Me.xrLabel7.LocationFloat = New DevExpress.Utils.PointFloat(521.4585!, 110.5833!)
        Me.xrLabel7.Name = "xrLabel7"
        Me.xrLabel7.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel7.SizeF = New System.Drawing.SizeF(276.6663!, 23.00002!)
        '
        'xrLabel6
        '
        Me.xrLabel6.Dpi = 100.0!
        Me.xrLabel6.LocationFloat = New DevExpress.Utils.PointFloat(394.7499!, 110.5833!)
        Me.xrLabel6.Name = "xrLabel6"
        Me.xrLabel6.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel6.SizeF = New System.Drawing.SizeF(116.2083!, 23.00001!)
        Me.xrLabel6.Text = "SỐ DƯ HIỆN TẠI"
        '
        'xrLabel5
        '
        Me.xrLabel5.Dpi = 100.0!
        Me.xrLabel5.LocationFloat = New DevExpress.Utils.PointFloat(227.0!, 110.5833!)
        Me.xrLabel5.Name = "xrLabel5"
        Me.xrLabel5.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel5.SizeF = New System.Drawing.SizeF(131.25!, 23.0!)
        Me.xrLabel5.Text = "Please Debit Account"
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
        Me.xrLabel1.Text = "CHỨNG TỪ GIAO DỊCH" & Global.Microsoft.VisualBasic.ChrW(13) & Global.Microsoft.VisualBasic.ChrW(10) & "GIẤY RÚT TIỀN - WITHDRAWAL SLIP"
        Me.xrLabel1.TextAlignment = DevExpress.XtraPrinting.TextAlignment.TopCenter
        '
        'xrLabel2
        '
        Me.xrLabel2.Dpi = 100.0!
        Me.xrLabel2.LocationFloat = New DevExpress.Utils.PointFloat(390.3333!, 57.83332!)
        Me.xrLabel2.Name = "xrLabel2"
        Me.xrLabel2.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel2.SizeF = New System.Drawing.SizeF(89.58334!, 23.0!)
        Me.xrLabel2.Text = "Ngày (Date)"
        '
        'xrLabel3
        '
        Me.xrLabel3.DataBindings.AddRange(New DevExpress.XtraReports.UI.XRBinding() {New DevExpress.XtraReports.UI.XRBinding("Text", Nothing, "rpt_B_SIL_TL_WD.CTDATE", "{0:dd/MM/yyyy}")})
        Me.xrLabel3.Dpi = 100.0!
        Me.xrLabel3.LocationFloat = New DevExpress.Utils.PointFloat(490.3333!, 57.83332!)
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
        storedProcQuery2.Name = "rpt_B_SIL_TL_WD"
        queryParameter2.Name = "@ID"
        queryParameter2.Type = GetType(DevExpress.DataAccess.Expression)
        queryParameter2.Value = New DevExpress.DataAccess.Expression("[Parameters.ID]", GetType(System.Guid))
        storedProcQuery2.Parameters.Add(queryParameter2)
        storedProcQuery2.StoredProcName = "rpt_B_SIL_TL_WD"
        Me.sqlDataSource2.Queries.AddRange(New DevExpress.DataAccess.Sql.SqlQuery() {storedProcQuery2})
        Me.sqlDataSource2.ResultSchemaSerializable = resources.GetString("sqlDataSource2.ResultSchemaSerializable")
        '
        'rptWithdraw
        '
        Me.Bands.AddRange(New DevExpress.XtraReports.UI.Band() {Me.Detail, Me.TopMargin, Me.BottomMargin, Me.PageFooter})
        Me.ComponentStorage.AddRange(New System.ComponentModel.IComponent() {Me.sqlDataSource1, Me.sqlDataSource2})
        Me.DataMember = "rpt_B_SIL_TL_WD"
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
        CType(Me.xrTable2, System.ComponentModel.ISupportInitialize).EndInit()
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