Public Class rptTRANSCTF
    Inherits DevExpress.XtraReports.UI.XtraReport

#Region " Designer generated code "

    Public Sub New()
        MyBase.New()

        'This call is required by the Designer.
        InitializeComponent()

        'Add any initialization after the InitializeComponent() call

    End Sub

    'XtraReport overrides dispose to clean up the component list.
    <System.Diagnostics.DebuggerNonUserCode()> _
    Protected Overrides Sub Dispose(ByVal disposing As Boolean)
        If disposing AndAlso components IsNot Nothing Then
            components.Dispose()
        End If
        MyBase.Dispose(disposing)
    End Sub

    Private WithEvents xrLabel1 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel9 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel5 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel2 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel3 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel4 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel6 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel7 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel8 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrCheckBox1 As DevExpress.XtraReports.UI.XRCheckBox
    Private WithEvents xrCheckBox2 As DevExpress.XtraReports.UI.XRCheckBox
    Private WithEvents xrLabel15 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel13 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel12 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel11 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel29 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel28 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel27 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel26 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel22 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel23 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel24 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel25 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel21 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel20 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel19 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel18 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel17 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel14 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel16 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel32 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel31 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel30 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel41 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel40 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel39 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel38 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel37 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel36 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel35 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel34 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel59 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel80 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel79 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel77 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel78 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel76 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel75 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel74 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel73 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel72 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel71 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel70 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel69 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel68 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel67 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel66 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel84 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel83 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel82 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel81 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrTable1 As DevExpress.XtraReports.UI.XRTable
    Private WithEvents xrTableRow1 As DevExpress.XtraReports.UI.XRTableRow
    Private WithEvents xrTableCell1 As DevExpress.XtraReports.UI.XRTableCell
    Private WithEvents xrTableCell3 As DevExpress.XtraReports.UI.XRTableCell
    Private WithEvents xrTable2 As DevExpress.XtraReports.UI.XRTable
    Private WithEvents xrTableRow2 As DevExpress.XtraReports.UI.XRTableRow
    Private WithEvents xrTableCell2 As DevExpress.XtraReports.UI.XRTableCell
    Private WithEvents xrTableCell4 As DevExpress.XtraReports.UI.XRTableCell
    Private WithEvents xrTable3 As DevExpress.XtraReports.UI.XRTable
    Private WithEvents xrTableRow3 As DevExpress.XtraReports.UI.XRTableRow
    Private WithEvents xrTableCell6 As DevExpress.XtraReports.UI.XRTableCell
    Private WithEvents xrLabel85 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel86 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel87 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel88 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel89 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrTable5 As DevExpress.XtraReports.UI.XRTable
    Private WithEvents xrTableRow5 As DevExpress.XtraReports.UI.XRTableRow
    Private WithEvents xrTableCell9 As DevExpress.XtraReports.UI.XRTableCell
    Private WithEvents xrTableCell10 As DevExpress.XtraReports.UI.XRTableCell
    Private WithEvents xrLabel46 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel47 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel48 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel49 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel50 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel51 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel52 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel53 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrTable4 As DevExpress.XtraReports.UI.XRTable
    Private WithEvents xrTableRow4 As DevExpress.XtraReports.UI.XRTableRow
    Private WithEvents xrTableCell7 As DevExpress.XtraReports.UI.XRTableCell
    Private WithEvents xrTableCell8 As DevExpress.XtraReports.UI.XRTableCell
    Private WithEvents xrLabel10 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel33 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel42 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel43 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel44 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel45 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrTableCell5 As DevExpress.XtraReports.UI.XRTableCell
    Private WithEvents xrTable6 As DevExpress.XtraReports.UI.XRTable
    Private WithEvents xrTableRow6 As DevExpress.XtraReports.UI.XRTableRow
    Private WithEvents xrTableCell11 As DevExpress.XtraReports.UI.XRTableCell
    Private WithEvents xrTableCell12 As DevExpress.XtraReports.UI.XRTableCell
    Private WithEvents xrLabel60 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrTable7 As DevExpress.XtraReports.UI.XRTable
    Private WithEvents xrTableRow7 As DevExpress.XtraReports.UI.XRTableRow
    Private WithEvents xrTableCell13 As DevExpress.XtraReports.UI.XRTableCell
    Private WithEvents xrTableCell14 As DevExpress.XtraReports.UI.XRTableCell
    Private WithEvents ID As DevExpress.XtraReports.Parameters.Parameter
    Private WithEvents sqlDataSource1 As DevExpress.DataAccess.Sql.SqlDataSource

    'Required by the Designer
    Private components As System.ComponentModel.IContainer

    'NOTE: The following procedure is required by the Designer
    'It can be modified using the Designer.  
    'Do not modify it using the code editor.
    <System.Diagnostics.DebuggerStepThrough()> _
    Private Sub InitializeComponent()
        Dim resourceFileName As String = "rptTRANSCTF.resx"
        Dim resources As System.Resources.ResourceManager = Global.Resources.rptTRANSCTF.ResourceManager
        Me.components = New System.ComponentModel.Container()
        Dim storedProcQuery1 As DevExpress.DataAccess.Sql.StoredProcQuery = New DevExpress.DataAccess.Sql.StoredProcQuery()
        Dim queryParameter1 As DevExpress.DataAccess.Sql.QueryParameter = New DevExpress.DataAccess.Sql.QueryParameter()
        Me.Detail = New DevExpress.XtraReports.UI.DetailBand()
        Me.xrTable7 = New DevExpress.XtraReports.UI.XRTable()
        Me.xrTableRow7 = New DevExpress.XtraReports.UI.XRTableRow()
        Me.xrTableCell13 = New DevExpress.XtraReports.UI.XRTableCell()
        Me.xrTableCell14 = New DevExpress.XtraReports.UI.XRTableCell()
        Me.xrLabel79 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel67 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel68 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel69 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel70 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel71 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel72 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel73 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel74 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel75 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel76 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel78 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel77 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel66 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel80 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrTable6 = New DevExpress.XtraReports.UI.XRTable()
        Me.xrTableRow6 = New DevExpress.XtraReports.UI.XRTableRow()
        Me.xrTableCell11 = New DevExpress.XtraReports.UI.XRTableCell()
        Me.xrTableCell12 = New DevExpress.XtraReports.UI.XRTableCell()
        Me.xrLabel60 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrTable5 = New DevExpress.XtraReports.UI.XRTable()
        Me.xrTableRow5 = New DevExpress.XtraReports.UI.XRTableRow()
        Me.xrTableCell9 = New DevExpress.XtraReports.UI.XRTableCell()
        Me.xrTableCell10 = New DevExpress.XtraReports.UI.XRTableCell()
        Me.xrLabel46 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel47 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel48 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel49 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel50 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel51 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel52 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel53 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrTable4 = New DevExpress.XtraReports.UI.XRTable()
        Me.xrTableRow4 = New DevExpress.XtraReports.UI.XRTableRow()
        Me.xrTableCell7 = New DevExpress.XtraReports.UI.XRTableCell()
        Me.xrTableCell8 = New DevExpress.XtraReports.UI.XRTableCell()
        Me.xrLabel10 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel33 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel42 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel43 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel44 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel45 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrTable3 = New DevExpress.XtraReports.UI.XRTable()
        Me.xrTableRow3 = New DevExpress.XtraReports.UI.XRTableRow()
        Me.xrTableCell5 = New DevExpress.XtraReports.UI.XRTableCell()
        Me.xrTableCell6 = New DevExpress.XtraReports.UI.XRTableCell()
        Me.xrLabel85 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel86 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel87 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel88 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel89 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel59 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrTable2 = New DevExpress.XtraReports.UI.XRTable()
        Me.xrTableRow2 = New DevExpress.XtraReports.UI.XRTableRow()
        Me.xrTableCell2 = New DevExpress.XtraReports.UI.XRTableCell()
        Me.xrTableCell4 = New DevExpress.XtraReports.UI.XRTableCell()
        Me.xrLabel36 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel35 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel34 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel37 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel38 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel39 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel40 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel41 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrTable1 = New DevExpress.XtraReports.UI.XRTable()
        Me.xrTableRow1 = New DevExpress.XtraReports.UI.XRTableRow()
        Me.xrTableCell1 = New DevExpress.XtraReports.UI.XRTableCell()
        Me.xrTableCell3 = New DevExpress.XtraReports.UI.XRTableCell()
        Me.xrLabel11 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel12 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel13 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel16 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel15 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel14 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel17 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel19 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel18 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel21 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel27 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel20 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel28 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel22 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel23 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel24 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel25 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel29 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel26 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel30 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel31 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel32 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel84 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel83 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel82 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel81 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel9 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel1 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel5 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel2 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel3 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel4 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel6 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel7 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel8 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrCheckBox1 = New DevExpress.XtraReports.UI.XRCheckBox()
        Me.xrCheckBox2 = New DevExpress.XtraReports.UI.XRCheckBox()
        Me.TopMargin = New DevExpress.XtraReports.UI.TopMarginBand()
        Me.BottomMargin = New DevExpress.XtraReports.UI.BottomMarginBand()
        Me.ID = New DevExpress.XtraReports.Parameters.Parameter()
        Me.sqlDataSource1 = New DevExpress.DataAccess.Sql.SqlDataSource(Me.components)
        CType(Me.xrTable7, System.ComponentModel.ISupportInitialize).BeginInit()
        CType(Me.xrTable6, System.ComponentModel.ISupportInitialize).BeginInit()
        CType(Me.xrTable5, System.ComponentModel.ISupportInitialize).BeginInit()
        CType(Me.xrTable4, System.ComponentModel.ISupportInitialize).BeginInit()
        CType(Me.xrTable3, System.ComponentModel.ISupportInitialize).BeginInit()
        CType(Me.xrTable2, System.ComponentModel.ISupportInitialize).BeginInit()
        CType(Me.xrTable1, System.ComponentModel.ISupportInitialize).BeginInit()
        CType(Me, System.ComponentModel.ISupportInitialize).BeginInit()
        '
        'Detail
        '
        Me.Detail.Controls.AddRange(New DevExpress.XtraReports.UI.XRControl() {Me.xrTable7, Me.xrTable6, Me.xrTable5, Me.xrTable4, Me.xrTable3, Me.xrTable2, Me.xrTable1, Me.xrLabel84, Me.xrLabel83, Me.xrLabel82, Me.xrLabel81, Me.xrLabel9, Me.xrLabel1, Me.xrLabel5, Me.xrLabel2, Me.xrLabel3, Me.xrLabel4, Me.xrLabel6, Me.xrLabel7, Me.xrLabel8, Me.xrCheckBox1, Me.xrCheckBox2})
        Me.Detail.Dpi = 100.0!
        Me.Detail.HeightF = 898.9583!
        Me.Detail.Name = "Detail"
        Me.Detail.Padding = New DevExpress.XtraPrinting.PaddingInfo(0, 0, 0, 0, 100.0!)
        Me.Detail.TextAlignment = DevExpress.XtraPrinting.TextAlignment.TopLeft
        '
        'xrTable7
        '
        Me.xrTable7.Borders = CType((((DevExpress.XtraPrinting.BorderSide.Left Or DevExpress.XtraPrinting.BorderSide.Top) _
            Or DevExpress.XtraPrinting.BorderSide.Right) _
            Or DevExpress.XtraPrinting.BorderSide.Bottom), DevExpress.XtraPrinting.BorderSide)
        Me.xrTable7.Dpi = 100.0!
        Me.xrTable7.LocationFloat = New DevExpress.Utils.PointFloat(0.8749962!, 605.5416!)
        Me.xrTable7.Name = "xrTable7"
        Me.xrTable7.Rows.AddRange(New DevExpress.XtraReports.UI.XRTableRow() {Me.xrTableRow7})
        Me.xrTable7.SizeF = New System.Drawing.SizeF(719.9999!, 143.7499!)
        Me.xrTable7.StylePriority.UseBorders = False
        '
        'xrTableRow7
        '
        Me.xrTableRow7.Cells.AddRange(New DevExpress.XtraReports.UI.XRTableCell() {Me.xrTableCell13, Me.xrTableCell14})
        Me.xrTableRow7.Dpi = 100.0!
        Me.xrTableRow7.Name = "xrTableRow7"
        Me.xrTableRow7.Weight = 1.0R
        '
        'xrTableCell13
        '
        Me.xrTableCell13.Dpi = 100.0!
        Me.xrTableCell13.Font = New System.Drawing.Font("Times New Roman", 9.75!, System.Drawing.FontStyle.Bold)
        Me.xrTableCell13.Multiline = True
        Me.xrTableCell13.Name = "xrTableCell13"
        Me.xrTableCell13.StylePriority.UseFont = False
        Me.xrTableCell13.StylePriority.UseTextAlignment = False
        Me.xrTableCell13.Text = "71(*)" & Global.Microsoft.VisualBasic.ChrW(13) & Global.Microsoft.VisualBasic.ChrW(10) & "Phí (Charge)"
        Me.xrTableCell13.TextAlignment = DevExpress.XtraPrinting.TextAlignment.MiddleCenter
        Me.xrTableCell13.Weight = 0.1229048170158409R
        '
        'xrTableCell14
        '
        Me.xrTableCell14.Controls.AddRange(New DevExpress.XtraReports.UI.XRControl() {Me.xrLabel79, Me.xrLabel67, Me.xrLabel68, Me.xrLabel69, Me.xrLabel70, Me.xrLabel71, Me.xrLabel72, Me.xrLabel73, Me.xrLabel74, Me.xrLabel75, Me.xrLabel76, Me.xrLabel78, Me.xrLabel77, Me.xrLabel66, Me.xrLabel80})
        Me.xrTableCell14.Dpi = 100.0!
        Me.xrTableCell14.Name = "xrTableCell14"
        Me.xrTableCell14.Weight = 1.0072544016591489R
        '
        'xrLabel79
        '
        Me.xrLabel79.Borders = DevExpress.XtraPrinting.BorderSide.None
        Me.xrLabel79.Dpi = 100.0!
        Me.xrLabel79.LocationFloat = New DevExpress.Utils.PointFloat(374.1996!, 34.41645!)
        Me.xrLabel79.Name = "xrLabel79"
        Me.xrLabel79.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel79.SizeF = New System.Drawing.SizeF(188.542!, 23.00006!)
        Me.xrLabel79.StylePriority.UseBorders = False
        Me.xrLabel79.Text = "..................................................."
        '
        'xrLabel67
        '
        Me.xrLabel67.Borders = DevExpress.XtraPrinting.BorderSide.None
        Me.xrLabel67.Dpi = 100.0!
        Me.xrLabel67.LocationFloat = New DevExpress.Utils.PointFloat(6.241354!, 46.91658!)
        Me.xrLabel67.Multiline = True
        Me.xrLabel67.Name = "xrLabel67"
        Me.xrLabel67.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel67.SizeF = New System.Drawing.SizeF(223.6669!, 34.45831!)
        Me.xrLabel67.StylePriority.UseBorders = False
        Me.xrLabel67.Text = "Phí do người hưởng chịu" & Global.Microsoft.VisualBasic.ChrW(13) & Global.Microsoft.VisualBasic.ChrW(10) & "All charges tobe borne by benificiary"
        '
        'xrLabel68
        '
        Me.xrLabel68.Borders = DevExpress.XtraPrinting.BorderSide.None
        Me.xrLabel68.Dpi = 100.0!
        Me.xrLabel68.LocationFloat = New DevExpress.Utils.PointFloat(6.241354!, 81.37493!)
        Me.xrLabel68.Multiline = True
        Me.xrLabel68.Name = "xrLabel68"
        Me.xrLabel68.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel68.SizeF = New System.Drawing.SizeF(223.6669!, 34.45831!)
        Me.xrLabel68.StylePriority.UseBorders = False
        Me.xrLabel68.Text = "Phí chia sẻ 2 bên" & Global.Microsoft.VisualBasic.ChrW(13) & Global.Microsoft.VisualBasic.ChrW(10) & "Charge tobe shared"
        '
        'xrLabel69
        '
        Me.xrLabel69.Borders = DevExpress.XtraPrinting.BorderSide.None
        Me.xrLabel69.Dpi = 100.0!
        Me.xrLabel69.LocationFloat = New DevExpress.Utils.PointFloat(232.8667!, 11.41656!)
        Me.xrLabel69.Name = "xrLabel69"
        Me.xrLabel69.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel69.SizeF = New System.Drawing.SizeF(37.66656!, 35.5!)
        Me.xrLabel69.StylePriority.UseBorders = False
        Me.xrLabel69.StylePriority.UseTextAlignment = False
        Me.xrLabel69.Text = "OUR"
        Me.xrLabel69.TextAlignment = DevExpress.XtraPrinting.TextAlignment.MiddleCenter
        '
        'xrLabel70
        '
        Me.xrLabel70.Borders = DevExpress.XtraPrinting.BorderSide.None
        Me.xrLabel70.Dpi = 100.0!
        Me.xrLabel70.LocationFloat = New DevExpress.Utils.PointFloat(232.7833!, 46.91658!)
        Me.xrLabel70.Name = "xrLabel70"
        Me.xrLabel70.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel70.SizeF = New System.Drawing.SizeF(37.66656!, 35.5!)
        Me.xrLabel70.StylePriority.UseBorders = False
        Me.xrLabel70.StylePriority.UseTextAlignment = False
        Me.xrLabel70.Text = "BEN"
        Me.xrLabel70.TextAlignment = DevExpress.XtraPrinting.TextAlignment.MiddleCenter
        '
        'xrLabel71
        '
        Me.xrLabel71.Borders = DevExpress.XtraPrinting.BorderSide.None
        Me.xrLabel71.Dpi = 100.0!
        Me.xrLabel71.LocationFloat = New DevExpress.Utils.PointFloat(232.8667!, 82.4166!)
        Me.xrLabel71.Name = "xrLabel71"
        Me.xrLabel71.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel71.SizeF = New System.Drawing.SizeF(37.66656!, 35.5!)
        Me.xrLabel71.StylePriority.UseBorders = False
        Me.xrLabel71.StylePriority.UseTextAlignment = False
        Me.xrLabel71.Text = "SHA"
        Me.xrLabel71.TextAlignment = DevExpress.XtraPrinting.TextAlignment.MiddleCenter
        '
        'xrLabel72
        '
        Me.xrLabel72.Borders = CType((((DevExpress.XtraPrinting.BorderSide.Left Or DevExpress.XtraPrinting.BorderSide.Top) _
            Or DevExpress.XtraPrinting.BorderSide.Right) _
            Or DevExpress.XtraPrinting.BorderSide.Bottom), DevExpress.XtraPrinting.BorderSide)
        Me.xrLabel72.Dpi = 100.0!
        Me.xrLabel72.LocationFloat = New DevExpress.Utils.PointFloat(288.7412!, 23.91656!)
        Me.xrLabel72.Name = "xrLabel72"
        Me.xrLabel72.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel72.SizeF = New System.Drawing.SizeF(43.75!, 23.0!)
        Me.xrLabel72.StylePriority.UseBorders = False
        '
        'xrLabel73
        '
        Me.xrLabel73.Borders = CType((((DevExpress.XtraPrinting.BorderSide.Left Or DevExpress.XtraPrinting.BorderSide.Top) _
            Or DevExpress.XtraPrinting.BorderSide.Right) _
            Or DevExpress.XtraPrinting.BorderSide.Bottom), DevExpress.XtraPrinting.BorderSide)
        Me.xrLabel73.Dpi = 100.0!
        Me.xrLabel73.LocationFloat = New DevExpress.Utils.PointFloat(288.95!, 58.37491!)
        Me.xrLabel73.Name = "xrLabel73"
        Me.xrLabel73.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel73.SizeF = New System.Drawing.SizeF(43.75!, 23.0!)
        Me.xrLabel73.StylePriority.UseBorders = False
        '
        'xrLabel74
        '
        Me.xrLabel74.Borders = CType((((DevExpress.XtraPrinting.BorderSide.Left Or DevExpress.XtraPrinting.BorderSide.Top) _
            Or DevExpress.XtraPrinting.BorderSide.Right) _
            Or DevExpress.XtraPrinting.BorderSide.Bottom), DevExpress.XtraPrinting.BorderSide)
        Me.xrLabel74.Dpi = 100.0!
        Me.xrLabel74.LocationFloat = New DevExpress.Utils.PointFloat(288.95!, 92.83327!)
        Me.xrLabel74.Name = "xrLabel74"
        Me.xrLabel74.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel74.SizeF = New System.Drawing.SizeF(43.75!, 23.0!)
        Me.xrLabel74.StylePriority.UseBorders = False
        '
        'xrLabel75
        '
        Me.xrLabel75.Borders = DevExpress.XtraPrinting.BorderSide.None
        Me.xrLabel75.Dpi = 100.0!
        Me.xrLabel75.LocationFloat = New DevExpress.Utils.PointFloat(373.2831!, 11.4165!)
        Me.xrLabel75.Name = "xrLabel75"
        Me.xrLabel75.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel75.SizeF = New System.Drawing.SizeF(189.4584!, 23.0!)
        Me.xrLabel75.StylePriority.UseBorders = False
        Me.xrLabel75.Text = "Phí trích từ TK số (Debit A/c No)"
        '
        'xrLabel76
        '
        Me.xrLabel76.Borders = DevExpress.XtraPrinting.BorderSide.None
        Me.xrLabel76.Dpi = 100.0!
        Me.xrLabel76.LocationFloat = New DevExpress.Utils.PointFloat(373.2831!, 69.83324!)
        Me.xrLabel76.Name = "xrLabel76"
        Me.xrLabel76.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel76.SizeF = New System.Drawing.SizeF(189.4584!, 23.0!)
        Me.xrLabel76.StylePriority.UseBorders = False
        Me.xrLabel76.Text = "Phí nộp tiền mặt (Cash)"
        '
        'xrLabel78
        '
        Me.xrLabel78.Borders = CType((((DevExpress.XtraPrinting.BorderSide.Left Or DevExpress.XtraPrinting.BorderSide.Top) _
            Or DevExpress.XtraPrinting.BorderSide.Right) _
            Or DevExpress.XtraPrinting.BorderSide.Bottom), DevExpress.XtraPrinting.BorderSide)
        Me.xrLabel78.Dpi = 100.0!
        Me.xrLabel78.LocationFloat = New DevExpress.Utils.PointFloat(575.5336!, 23.91656!)
        Me.xrLabel78.Name = "xrLabel78"
        Me.xrLabel78.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel78.SizeF = New System.Drawing.SizeF(43.75!, 23.0!)
        Me.xrLabel78.StylePriority.UseBorders = False
        '
        'xrLabel77
        '
        Me.xrLabel77.Borders = CType((((DevExpress.XtraPrinting.BorderSide.Left Or DevExpress.XtraPrinting.BorderSide.Top) _
            Or DevExpress.XtraPrinting.BorderSide.Right) _
            Or DevExpress.XtraPrinting.BorderSide.Bottom), DevExpress.XtraPrinting.BorderSide)
        Me.xrLabel77.Dpi = 100.0!
        Me.xrLabel77.LocationFloat = New DevExpress.Utils.PointFloat(575.5336!, 81.37493!)
        Me.xrLabel77.Name = "xrLabel77"
        Me.xrLabel77.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel77.SizeF = New System.Drawing.SizeF(43.75!, 23.0!)
        Me.xrLabel77.StylePriority.UseBorders = False
        '
        'xrLabel66
        '
        Me.xrLabel66.Borders = DevExpress.XtraPrinting.BorderSide.None
        Me.xrLabel66.Dpi = 100.0!
        Me.xrLabel66.LocationFloat = New DevExpress.Utils.PointFloat(6.158034!, 11.41656!)
        Me.xrLabel66.Multiline = True
        Me.xrLabel66.Name = "xrLabel66"
        Me.xrLabel66.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel66.SizeF = New System.Drawing.SizeF(223.7503!, 35.5!)
        Me.xrLabel66.StylePriority.UseBorders = False
        Me.xrLabel66.Text = "Phí do người chuyển chịu tiền" & Global.Microsoft.VisualBasic.ChrW(13) & Global.Microsoft.VisualBasic.ChrW(10) & "All charges tobe borne by remitter"
        '
        'xrLabel80
        '
        Me.xrLabel80.Borders = DevExpress.XtraPrinting.BorderSide.None
        Me.xrLabel80.Dpi = 100.0!
        Me.xrLabel80.LocationFloat = New DevExpress.Utils.PointFloat(374.1996!, 94.91647!)
        Me.xrLabel80.Name = "xrLabel80"
        Me.xrLabel80.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel80.SizeF = New System.Drawing.SizeF(188.542!, 23.00006!)
        Me.xrLabel80.StylePriority.UseBorders = False
        Me.xrLabel80.Text = "................................................."
        '
        'xrTable6
        '
        Me.xrTable6.Borders = CType((((DevExpress.XtraPrinting.BorderSide.Left Or DevExpress.XtraPrinting.BorderSide.Top) _
            Or DevExpress.XtraPrinting.BorderSide.Right) _
            Or DevExpress.XtraPrinting.BorderSide.Bottom), DevExpress.XtraPrinting.BorderSide)
        Me.xrTable6.Dpi = 100.0!
        Me.xrTable6.LocationFloat = New DevExpress.Utils.PointFloat(0.6250064!, 547.2083!)
        Me.xrTable6.Name = "xrTable6"
        Me.xrTable6.Rows.AddRange(New DevExpress.XtraReports.UI.XRTableRow() {Me.xrTableRow6})
        Me.xrTable6.SizeF = New System.Drawing.SizeF(720.0!, 58.33331!)
        Me.xrTable6.StylePriority.UseBorders = False
        '
        'xrTableRow6
        '
        Me.xrTableRow6.Cells.AddRange(New DevExpress.XtraReports.UI.XRTableCell() {Me.xrTableCell11, Me.xrTableCell12})
        Me.xrTableRow6.Dpi = 100.0!
        Me.xrTableRow6.Name = "xrTableRow6"
        Me.xrTableRow6.Weight = 1.0R
        '
        'xrTableCell11
        '
        Me.xrTableCell11.Dpi = 100.0!
        Me.xrTableCell11.Font = New System.Drawing.Font("Times New Roman", 9.75!, System.Drawing.FontStyle.Bold)
        Me.xrTableCell11.Multiline = True
        Me.xrTableCell11.Name = "xrTableCell11"
        Me.xrTableCell11.StylePriority.UseFont = False
        Me.xrTableCell11.StylePriority.UseTextAlignment = False
        Me.xrTableCell11.Text = "70 (*)" & Global.Microsoft.VisualBasic.ChrW(13) & Global.Microsoft.VisualBasic.ChrW(10) & "Nội dung"
        Me.xrTableCell11.TextAlignment = DevExpress.XtraPrinting.TextAlignment.MiddleCenter
        Me.xrTableCell11.Weight = 0.1229048170158409R
        '
        'xrTableCell12
        '
        Me.xrTableCell12.Controls.AddRange(New DevExpress.XtraReports.UI.XRControl() {Me.xrLabel60})
        Me.xrTableCell12.Dpi = 100.0!
        Me.xrTableCell12.Name = "xrTableCell12"
        Me.xrTableCell12.Weight = 1.0072544016591489R
        '
        'xrLabel60
        '
        Me.xrLabel60.Borders = DevExpress.XtraPrinting.BorderSide.None
        Me.xrLabel60.DataBindings.AddRange(New DevExpress.XtraReports.UI.XRBinding() {New DevExpress.XtraReports.UI.XRBinding("Text", Nothing, "B_SIL_SV_TRANSC_TRF_GetByID2.TRANSTF_DESCIPTION")})
        Me.xrLabel60.Dpi = 100.0!
        Me.xrLabel60.LocationFloat = New DevExpress.Utils.PointFloat(11.24125!, 9.999974!)
        Me.xrLabel60.Name = "xrLabel60"
        Me.xrLabel60.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel60.SizeF = New System.Drawing.SizeF(614.7094!, 38.33332!)
        Me.xrLabel60.StylePriority.UseBorders = False
        '
        'xrTable5
        '
        Me.xrTable5.Borders = CType((((DevExpress.XtraPrinting.BorderSide.Left Or DevExpress.XtraPrinting.BorderSide.Top) _
            Or DevExpress.XtraPrinting.BorderSide.Right) _
            Or DevExpress.XtraPrinting.BorderSide.Bottom), DevExpress.XtraPrinting.BorderSide)
        Me.xrTable5.Dpi = 100.0!
        Me.xrTable5.LocationFloat = New DevExpress.Utils.PointFloat(0.6250064!, 488.8749!)
        Me.xrTable5.Name = "xrTable5"
        Me.xrTable5.Rows.AddRange(New DevExpress.XtraReports.UI.XRTableRow() {Me.xrTableRow5})
        Me.xrTable5.SizeF = New System.Drawing.SizeF(720.0!, 58.33331!)
        Me.xrTable5.StylePriority.UseBorders = False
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
        Me.xrTableCell9.Dpi = 100.0!
        Me.xrTableCell9.Font = New System.Drawing.Font("Times New Roman", 9.75!, System.Drawing.FontStyle.Bold)
        Me.xrTableCell9.Multiline = True
        Me.xrTableCell9.Name = "xrTableCell9"
        Me.xrTableCell9.StylePriority.UseFont = False
        Me.xrTableCell9.StylePriority.UseTextAlignment = False
        Me.xrTableCell9.Text = "59 (*)" & Global.Microsoft.VisualBasic.ChrW(13) & Global.Microsoft.VisualBasic.ChrW(10) & "Người hưởng"
        Me.xrTableCell9.TextAlignment = DevExpress.XtraPrinting.TextAlignment.MiddleCenter
        Me.xrTableCell9.Weight = 0.1229048170158409R
        '
        'xrTableCell10
        '
        Me.xrTableCell10.Controls.AddRange(New DevExpress.XtraReports.UI.XRControl() {Me.xrLabel46, Me.xrLabel47, Me.xrLabel48, Me.xrLabel49, Me.xrLabel50, Me.xrLabel51, Me.xrLabel52, Me.xrLabel53})
        Me.xrTableCell10.Dpi = 100.0!
        Me.xrTableCell10.Name = "xrTableCell10"
        Me.xrTableCell10.Weight = 1.0072544016591489R
        '
        'xrLabel46
        '
        Me.xrLabel46.Borders = DevExpress.XtraPrinting.BorderSide.None
        Me.xrLabel46.Dpi = 100.0!
        Me.xrLabel46.LocationFloat = New DevExpress.Utils.PointFloat(317.7081!, 2.0!)
        Me.xrLabel46.Name = "xrLabel46"
        Me.xrLabel46.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel46.SizeF = New System.Drawing.SizeF(172.7508!, 22.99998!)
        Me.xrLabel46.StylePriority.UseBorders = False
        Me.xrLabel46.Text = "Số CMT/Hộ chiếu (ID/PP No)"
        '
        'xrLabel47
        '
        Me.xrLabel47.Borders = DevExpress.XtraPrinting.BorderSide.None
        Me.xrLabel47.DataBindings.AddRange(New DevExpress.XtraReports.UI.XRBinding() {New DevExpress.XtraReports.UI.XRBinding("Text", Nothing, "B_SIL_SV_TRANSC_TRF_GetByID2.CF2_CFSNME")})
        Me.xrLabel47.Dpi = 100.0!
        Me.xrLabel47.LocationFloat = New DevExpress.Utils.PointFloat(100.6253!, 2.0!)
        Me.xrLabel47.Name = "xrLabel47"
        Me.xrLabel47.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel47.SizeF = New System.Drawing.SizeF(210.4166!, 23.0!)
        Me.xrLabel47.StylePriority.UseBorders = False
        '
        'xrLabel48
        '
        Me.xrLabel48.Borders = DevExpress.XtraPrinting.BorderSide.None
        Me.xrLabel48.Dpi = 100.0!
        Me.xrLabel48.LocationFloat = New DevExpress.Utils.PointFloat(0!, 2.0!)
        Me.xrLabel48.Name = "xrLabel48"
        Me.xrLabel48.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel48.SizeF = New System.Drawing.SizeF(100.0!, 22.99997!)
        Me.xrLabel48.StylePriority.UseBorders = False
        Me.xrLabel48.Text = "Tên (Full name)"
        '
        'xrLabel49
        '
        Me.xrLabel49.Borders = DevExpress.XtraPrinting.BorderSide.None
        Me.xrLabel49.DataBindings.AddRange(New DevExpress.XtraReports.UI.XRBinding() {New DevExpress.XtraReports.UI.XRBinding("Text", Nothing, "B_SIL_SV_TRANSC_TRF_GetByID2.CF2_DOCID")})
        Me.xrLabel49.Dpi = 100.0!
        Me.xrLabel49.LocationFloat = New DevExpress.Utils.PointFloat(491.5421!, 2.0!)
        Me.xrLabel49.Name = "xrLabel49"
        Me.xrLabel49.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel49.SizeF = New System.Drawing.SizeF(137.0418!, 22.99998!)
        Me.xrLabel49.StylePriority.UseBorders = False
        '
        'xrLabel50
        '
        Me.xrLabel50.Borders = DevExpress.XtraPrinting.BorderSide.None
        Me.xrLabel50.Dpi = 100.0!
        Me.xrLabel50.LocationFloat = New DevExpress.Utils.PointFloat(0.0002861023!, 33.00002!)
        Me.xrLabel50.Name = "xrLabel50"
        Me.xrLabel50.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel50.SizeF = New System.Drawing.SizeF(110.2501!, 22.99999!)
        Me.xrLabel50.StylePriority.UseBorders = False
        Me.xrLabel50.Text = "Địa chỉ (Address)"
        '
        'xrLabel51
        '
        Me.xrLabel51.Borders = DevExpress.XtraPrinting.BorderSide.None
        Me.xrLabel51.DataBindings.AddRange(New DevExpress.XtraReports.UI.XRBinding() {New DevExpress.XtraReports.UI.XRBinding("Text", Nothing, "B_SIL_SV_TRANSC_TRF_GetByID2.CF2_ADDRESS")})
        Me.xrLabel51.Dpi = 100.0!
        Me.xrLabel51.LocationFloat = New DevExpress.Utils.PointFloat(111.0!, 33.00002!)
        Me.xrLabel51.Name = "xrLabel51"
        Me.xrLabel51.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel51.SizeF = New System.Drawing.SizeF(201.7915!, 23.0!)
        Me.xrLabel51.StylePriority.UseBorders = False
        '
        'xrLabel52
        '
        Me.xrLabel52.Borders = DevExpress.XtraPrinting.BorderSide.None
        Me.xrLabel52.Dpi = 100.0!
        Me.xrLabel52.LocationFloat = New DevExpress.Utils.PointFloat(317.7081!, 33.00002!)
        Me.xrLabel52.Name = "xrLabel52"
        Me.xrLabel52.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel52.SizeF = New System.Drawing.SizeF(109.1248!, 23.0!)
        Me.xrLabel52.StylePriority.UseBorders = False
        Me.xrLabel52.StylePriority.UseTextAlignment = False
        Me.xrLabel52.Text = "Điện thoại (Phone)"
        Me.xrLabel52.TextAlignment = DevExpress.XtraPrinting.TextAlignment.MiddleLeft
        '
        'xrLabel53
        '
        Me.xrLabel53.Borders = DevExpress.XtraPrinting.BorderSide.None
        Me.xrLabel53.DataBindings.AddRange(New DevExpress.XtraReports.UI.XRBinding() {New DevExpress.XtraReports.UI.XRBinding("Text", Nothing, "B_SIL_SV_TRANSC_TRF_GetByID2.CF2_CONTACT_TELEPHONE")})
        Me.xrLabel53.Dpi = 100.0!
        Me.xrLabel53.LocationFloat = New DevExpress.Utils.PointFloat(426.8329!, 33.00002!)
        Me.xrLabel53.Name = "xrLabel53"
        Me.xrLabel53.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel53.SizeF = New System.Drawing.SizeF(201.9175!, 23.0!)
        Me.xrLabel53.StylePriority.UseBorders = False
        '
        'xrTable4
        '
        Me.xrTable4.Borders = CType((((DevExpress.XtraPrinting.BorderSide.Left Or DevExpress.XtraPrinting.BorderSide.Top) _
            Or DevExpress.XtraPrinting.BorderSide.Right) _
            Or DevExpress.XtraPrinting.BorderSide.Bottom), DevExpress.XtraPrinting.BorderSide)
        Me.xrTable4.Dpi = 100.0!
        Me.xrTable4.LocationFloat = New DevExpress.Utils.PointFloat(0.6250064!, 430.5416!)
        Me.xrTable4.Name = "xrTable4"
        Me.xrTable4.Rows.AddRange(New DevExpress.XtraReports.UI.XRTableRow() {Me.xrTableRow4})
        Me.xrTable4.SizeF = New System.Drawing.SizeF(720.0!, 58.33331!)
        Me.xrTable4.StylePriority.UseBorders = False
        '
        'xrTableRow4
        '
        Me.xrTableRow4.Cells.AddRange(New DevExpress.XtraReports.UI.XRTableCell() {Me.xrTableCell7, Me.xrTableCell8})
        Me.xrTableRow4.Dpi = 100.0!
        Me.xrTableRow4.Name = "xrTableRow4"
        Me.xrTableRow4.Weight = 1.0R
        '
        'xrTableCell7
        '
        Me.xrTableCell7.Dpi = 100.0!
        Me.xrTableCell7.Font = New System.Drawing.Font("Times New Roman", 9.75!, System.Drawing.FontStyle.Bold)
        Me.xrTableCell7.Multiline = True
        Me.xrTableCell7.Name = "xrTableCell7"
        Me.xrTableCell7.StylePriority.UseFont = False
        Me.xrTableCell7.StylePriority.UseTextAlignment = False
        Me.xrTableCell7.Text = "57a (*)" & Global.Microsoft.VisualBasic.ChrW(13) & Global.Microsoft.VisualBasic.ChrW(10) & "Ngân hàng người hưởng"
        Me.xrTableCell7.TextAlignment = DevExpress.XtraPrinting.TextAlignment.MiddleCenter
        Me.xrTableCell7.Weight = 0.1229048170158409R
        '
        'xrTableCell8
        '
        Me.xrTableCell8.Controls.AddRange(New DevExpress.XtraReports.UI.XRControl() {Me.xrLabel10, Me.xrLabel33, Me.xrLabel42, Me.xrLabel43, Me.xrLabel44, Me.xrLabel45})
        Me.xrTableCell8.Dpi = 100.0!
        Me.xrTableCell8.Name = "xrTableCell8"
        Me.xrTableCell8.Weight = 1.0072544016591489R
        '
        'xrLabel10
        '
        Me.xrLabel10.Borders = DevExpress.XtraPrinting.BorderSide.None
        Me.xrLabel10.Dpi = 100.0!
        Me.xrLabel10.LocationFloat = New DevExpress.Utils.PointFloat(102.0!, 2.0!)
        Me.xrLabel10.Name = "xrLabel10"
        Me.xrLabel10.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel10.SizeF = New System.Drawing.SizeF(210.4166!, 23.0!)
        Me.xrLabel10.StylePriority.UseBorders = False
        '
        'xrLabel33
        '
        Me.xrLabel33.Borders = DevExpress.XtraPrinting.BorderSide.None
        Me.xrLabel33.Dpi = 100.0!
        Me.xrLabel33.LocationFloat = New DevExpress.Utils.PointFloat(2.0!, 2.0!)
        Me.xrLabel33.Name = "xrLabel33"
        Me.xrLabel33.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel33.SizeF = New System.Drawing.SizeF(100.0!, 22.99997!)
        Me.xrLabel33.StylePriority.UseBorders = False
        Me.xrLabel33.Text = "Tên (Full name)"
        '
        'xrLabel42
        '
        Me.xrLabel42.Borders = DevExpress.XtraPrinting.BorderSide.None
        Me.xrLabel42.Dpi = 100.0!
        Me.xrLabel42.LocationFloat = New DevExpress.Utils.PointFloat(435.0!, 2.0!)
        Me.xrLabel42.Name = "xrLabel42"
        Me.xrLabel42.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel42.SizeF = New System.Drawing.SizeF(197.208!, 22.99995!)
        Me.xrLabel42.StylePriority.UseBorders = False
        '
        'xrLabel43
        '
        Me.xrLabel43.Borders = DevExpress.XtraPrinting.BorderSide.None
        Me.xrLabel43.Dpi = 100.0!
        Me.xrLabel43.LocationFloat = New DevExpress.Utils.PointFloat(0.0002975464!, 33.00002!)
        Me.xrLabel43.Name = "xrLabel43"
        Me.xrLabel43.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel43.SizeF = New System.Drawing.SizeF(110.2501!, 22.99999!)
        Me.xrLabel43.StylePriority.UseBorders = False
        Me.xrLabel43.Text = "Địa chỉ (Address)"
        '
        'xrLabel44
        '
        Me.xrLabel44.Borders = DevExpress.XtraPrinting.BorderSide.None
        Me.xrLabel44.Dpi = 100.0!
        Me.xrLabel44.LocationFloat = New DevExpress.Utils.PointFloat(120.7413!, 33.00002!)
        Me.xrLabel44.Name = "xrLabel44"
        Me.xrLabel44.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel44.SizeF = New System.Drawing.SizeF(517.3253!, 23.00002!)
        Me.xrLabel44.StylePriority.UseBorders = False
        '
        'xrLabel45
        '
        Me.xrLabel45.Borders = DevExpress.XtraPrinting.BorderSide.None
        Me.xrLabel45.Dpi = 100.0!
        Me.xrLabel45.LocationFloat = New DevExpress.Utils.PointFloat(314.0!, 2.0!)
        Me.xrLabel45.Name = "xrLabel45"
        Me.xrLabel45.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel45.SizeF = New System.Drawing.SizeF(120.834!, 23.0!)
        Me.xrLabel45.StylePriority.UseBorders = False
        Me.xrLabel45.StylePriority.UseTextAlignment = False
        Me.xrLabel45.Text = "Mã NH (Bank code)"
        Me.xrLabel45.TextAlignment = DevExpress.XtraPrinting.TextAlignment.MiddleLeft
        '
        'xrTable3
        '
        Me.xrTable3.Borders = CType((((DevExpress.XtraPrinting.BorderSide.Left Or DevExpress.XtraPrinting.BorderSide.Top) _
            Or DevExpress.XtraPrinting.BorderSide.Right) _
            Or DevExpress.XtraPrinting.BorderSide.Bottom), DevExpress.XtraPrinting.BorderSide)
        Me.xrTable3.Dpi = 100.0!
        Me.xrTable3.LocationFloat = New DevExpress.Utils.PointFloat(0!, 372.2083!)
        Me.xrTable3.Name = "xrTable3"
        Me.xrTable3.Rows.AddRange(New DevExpress.XtraReports.UI.XRTableRow() {Me.xrTableRow3})
        Me.xrTable3.SizeF = New System.Drawing.SizeF(720.0!, 58.33331!)
        Me.xrTable3.StylePriority.UseBorders = False
        '
        'xrTableRow3
        '
        Me.xrTableRow3.Cells.AddRange(New DevExpress.XtraReports.UI.XRTableCell() {Me.xrTableCell5, Me.xrTableCell6})
        Me.xrTableRow3.Dpi = 100.0!
        Me.xrTableRow3.Name = "xrTableRow3"
        Me.xrTableRow3.Weight = 1.0R
        '
        'xrTableCell5
        '
        Me.xrTableCell5.Dpi = 100.0!
        Me.xrTableCell5.Font = New System.Drawing.Font("Times New Roman", 9.75!, System.Drawing.FontStyle.Bold)
        Me.xrTableCell5.Multiline = True
        Me.xrTableCell5.Name = "xrTableCell5"
        Me.xrTableCell5.StylePriority.UseFont = False
        Me.xrTableCell5.StylePriority.UseTextAlignment = False
        Me.xrTableCell5.Text = "56a (*)" & Global.Microsoft.VisualBasic.ChrW(13) & Global.Microsoft.VisualBasic.ChrW(10) & "Ngân hàng trung gian"
        Me.xrTableCell5.TextAlignment = DevExpress.XtraPrinting.TextAlignment.TopCenter
        Me.xrTableCell5.Weight = 0.1229048170158409R
        '
        'xrTableCell6
        '
        Me.xrTableCell6.Controls.AddRange(New DevExpress.XtraReports.UI.XRControl() {Me.xrLabel85, Me.xrLabel86, Me.xrLabel87, Me.xrLabel88, Me.xrLabel89, Me.xrLabel59})
        Me.xrTableCell6.Dpi = 100.0!
        Me.xrTableCell6.Name = "xrTableCell6"
        Me.xrTableCell6.Weight = 1.0072544016591489R
        '
        'xrLabel85
        '
        Me.xrLabel85.Borders = DevExpress.XtraPrinting.BorderSide.None
        Me.xrLabel85.Dpi = 100.0!
        Me.xrLabel85.LocationFloat = New DevExpress.Utils.PointFloat(102.0!, 10.00001!)
        Me.xrLabel85.Name = "xrLabel85"
        Me.xrLabel85.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel85.SizeF = New System.Drawing.SizeF(210.4166!, 23.0!)
        Me.xrLabel85.StylePriority.UseBorders = False
        '
        'xrLabel86
        '
        Me.xrLabel86.Borders = DevExpress.XtraPrinting.BorderSide.None
        Me.xrLabel86.Dpi = 100.0!
        Me.xrLabel86.LocationFloat = New DevExpress.Utils.PointFloat(0!, 10.00001!)
        Me.xrLabel86.Name = "xrLabel86"
        Me.xrLabel86.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel86.SizeF = New System.Drawing.SizeF(100.0!, 22.99997!)
        Me.xrLabel86.StylePriority.UseBorders = False
        Me.xrLabel86.Text = "Tên (Full name)"
        '
        'xrLabel87
        '
        Me.xrLabel87.Borders = DevExpress.XtraPrinting.BorderSide.None
        Me.xrLabel87.Dpi = 100.0!
        Me.xrLabel87.LocationFloat = New DevExpress.Utils.PointFloat(435.0!, 10.0001!)
        Me.xrLabel87.Name = "xrLabel87"
        Me.xrLabel87.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel87.SizeF = New System.Drawing.SizeF(197.208!, 22.99995!)
        Me.xrLabel87.StylePriority.UseBorders = False
        '
        'xrLabel88
        '
        Me.xrLabel88.Borders = DevExpress.XtraPrinting.BorderSide.None
        Me.xrLabel88.Dpi = 100.0!
        Me.xrLabel88.LocationFloat = New DevExpress.Utils.PointFloat(0.0002861023!, 33.00002!)
        Me.xrLabel88.Name = "xrLabel88"
        Me.xrLabel88.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel88.SizeF = New System.Drawing.SizeF(110.2501!, 22.99999!)
        Me.xrLabel88.StylePriority.UseBorders = False
        Me.xrLabel88.Text = "Địa chỉ (Address)"
        '
        'xrLabel89
        '
        Me.xrLabel89.Borders = DevExpress.XtraPrinting.BorderSide.None
        Me.xrLabel89.Dpi = 100.0!
        Me.xrLabel89.LocationFloat = New DevExpress.Utils.PointFloat(111.0!, 33.00002!)
        Me.xrLabel89.Name = "xrLabel89"
        Me.xrLabel89.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel89.SizeF = New System.Drawing.SizeF(517.3253!, 23.00002!)
        Me.xrLabel89.StylePriority.UseBorders = False
        '
        'xrLabel59
        '
        Me.xrLabel59.Borders = DevExpress.XtraPrinting.BorderSide.None
        Me.xrLabel59.Dpi = 100.0!
        Me.xrLabel59.LocationFloat = New DevExpress.Utils.PointFloat(314.0!, 9.999943!)
        Me.xrLabel59.Name = "xrLabel59"
        Me.xrLabel59.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel59.SizeF = New System.Drawing.SizeF(120.834!, 23.0!)
        Me.xrLabel59.StylePriority.UseBorders = False
        Me.xrLabel59.StylePriority.UseTextAlignment = False
        Me.xrLabel59.Text = "Mã NH (Bank code)"
        Me.xrLabel59.TextAlignment = DevExpress.XtraPrinting.TextAlignment.MiddleLeft
        '
        'xrTable2
        '
        Me.xrTable2.Borders = CType((((DevExpress.XtraPrinting.BorderSide.Left Or DevExpress.XtraPrinting.BorderSide.Top) _
            Or DevExpress.XtraPrinting.BorderSide.Right) _
            Or DevExpress.XtraPrinting.BorderSide.Bottom), DevExpress.XtraPrinting.BorderSide)
        Me.xrTable2.Dpi = 100.0!
        Me.xrTable2.LocationFloat = New DevExpress.Utils.PointFloat(0!, 313.875!)
        Me.xrTable2.Name = "xrTable2"
        Me.xrTable2.Rows.AddRange(New DevExpress.XtraReports.UI.XRTableRow() {Me.xrTableRow2})
        Me.xrTable2.SizeF = New System.Drawing.SizeF(720.0!, 58.33331!)
        Me.xrTable2.StylePriority.UseBorders = False
        '
        'xrTableRow2
        '
        Me.xrTableRow2.Cells.AddRange(New DevExpress.XtraReports.UI.XRTableCell() {Me.xrTableCell2, Me.xrTableCell4})
        Me.xrTableRow2.Dpi = 100.0!
        Me.xrTableRow2.Name = "xrTableRow2"
        Me.xrTableRow2.Weight = 1.0R
        '
        'xrTableCell2
        '
        Me.xrTableCell2.Dpi = 100.0!
        Me.xrTableCell2.Font = New System.Drawing.Font("Times New Roman", 9.75!, System.Drawing.FontStyle.Bold)
        Me.xrTableCell2.Multiline = True
        Me.xrTableCell2.Name = "xrTableCell2"
        Me.xrTableCell2.StylePriority.UseFont = False
        Me.xrTableCell2.StylePriority.UseTextAlignment = False
        Me.xrTableCell2.Text = "50 (*)" & Global.Microsoft.VisualBasic.ChrW(13) & Global.Microsoft.VisualBasic.ChrW(10) & "Người chuyển tiền"
        Me.xrTableCell2.TextAlignment = DevExpress.XtraPrinting.TextAlignment.TopCenter
        Me.xrTableCell2.Weight = 0.1229048170158409R
        '
        'xrTableCell4
        '
        Me.xrTableCell4.Controls.AddRange(New DevExpress.XtraReports.UI.XRControl() {Me.xrLabel36, Me.xrLabel35, Me.xrLabel34, Me.xrLabel37, Me.xrLabel38, Me.xrLabel39, Me.xrLabel40, Me.xrLabel41})
        Me.xrTableCell4.Dpi = 100.0!
        Me.xrTableCell4.Name = "xrTableCell4"
        Me.xrTableCell4.Weight = 1.0072544016591489R
        '
        'xrLabel36
        '
        Me.xrLabel36.Borders = DevExpress.XtraPrinting.BorderSide.None
        Me.xrLabel36.Dpi = 100.0!
        Me.xrLabel36.LocationFloat = New DevExpress.Utils.PointFloat(317.7081!, 10.00001!)
        Me.xrLabel36.Name = "xrLabel36"
        Me.xrLabel36.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel36.SizeF = New System.Drawing.SizeF(172.7508!, 22.99998!)
        Me.xrLabel36.StylePriority.UseBorders = False
        Me.xrLabel36.Text = "Số CMT/Hộ chiếu (ID/PP No)"
        '
        'xrLabel35
        '
        Me.xrLabel35.Borders = DevExpress.XtraPrinting.BorderSide.None
        Me.xrLabel35.DataBindings.AddRange(New DevExpress.XtraReports.UI.XRBinding() {New DevExpress.XtraReports.UI.XRBinding("Text", Nothing, "B_SIL_SV_TRANSC_TRF_GetByID2.CF1_CFSNME")})
        Me.xrLabel35.Dpi = 100.0!
        Me.xrLabel35.LocationFloat = New DevExpress.Utils.PointFloat(100.6253!, 10.00001!)
        Me.xrLabel35.Name = "xrLabel35"
        Me.xrLabel35.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel35.SizeF = New System.Drawing.SizeF(210.4166!, 23.0!)
        Me.xrLabel35.StylePriority.UseBorders = False
        '
        'xrLabel34
        '
        Me.xrLabel34.Borders = DevExpress.XtraPrinting.BorderSide.None
        Me.xrLabel34.Dpi = 100.0!
        Me.xrLabel34.LocationFloat = New DevExpress.Utils.PointFloat(0!, 10.00001!)
        Me.xrLabel34.Name = "xrLabel34"
        Me.xrLabel34.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel34.SizeF = New System.Drawing.SizeF(100.0!, 22.99997!)
        Me.xrLabel34.StylePriority.UseBorders = False
        Me.xrLabel34.Text = "Tên (Full name)"
        '
        'xrLabel37
        '
        Me.xrLabel37.Borders = DevExpress.XtraPrinting.BorderSide.None
        Me.xrLabel37.DataBindings.AddRange(New DevExpress.XtraReports.UI.XRBinding() {New DevExpress.XtraReports.UI.XRBinding("Text", Nothing, "B_SIL_SV_TRANSC_TRF_GetByID2.CF1_DOCID")})
        Me.xrLabel37.Dpi = 100.0!
        Me.xrLabel37.LocationFloat = New DevExpress.Utils.PointFloat(491.5421!, 10.0001!)
        Me.xrLabel37.Name = "xrLabel37"
        Me.xrLabel37.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel37.SizeF = New System.Drawing.SizeF(137.0418!, 22.99998!)
        Me.xrLabel37.StylePriority.UseBorders = False
        '
        'xrLabel38
        '
        Me.xrLabel38.Borders = DevExpress.XtraPrinting.BorderSide.None
        Me.xrLabel38.Dpi = 100.0!
        Me.xrLabel38.LocationFloat = New DevExpress.Utils.PointFloat(0.0002861023!, 33.00002!)
        Me.xrLabel38.Name = "xrLabel38"
        Me.xrLabel38.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel38.SizeF = New System.Drawing.SizeF(110.2501!, 22.99999!)
        Me.xrLabel38.StylePriority.UseBorders = False
        Me.xrLabel38.Text = "Địa chỉ (Address)"
        '
        'xrLabel39
        '
        Me.xrLabel39.Borders = DevExpress.XtraPrinting.BorderSide.None
        Me.xrLabel39.DataBindings.AddRange(New DevExpress.XtraReports.UI.XRBinding() {New DevExpress.XtraReports.UI.XRBinding("Text", Nothing, "B_SIL_SV_TRANSC_TRF_GetByID2.CF2_ADDRESS")})
        Me.xrLabel39.Dpi = 100.0!
        Me.xrLabel39.LocationFloat = New DevExpress.Utils.PointFloat(111.0!, 33.00002!)
        Me.xrLabel39.Name = "xrLabel39"
        Me.xrLabel39.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel39.SizeF = New System.Drawing.SizeF(201.7915!, 23.0!)
        Me.xrLabel39.StylePriority.UseBorders = False
        '
        'xrLabel40
        '
        Me.xrLabel40.Borders = DevExpress.XtraPrinting.BorderSide.None
        Me.xrLabel40.Dpi = 100.0!
        Me.xrLabel40.LocationFloat = New DevExpress.Utils.PointFloat(317.7081!, 33.00002!)
        Me.xrLabel40.Name = "xrLabel40"
        Me.xrLabel40.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel40.SizeF = New System.Drawing.SizeF(109.1248!, 23.0!)
        Me.xrLabel40.StylePriority.UseBorders = False
        Me.xrLabel40.StylePriority.UseTextAlignment = False
        Me.xrLabel40.Text = "Điện thoại (Phone)"
        Me.xrLabel40.TextAlignment = DevExpress.XtraPrinting.TextAlignment.MiddleLeft
        '
        'xrLabel41
        '
        Me.xrLabel41.Borders = DevExpress.XtraPrinting.BorderSide.None
        Me.xrLabel41.DataBindings.AddRange(New DevExpress.XtraReports.UI.XRBinding() {New DevExpress.XtraReports.UI.XRBinding("Text", Nothing, "B_SIL_SV_TRANSC_TRF_GetByID2.CF1_CONTACT_TELEPHONE")})
        Me.xrLabel41.Dpi = 100.0!
        Me.xrLabel41.LocationFloat = New DevExpress.Utils.PointFloat(426.8329!, 33.00002!)
        Me.xrLabel41.Name = "xrLabel41"
        Me.xrLabel41.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel41.SizeF = New System.Drawing.SizeF(201.9175!, 23.0!)
        Me.xrLabel41.StylePriority.UseBorders = False
        '
        'xrTable1
        '
        Me.xrTable1.Borders = CType((((DevExpress.XtraPrinting.BorderSide.Left Or DevExpress.XtraPrinting.BorderSide.Top) _
            Or DevExpress.XtraPrinting.BorderSide.Right) _
            Or DevExpress.XtraPrinting.BorderSide.Bottom), DevExpress.XtraPrinting.BorderSide)
        Me.xrTable1.Dpi = 100.0!
        Me.xrTable1.LocationFloat = New DevExpress.Utils.PointFloat(0!, 183.6666!)
        Me.xrTable1.Name = "xrTable1"
        Me.xrTable1.Rows.AddRange(New DevExpress.XtraReports.UI.XRTableRow() {Me.xrTableRow1})
        Me.xrTable1.SizeF = New System.Drawing.SizeF(720.0!, 130.2083!)
        Me.xrTable1.StylePriority.UseBorders = False
        '
        'xrTableRow1
        '
        Me.xrTableRow1.Cells.AddRange(New DevExpress.XtraReports.UI.XRTableCell() {Me.xrTableCell1, Me.xrTableCell3})
        Me.xrTableRow1.Dpi = 100.0!
        Me.xrTableRow1.Name = "xrTableRow1"
        Me.xrTableRow1.Weight = 1.0R
        '
        'xrTableCell1
        '
        Me.xrTableCell1.Dpi = 100.0!
        Me.xrTableCell1.Font = New System.Drawing.Font("Times New Roman", 9.75!, System.Drawing.FontStyle.Bold)
        Me.xrTableCell1.Name = "xrTableCell1"
        Me.xrTableCell1.StylePriority.UseFont = False
        Me.xrTableCell1.StylePriority.UseTextAlignment = False
        Me.xrTableCell1.Text = "32A (*)"
        Me.xrTableCell1.TextAlignment = DevExpress.XtraPrinting.TextAlignment.MiddleCenter
        Me.xrTableCell1.Weight = 0.14625489457213567R
        '
        'xrTableCell3
        '
        Me.xrTableCell3.Controls.AddRange(New DevExpress.XtraReports.UI.XRControl() {Me.xrLabel11, Me.xrLabel12, Me.xrLabel13, Me.xrLabel16, Me.xrLabel15, Me.xrLabel14, Me.xrLabel17, Me.xrLabel19, Me.xrLabel18, Me.xrLabel21, Me.xrLabel27, Me.xrLabel20, Me.xrLabel28, Me.xrLabel22, Me.xrLabel23, Me.xrLabel24, Me.xrLabel25, Me.xrLabel29, Me.xrLabel26, Me.xrLabel30, Me.xrLabel31, Me.xrLabel32})
        Me.xrTableCell3.Dpi = 100.0!
        Me.xrTableCell3.Name = "xrTableCell3"
        Me.xrTableCell3.Weight = 1.1985598298202256R
        '
        'xrLabel11
        '
        Me.xrLabel11.Borders = DevExpress.XtraPrinting.BorderSide.None
        Me.xrLabel11.Dpi = 100.0!
        Me.xrLabel11.LocationFloat = New DevExpress.Utils.PointFloat(0!, 5.208365!)
        Me.xrLabel11.Name = "xrLabel11"
        Me.xrLabel11.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel11.SizeF = New System.Drawing.SizeF(138.5416!, 23.0!)
        Me.xrLabel11.StylePriority.UseBorders = False
        Me.xrLabel11.StylePriority.UseTextAlignment = False
        Me.xrLabel11.Text = "Ngày giá trị (Value date)"
        Me.xrLabel11.TextAlignment = DevExpress.XtraPrinting.TextAlignment.MiddleLeft
        '
        'xrLabel12
        '
        Me.xrLabel12.Borders = DevExpress.XtraPrinting.BorderSide.None
        Me.xrLabel12.DataBindings.AddRange(New DevExpress.XtraReports.UI.XRBinding() {New DevExpress.XtraReports.UI.XRBinding("Text", Nothing, "B_SIL_SV_TRANSC_TRF_GetByID2.TRANSTF_VALUE_DATE", "{0:dd/MM/yyyy}")})
        Me.xrLabel12.Dpi = 100.0!
        Me.xrLabel12.LocationFloat = New DevExpress.Utils.PointFloat(137.1971!, 5.208365!)
        Me.xrLabel12.Name = "xrLabel12"
        Me.xrLabel12.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel12.SizeF = New System.Drawing.SizeF(113.5!, 23.0!)
        Me.xrLabel12.StylePriority.UseBorders = False
        '
        'xrLabel13
        '
        Me.xrLabel13.Borders = DevExpress.XtraPrinting.BorderSide.None
        Me.xrLabel13.Dpi = 100.0!
        Me.xrLabel13.LocationFloat = New DevExpress.Utils.PointFloat(250.5721!, 5.208365!)
        Me.xrLabel13.Name = "xrLabel13"
        Me.xrLabel13.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel13.SizeF = New System.Drawing.SizeF(239.5834!, 23.0!)
        Me.xrLabel13.StylePriority.UseBorders = False
        Me.xrLabel13.StylePriority.UseTextAlignment = False
        Me.xrLabel13.Text = "Số tiền chuyển đi bằng số (Amt in figures)"
        Me.xrLabel13.TextAlignment = DevExpress.XtraPrinting.TextAlignment.MiddleLeft
        '
        'xrLabel16
        '
        Me.xrLabel16.Borders = DevExpress.XtraPrinting.BorderSide.None
        Me.xrLabel16.DataBindings.AddRange(New DevExpress.XtraReports.UI.XRBinding() {New DevExpress.XtraReports.UI.XRBinding("Text", Nothing, "B_SIL_SV_TRANSC_TRF_GetByID2.TRANSTF_AMT_DEBIT", "{0:#,#}")})
        Me.xrLabel16.Dpi = 100.0!
        Me.xrLabel16.LocationFloat = New DevExpress.Utils.PointFloat(490.1555!, 5.208365!)
        Me.xrLabel16.Name = "xrLabel16"
        Me.xrLabel16.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel16.SizeF = New System.Drawing.SizeF(137.9163!, 22.99999!)
        Me.xrLabel16.StylePriority.UseBorders = False
        '
        'xrLabel15
        '
        Me.xrLabel15.Borders = DevExpress.XtraPrinting.BorderSide.None
        Me.xrLabel15.Dpi = 100.0!
        Me.xrLabel15.LocationFloat = New DevExpress.Utils.PointFloat(0!, 28.20835!)
        Me.xrLabel15.Name = "xrLabel15"
        Me.xrLabel15.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel15.SizeF = New System.Drawing.SizeF(195.8333!, 23.0!)
        Me.xrLabel15.StylePriority.UseBorders = False
        Me.xrLabel15.StylePriority.UseTextAlignment = False
        Me.xrLabel15.Text = "Số tiền bằng chữ ( Amt In words)"
        Me.xrLabel15.TextAlignment = DevExpress.XtraPrinting.TextAlignment.MiddleLeft
        '
        'xrLabel14
        '
        Me.xrLabel14.Borders = DevExpress.XtraPrinting.BorderSide.None
        Me.xrLabel14.Dpi = 100.0!
        Me.xrLabel14.LocationFloat = New DevExpress.Utils.PointFloat(194.4888!, 28.20835!)
        Me.xrLabel14.Name = "xrLabel14"
        Me.xrLabel14.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel14.SizeF = New System.Drawing.SizeF(432.3335!, 23.0!)
        Me.xrLabel14.StylePriority.UseBorders = False
        '
        'xrLabel17
        '
        Me.xrLabel17.Borders = DevExpress.XtraPrinting.BorderSide.None
        Me.xrLabel17.Dpi = 100.0!
        Me.xrLabel17.LocationFloat = New DevExpress.Utils.PointFloat(0!, 51.20834!)
        Me.xrLabel17.Multiline = True
        Me.xrLabel17.Name = "xrLabel17"
        Me.xrLabel17.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel17.SizeF = New System.Drawing.SizeF(66.66666!, 68.99998!)
        Me.xrLabel17.StylePriority.UseBorders = False
        Me.xrLabel17.StylePriority.UseTextAlignment = False
        Me.xrLabel17.Text = "Trong đó" & Global.Microsoft.VisualBasic.ChrW(13) & Global.Microsoft.VisualBasic.ChrW(10) & "(Of which)"
        Me.xrLabel17.TextAlignment = DevExpress.XtraPrinting.TextAlignment.MiddleCenter
        '
        'xrLabel19
        '
        Me.xrLabel19.Borders = DevExpress.XtraPrinting.BorderSide.None
        Me.xrLabel19.Dpi = 100.0!
        Me.xrLabel19.LocationFloat = New DevExpress.Utils.PointFloat(423.4471!, 51.20834!)
        Me.xrLabel19.Name = "xrLabel19"
        Me.xrLabel19.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel19.SizeF = New System.Drawing.SizeF(106.25!, 23.0!)
        Me.xrLabel19.StylePriority.UseBorders = False
        Me.xrLabel19.Text = "Số tiền (Amount)"
        '
        'xrLabel18
        '
        Me.xrLabel18.Borders = DevExpress.XtraPrinting.BorderSide.None
        Me.xrLabel18.Dpi = 100.0!
        Me.xrLabel18.LocationFloat = New DevExpress.Utils.PointFloat(99.98903!, 51.20824!)
        Me.xrLabel18.Name = "xrLabel18"
        Me.xrLabel18.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel18.SizeF = New System.Drawing.SizeF(151.125!, 23.0!)
        Me.xrLabel18.StylePriority.UseBorders = False
        Me.xrLabel18.Text = "Từ TK số (Debit A/c No)"
        '
        'xrLabel21
        '
        Me.xrLabel21.Borders = DevExpress.XtraPrinting.BorderSide.None
        Me.xrLabel21.DataBindings.AddRange(New DevExpress.XtraReports.UI.XRBinding() {New DevExpress.XtraReports.UI.XRBinding("Text", Nothing, "B_SIL_SV_TRANSC_TRF_GetByID2.TRANSTF_ACC_DEBIT")})
        Me.xrLabel21.Dpi = 100.0!
        Me.xrLabel21.LocationFloat = New DevExpress.Utils.PointFloat(251.6557!, 51.20824!)
        Me.xrLabel21.Name = "xrLabel21"
        Me.xrLabel21.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel21.SizeF = New System.Drawing.SizeF(171.7915!, 23.0!)
        Me.xrLabel21.StylePriority.UseBorders = False
        '
        'xrLabel27
        '
        Me.xrLabel27.Borders = CType((((DevExpress.XtraPrinting.BorderSide.Left Or DevExpress.XtraPrinting.BorderSide.Top) _
            Or DevExpress.XtraPrinting.BorderSide.Right) _
            Or DevExpress.XtraPrinting.BorderSide.Bottom), DevExpress.XtraPrinting.BorderSide)
        Me.xrLabel27.Dpi = 100.0!
        Me.xrLabel27.LocationFloat = New DevExpress.Utils.PointFloat(66.2392!, 51.20834!)
        Me.xrLabel27.Name = "xrLabel27"
        Me.xrLabel27.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel27.SizeF = New System.Drawing.SizeF(32.54169!, 22.99997!)
        Me.xrLabel27.StylePriority.UseBorders = False
        '
        'xrLabel20
        '
        Me.xrLabel20.Borders = DevExpress.XtraPrinting.BorderSide.None
        Me.xrLabel20.DataBindings.AddRange(New DevExpress.XtraReports.UI.XRBinding() {New DevExpress.XtraReports.UI.XRBinding("Text", Nothing, "B_SIL_SV_TRANSC_TRF_GetByID2.TRANSTF_AMT_DEBIT", "{0:#,#}")})
        Me.xrLabel20.Dpi = 100.0!
        Me.xrLabel20.LocationFloat = New DevExpress.Utils.PointFloat(529.6971!, 51.20834!)
        Me.xrLabel20.Name = "xrLabel20"
        Me.xrLabel20.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel20.SizeF = New System.Drawing.SizeF(100.0!, 23.0!)
        Me.xrLabel20.StylePriority.UseBorders = False
        '
        'xrLabel28
        '
        Me.xrLabel28.Borders = CType((((DevExpress.XtraPrinting.BorderSide.Left Or DevExpress.XtraPrinting.BorderSide.Top) _
            Or DevExpress.XtraPrinting.BorderSide.Right) _
            Or DevExpress.XtraPrinting.BorderSide.Bottom), DevExpress.XtraPrinting.BorderSide)
        Me.xrLabel28.Dpi = 100.0!
        Me.xrLabel28.LocationFloat = New DevExpress.Utils.PointFloat(66.2392!, 74.20836!)
        Me.xrLabel28.Name = "xrLabel28"
        Me.xrLabel28.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel28.SizeF = New System.Drawing.SizeF(32.54169!, 22.99997!)
        Me.xrLabel28.StylePriority.UseBorders = False
        '
        'xrLabel22
        '
        Me.xrLabel22.Borders = DevExpress.XtraPrinting.BorderSide.None
        Me.xrLabel22.Dpi = 100.0!
        Me.xrLabel22.LocationFloat = New DevExpress.Utils.PointFloat(100.0724!, 74.20823!)
        Me.xrLabel22.Name = "xrLabel22"
        Me.xrLabel22.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel22.SizeF = New System.Drawing.SizeF(112.5834!, 23.0!)
        Me.xrLabel22.StylePriority.UseBorders = False
        Me.xrLabel22.Text = "Từ tiền mặt (Cash)"
        '
        'xrLabel23
        '
        Me.xrLabel23.Borders = DevExpress.XtraPrinting.BorderSide.None
        Me.xrLabel23.Dpi = 100.0!
        Me.xrLabel23.LocationFloat = New DevExpress.Utils.PointFloat(213.5725!, 74.20823!)
        Me.xrLabel23.Name = "xrLabel23"
        Me.xrLabel23.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel23.SizeF = New System.Drawing.SizeF(209.8746!, 23.00003!)
        Me.xrLabel23.StylePriority.UseBorders = False
        '
        'xrLabel24
        '
        Me.xrLabel24.Borders = DevExpress.XtraPrinting.BorderSide.None
        Me.xrLabel24.Dpi = 100.0!
        Me.xrLabel24.LocationFloat = New DevExpress.Utils.PointFloat(423.4471!, 74.20832!)
        Me.xrLabel24.Name = "xrLabel24"
        Me.xrLabel24.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel24.SizeF = New System.Drawing.SizeF(106.25!, 23.0!)
        Me.xrLabel24.StylePriority.UseBorders = False
        Me.xrLabel24.Text = "Số tiền (Amount)"
        '
        'xrLabel25
        '
        Me.xrLabel25.Borders = DevExpress.XtraPrinting.BorderSide.None
        Me.xrLabel25.Dpi = 100.0!
        Me.xrLabel25.LocationFloat = New DevExpress.Utils.PointFloat(529.6971!, 74.20832!)
        Me.xrLabel25.Name = "xrLabel25"
        Me.xrLabel25.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel25.SizeF = New System.Drawing.SizeF(100.0!, 23.0!)
        Me.xrLabel25.StylePriority.UseBorders = False
        '
        'xrLabel29
        '
        Me.xrLabel29.Borders = CType((((DevExpress.XtraPrinting.BorderSide.Left Or DevExpress.XtraPrinting.BorderSide.Top) _
            Or DevExpress.XtraPrinting.BorderSide.Right) _
            Or DevExpress.XtraPrinting.BorderSide.Bottom), DevExpress.XtraPrinting.BorderSide)
        Me.xrLabel29.Dpi = 100.0!
        Me.xrLabel29.LocationFloat = New DevExpress.Utils.PointFloat(66.2392!, 97.20834!)
        Me.xrLabel29.Name = "xrLabel29"
        Me.xrLabel29.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel29.SizeF = New System.Drawing.SizeF(32.54169!, 22.99997!)
        Me.xrLabel29.StylePriority.UseBorders = False
        '
        'xrLabel26
        '
        Me.xrLabel26.Borders = DevExpress.XtraPrinting.BorderSide.None
        Me.xrLabel26.Dpi = 100.0!
        Me.xrLabel26.LocationFloat = New DevExpress.Utils.PointFloat(100.1557!, 97.20821!)
        Me.xrLabel26.Name = "xrLabel26"
        Me.xrLabel26.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel26.SizeF = New System.Drawing.SizeF(140.4584!, 22.99997!)
        Me.xrLabel26.StylePriority.UseBorders = False
        Me.xrLabel26.Text = "Từ nguồn khác (Others)"
        '
        'xrLabel30
        '
        Me.xrLabel30.Borders = DevExpress.XtraPrinting.BorderSide.None
        Me.xrLabel30.Dpi = 100.0!
        Me.xrLabel30.LocationFloat = New DevExpress.Utils.PointFloat(242.0725!, 97.20834!)
        Me.xrLabel30.Name = "xrLabel30"
        Me.xrLabel30.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel30.SizeF = New System.Drawing.SizeF(181.3747!, 23.0!)
        Me.xrLabel30.StylePriority.UseBorders = False
        '
        'xrLabel31
        '
        Me.xrLabel31.Borders = DevExpress.XtraPrinting.BorderSide.None
        Me.xrLabel31.Dpi = 100.0!
        Me.xrLabel31.LocationFloat = New DevExpress.Utils.PointFloat(423.4471!, 97.20834!)
        Me.xrLabel31.Name = "xrLabel31"
        Me.xrLabel31.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel31.SizeF = New System.Drawing.SizeF(106.25!, 23.0!)
        Me.xrLabel31.StylePriority.UseBorders = False
        Me.xrLabel31.Text = "Số tiền (Amount)"
        '
        'xrLabel32
        '
        Me.xrLabel32.Borders = DevExpress.XtraPrinting.BorderSide.None
        Me.xrLabel32.Dpi = 100.0!
        Me.xrLabel32.LocationFloat = New DevExpress.Utils.PointFloat(529.6971!, 97.20834!)
        Me.xrLabel32.Name = "xrLabel32"
        Me.xrLabel32.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel32.SizeF = New System.Drawing.SizeF(100.0!, 23.0!)
        Me.xrLabel32.StylePriority.UseBorders = False
        '
        'xrLabel84
        '
        Me.xrLabel84.Dpi = 100.0!
        Me.xrLabel84.Font = New System.Drawing.Font("Times New Roman", 9.75!)
        Me.xrLabel84.LocationFloat = New DevExpress.Utils.PointFloat(382.7164!, 845.1248!)
        Me.xrLabel84.Multiline = True
        Me.xrLabel84.Name = "xrLabel84"
        Me.xrLabel84.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel84.SizeF = New System.Drawing.SizeF(328.4167!, 39.66675!)
        Me.xrLabel84.StylePriority.UseFont = False
        Me.xrLabel84.StylePriority.UseTextAlignment = False
        Me.xrLabel84.Text = "Chủ tài khoản ký và đóng dấu" & Global.Microsoft.VisualBasic.ChrW(13) & Global.Microsoft.VisualBasic.ChrW(10) & "Account holder signature and stamp"
        Me.xrLabel84.TextAlignment = DevExpress.XtraPrinting.TextAlignment.TopCenter
        '
        'xrLabel83
        '
        Me.xrLabel83.Dpi = 100.0!
        Me.xrLabel83.LocationFloat = New DevExpress.Utils.PointFloat(223.4663!, 845.1248!)
        Me.xrLabel83.Multiline = True
        Me.xrLabel83.Name = "xrLabel83"
        Me.xrLabel83.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel83.SizeF = New System.Drawing.SizeF(124.5!, 39.66681!)
        Me.xrLabel83.StylePriority.UseTextAlignment = False
        Me.xrLabel83.Text = "Kế toán trưởng" & Global.Microsoft.VisualBasic.ChrW(13) & Global.Microsoft.VisualBasic.ChrW(10) & "Chief Accountant"
        Me.xrLabel83.TextAlignment = DevExpress.XtraPrinting.TextAlignment.TopCenter
        '
        'xrLabel82
        '
        Me.xrLabel82.Dpi = 100.0!
        Me.xrLabel82.LocationFloat = New DevExpress.Utils.PointFloat(27.59139!, 845.1248!)
        Me.xrLabel82.Multiline = True
        Me.xrLabel82.Name = "xrLabel82"
        Me.xrLabel82.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel82.SizeF = New System.Drawing.SizeF(140.625!, 39.66681!)
        Me.xrLabel82.Text = "Chữ ký khách hàng" & Global.Microsoft.VisualBasic.ChrW(13) & Global.Microsoft.VisualBasic.ChrW(10) & "Customer's signature"
        '
        'xrLabel81
        '
        Me.xrLabel81.Dpi = 100.0!
        Me.xrLabel81.LocationFloat = New DevExpress.Utils.PointFloat(0!, 763.8748!)
        Me.xrLabel81.Multiline = True
        Me.xrLabel81.Name = "xrLabel81"
        Me.xrLabel81.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel81.SizeF = New System.Drawing.SizeF(719.7916!, 59.45831!)
        Me.xrLabel81.Text = resources.GetString("xrLabel81.Text")
        '
        'xrLabel9
        '
        Me.xrLabel9.Borders = CType((((DevExpress.XtraPrinting.BorderSide.Left Or DevExpress.XtraPrinting.BorderSide.Top) _
            Or DevExpress.XtraPrinting.BorderSide.Right) _
            Or DevExpress.XtraPrinting.BorderSide.Bottom), DevExpress.XtraPrinting.BorderSide)
        Me.xrLabel9.Dpi = 100.0!
        Me.xrLabel9.LocationFloat = New DevExpress.Utils.PointFloat(0.6250064!, 79.99998!)
        Me.xrLabel9.Multiline = True
        Me.xrLabel9.Name = "xrLabel9"
        Me.xrLabel9.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel9.SizeF = New System.Drawing.SizeF(720.0!, 91.91672!)
        Me.xrLabel9.StylePriority.UseBorders = False
        Me.xrLabel9.Text = resources.GetString("xrLabel9.Text")
        '
        'xrLabel1
        '
        Me.xrLabel1.Dpi = 100.0!
        Me.xrLabel1.Font = New System.Drawing.Font("Times New Roman", 9.75!, System.Drawing.FontStyle.Bold)
        Me.xrLabel1.LocationFloat = New DevExpress.Utils.PointFloat(178.2924!, 0.00001589457!)
        Me.xrLabel1.Name = "xrLabel1"
        Me.xrLabel1.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel1.SizeF = New System.Drawing.SizeF(407.2916!, 23.0!)
        Me.xrLabel1.StylePriority.UseFont = False
        Me.xrLabel1.Text = "YÊU CẦU CHUYỂN TIỀN - APPLICATION FOR REMITTANCE"
        '
        'xrLabel5
        '
        Me.xrLabel5.DataBindings.AddRange(New DevExpress.XtraReports.UI.XRBinding() {New DevExpress.XtraReports.UI.XRBinding("Text", Nothing, "B_SIL_SV_TRANSC_TRF_GetByID2.TRANSTF_SCT")})
        Me.xrLabel5.Dpi = 100.0!
        Me.xrLabel5.LocationFloat = New DevExpress.Utils.PointFloat(541.7496!, 23.0!)
        Me.xrLabel5.Name = "xrLabel5"
        Me.xrLabel5.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel5.SizeF = New System.Drawing.SizeF(177.9998!, 23.0!)
        '
        'xrLabel2
        '
        Me.xrLabel2.Dpi = 100.0!
        Me.xrLabel2.LocationFloat = New DevExpress.Utils.PointFloat(0.08331934!, 23.0!)
        Me.xrLabel2.Name = "xrLabel2"
        Me.xrLabel2.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel2.SizeF = New System.Drawing.SizeF(137.5!, 23.0!)
        Me.xrLabel2.Text = "Ngày giao dịch (Date)"
        '
        'xrLabel3
        '
        Me.xrLabel3.DataBindings.AddRange(New DevExpress.XtraReports.UI.XRBinding() {New DevExpress.XtraReports.UI.XRBinding("Text", Nothing, "B_SIL_SV_TRANSC_TRF_GetByID2.TRANSTF_CTDATE", "{0:dd/MM/yyyy}")})
        Me.xrLabel3.Dpi = 100.0!
        Me.xrLabel3.LocationFloat = New DevExpress.Utils.PointFloat(137.5833!, 23.00002!)
        Me.xrLabel3.Name = "xrLabel3"
        Me.xrLabel3.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel3.SizeF = New System.Drawing.SizeF(151.0417!, 23.0!)
        '
        'xrLabel4
        '
        Me.xrLabel4.Dpi = 100.0!
        Me.xrLabel4.LocationFloat = New DevExpress.Utils.PointFloat(395.4581!, 23.0!)
        Me.xrLabel4.Name = "xrLabel4"
        Me.xrLabel4.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel4.SizeF = New System.Drawing.SizeF(145.8332!, 23.0!)
        Me.xrLabel4.Text = "Số chuyển tiền (Ref No)"
        '
        'xrLabel6
        '
        Me.xrLabel6.Dpi = 100.0!
        Me.xrLabel6.LocationFloat = New DevExpress.Utils.PointFloat(0!, 46.0!)
        Me.xrLabel6.Name = "xrLabel6"
        Me.xrLabel6.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel6.SizeF = New System.Drawing.SizeF(100.0!, 23.0!)
        Me.xrLabel6.Text = "Mã VAT VCB"
        '
        'xrLabel7
        '
        Me.xrLabel7.Dpi = 100.0!
        Me.xrLabel7.LocationFloat = New DevExpress.Utils.PointFloat(192.3332!, 46.0!)
        Me.xrLabel7.Name = "xrLabel7"
        Me.xrLabel7.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel7.SizeF = New System.Drawing.SizeF(128.0417!, 23.0!)
        Me.xrLabel7.Text = "Mã VAT Khách hàng"
        '
        'xrLabel8
        '
        Me.xrLabel8.Dpi = 100.0!
        Me.xrLabel8.LocationFloat = New DevExpress.Utils.PointFloat(395.5414!, 46.0!)
        Me.xrLabel8.Multiline = True
        Me.xrLabel8.Name = "xrLabel8"
        Me.xrLabel8.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel8.SizeF = New System.Drawing.SizeF(145.7499!, 33.99999!)
        Me.xrLabel8.StylePriority.UseTextAlignment = False
        Me.xrLabel8.Text = "Phương thức chuyển tiền" & Global.Microsoft.VisualBasic.ChrW(13) & Global.Microsoft.VisualBasic.ChrW(10) & "Remittance report"
        Me.xrLabel8.TextAlignment = DevExpress.XtraPrinting.TextAlignment.TopLeft
        '
        'xrCheckBox1
        '
        Me.xrCheckBox1.Dpi = 100.0!
        Me.xrCheckBox1.LocationFloat = New DevExpress.Utils.PointFloat(541.2913!, 57.0!)
        Me.xrCheckBox1.Name = "xrCheckBox1"
        Me.xrCheckBox1.SizeF = New System.Drawing.SizeF(64.58331!, 23.0!)
        Me.xrCheckBox1.Text = "SWIFT"
        '
        'xrCheckBox2
        '
        Me.xrCheckBox2.Dpi = 100.0!
        Me.xrCheckBox2.LocationFloat = New DevExpress.Utils.PointFloat(605.8746!, 57.0!)
        Me.xrCheckBox2.Name = "xrCheckBox2"
        Me.xrCheckBox2.SizeF = New System.Drawing.SizeF(113.8748!, 23.0!)
        Me.xrCheckBox2.Text = "Séc (Bank draft)"
        '
        'TopMargin
        '
        Me.TopMargin.Dpi = 100.0!
        Me.TopMargin.HeightF = 43.0!
        Me.TopMargin.Name = "TopMargin"
        Me.TopMargin.Padding = New DevExpress.XtraPrinting.PaddingInfo(0, 0, 0, 0, 100.0!)
        Me.TopMargin.TextAlignment = DevExpress.XtraPrinting.TextAlignment.TopLeft
        '
        'BottomMargin
        '
        Me.BottomMargin.Dpi = 100.0!
        Me.BottomMargin.HeightF = 40.62506!
        Me.BottomMargin.Name = "BottomMargin"
        Me.BottomMargin.Padding = New DevExpress.XtraPrinting.PaddingInfo(0, 0, 0, 0, 100.0!)
        Me.BottomMargin.TextAlignment = DevExpress.XtraPrinting.TextAlignment.TopLeft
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
        storedProcQuery1.Name = "B_SIL_SV_TRANSC_TRF_GetByID2"
        queryParameter1.Name = "@ID"
        queryParameter1.Type = GetType(DevExpress.DataAccess.Expression)
        queryParameter1.Value = New DevExpress.DataAccess.Expression("[Parameters.ID]", GetType(System.Guid))
        storedProcQuery1.Parameters.Add(queryParameter1)
        storedProcQuery1.StoredProcName = "B_SIL_SV_TRANSC_TRF_GetByID2"
        Me.sqlDataSource1.Queries.AddRange(New DevExpress.DataAccess.Sql.SqlQuery() {storedProcQuery1})
        Me.sqlDataSource1.ResultSchemaSerializable = resources.GetString("sqlDataSource1.ResultSchemaSerializable")
        '
        'rptTRANSCTF
        '
        Me.Bands.AddRange(New DevExpress.XtraReports.UI.Band() {Me.Detail, Me.TopMargin, Me.BottomMargin})
        Me.ComponentStorage.AddRange(New System.ComponentModel.IComponent() {Me.sqlDataSource1})
        Me.DataMember = "B_SIL_SV_TRANSC_TRF_GetByID2"
        Me.DataSource = Me.sqlDataSource1
        Me.Margins = New System.Drawing.Printing.Margins(31, 36, 43, 41)
        Me.PageHeight = 1169
        Me.PageWidth = 827
        Me.PaperKind = System.Drawing.Printing.PaperKind.A4
        Me.Parameters.AddRange(New DevExpress.XtraReports.Parameters.Parameter() {Me.ID})
        Me.ScriptLanguage = DevExpress.XtraReports.ScriptLanguage.VisualBasic
        Me.ShowPreviewMarginLines = False
        Me.Version = "16.1"
        CType(Me.xrTable7, System.ComponentModel.ISupportInitialize).EndInit()
        CType(Me.xrTable6, System.ComponentModel.ISupportInitialize).EndInit()
        CType(Me.xrTable5, System.ComponentModel.ISupportInitialize).EndInit()
        CType(Me.xrTable4, System.ComponentModel.ISupportInitialize).EndInit()
        CType(Me.xrTable3, System.ComponentModel.ISupportInitialize).EndInit()
        CType(Me.xrTable2, System.ComponentModel.ISupportInitialize).EndInit()
        CType(Me.xrTable1, System.ComponentModel.ISupportInitialize).EndInit()
        CType(Me, System.ComponentModel.ISupportInitialize).EndInit()

    End Sub
    Friend WithEvents Detail As DevExpress.XtraReports.UI.DetailBand
    Friend WithEvents TopMargin As DevExpress.XtraReports.UI.TopMarginBand
    Friend WithEvents BottomMargin As DevExpress.XtraReports.UI.BottomMarginBand
    Private Sub rptTRANSCTF_ParametersRequestBeforeShow(sender As Object, e As DevExpress.XtraReports.Parameters.ParametersRequestEventArgs) Handles MyBase.ParametersRequestBeforeShow
        Me.RequestParameters = False
        Me.Parameters("ID").Value = HttpContext.Current.Request("objId")
        Me.Parameters("ID").Visible = False
    End Sub
#End Region

End Class