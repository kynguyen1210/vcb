Public Class rptSILTL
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

    Private WithEvents PageFooter As DevExpress.XtraReports.UI.PageFooterBand
    Private WithEvents ReportHeader As DevExpress.XtraReports.UI.ReportHeaderBand
    Private WithEvents xrPictureBox1 As DevExpress.XtraReports.UI.XRPictureBox
    Private WithEvents xrLabel4 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel2 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel3 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel1 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel105 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel104 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel75 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel85 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel84 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel83 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel82 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel81 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel80 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel79 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel78 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel77 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel76 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel103 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel102 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel101 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel100 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel99 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel98 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel97 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel96 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel95 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel94 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel93 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel92 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel91 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel90 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel89 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel88 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel87 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel86 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel121 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel122 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel123 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel124 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel125 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel126 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel127 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel128 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel129 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel130 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel131 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel132 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel133 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel134 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel135 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel136 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel137 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel138 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel139 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel140 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel141 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel142 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel143 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel144 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel145 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel146 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel147 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel148 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel149 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel150 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel151 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel152 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel153 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel154 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel155 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel156 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel157 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel158 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel159 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel160 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel161 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel162 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel163 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel164 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel165 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel166 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel167 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel168 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel169 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel170 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel171 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel172 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel173 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel174 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel175 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel106 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel107 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel108 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel109 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel110 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel111 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel112 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel113 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel114 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel115 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel116 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel117 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel118 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel119 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel120 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel5 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel6 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel7 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents sqlDataSource1 As DevExpress.DataAccess.Sql.SqlDataSource
    Private WithEvents sqlDataSource2 As DevExpress.DataAccess.Sql.SqlDataSource
    Private WithEvents ID As DevExpress.XtraReports.Parameters.Parameter
    Private WithEvents sqlDataSource3 As DevExpress.DataAccess.Sql.SqlDataSource
    Private WithEvents sqlDataSource4 As DevExpress.DataAccess.Sql.SqlDataSource

    'Required by the Designer
    Private components As System.ComponentModel.IContainer

    'NOTE: The following procedure is required by the Designer
    'It can be modified using the Designer.  
    'Do not modify it using the code editor.
    <System.Diagnostics.DebuggerStepThrough()> _
    Private Sub InitializeComponent()
        Dim resourceFileName As String = "rptSILTL.resx"
        Dim resources As System.Resources.ResourceManager = Global.Resources.rptSILTL.ResourceManager
        Me.components = New System.ComponentModel.Container()
        Dim storedProcQuery1 As DevExpress.DataAccess.Sql.StoredProcQuery = New DevExpress.DataAccess.Sql.StoredProcQuery()
        Dim queryParameter1 As DevExpress.DataAccess.Sql.QueryParameter = New DevExpress.DataAccess.Sql.QueryParameter()
        Me.Detail = New DevExpress.XtraReports.UI.DetailBand()
        Me.xrLabel7 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel6 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel5 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel104 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel75 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel85 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel84 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel83 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel82 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel81 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel80 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel79 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel78 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel77 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel76 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel103 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel102 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel101 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel100 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel99 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel98 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel97 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel96 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel95 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel94 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel93 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel92 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel91 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel90 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel89 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel88 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel87 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel86 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel121 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel122 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel123 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel124 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel125 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel126 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel127 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel128 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel129 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel130 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel131 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel132 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel133 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel134 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel135 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel136 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel137 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel138 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel139 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel140 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel141 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel142 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel143 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel144 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel145 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel146 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel147 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel148 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel149 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel150 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel151 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel152 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel153 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel154 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel155 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel156 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel157 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel158 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel159 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel160 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel161 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel162 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel163 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel164 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel165 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel166 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel167 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel168 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel169 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel170 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel171 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel172 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel173 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel174 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel175 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel106 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel107 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel108 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel109 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel110 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel111 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel112 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel113 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel114 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel115 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel116 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel117 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel118 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel119 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel120 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel105 = New DevExpress.XtraReports.UI.XRLabel()
        Me.TopMargin = New DevExpress.XtraReports.UI.TopMarginBand()
        Me.BottomMargin = New DevExpress.XtraReports.UI.BottomMarginBand()
        Me.PageFooter = New DevExpress.XtraReports.UI.PageFooterBand()
        Me.ReportHeader = New DevExpress.XtraReports.UI.ReportHeaderBand()
        Me.xrPictureBox1 = New DevExpress.XtraReports.UI.XRPictureBox()
        Me.xrLabel4 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel2 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel3 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel1 = New DevExpress.XtraReports.UI.XRLabel()
        Me.sqlDataSource1 = New DevExpress.DataAccess.Sql.SqlDataSource(Me.components)
        Me.sqlDataSource2 = New DevExpress.DataAccess.Sql.SqlDataSource(Me.components)
        Me.ID = New DevExpress.XtraReports.Parameters.Parameter()
        Me.sqlDataSource3 = New DevExpress.DataAccess.Sql.SqlDataSource(Me.components)
        Me.sqlDataSource4 = New DevExpress.DataAccess.Sql.SqlDataSource(Me.components)
        CType(Me, System.ComponentModel.ISupportInitialize).BeginInit()
        '
        'Detail
        '
        Me.Detail.Controls.AddRange(New DevExpress.XtraReports.UI.XRControl() {Me.xrLabel7, Me.xrLabel6, Me.xrLabel5, Me.xrLabel104, Me.xrLabel75, Me.xrLabel85, Me.xrLabel84, Me.xrLabel83, Me.xrLabel82, Me.xrLabel81, Me.xrLabel80, Me.xrLabel79, Me.xrLabel78, Me.xrLabel77, Me.xrLabel76, Me.xrLabel103, Me.xrLabel102, Me.xrLabel101, Me.xrLabel100, Me.xrLabel99, Me.xrLabel98, Me.xrLabel97, Me.xrLabel96, Me.xrLabel95, Me.xrLabel94, Me.xrLabel93, Me.xrLabel92, Me.xrLabel91, Me.xrLabel90, Me.xrLabel89, Me.xrLabel88, Me.xrLabel87, Me.xrLabel86, Me.xrLabel121, Me.xrLabel122, Me.xrLabel123, Me.xrLabel124, Me.xrLabel125, Me.xrLabel126, Me.xrLabel127, Me.xrLabel128, Me.xrLabel129, Me.xrLabel130, Me.xrLabel131, Me.xrLabel132, Me.xrLabel133, Me.xrLabel134, Me.xrLabel135, Me.xrLabel136, Me.xrLabel137, Me.xrLabel138, Me.xrLabel139, Me.xrLabel140, Me.xrLabel141, Me.xrLabel142, Me.xrLabel143, Me.xrLabel144, Me.xrLabel145, Me.xrLabel146, Me.xrLabel147, Me.xrLabel148, Me.xrLabel149, Me.xrLabel150, Me.xrLabel151, Me.xrLabel152, Me.xrLabel153, Me.xrLabel154, Me.xrLabel155, Me.xrLabel156, Me.xrLabel157, Me.xrLabel158, Me.xrLabel159, Me.xrLabel160, Me.xrLabel161, Me.xrLabel162, Me.xrLabel163, Me.xrLabel164, Me.xrLabel165, Me.xrLabel166, Me.xrLabel167, Me.xrLabel168, Me.xrLabel169, Me.xrLabel170, Me.xrLabel171, Me.xrLabel172, Me.xrLabel173, Me.xrLabel174, Me.xrLabel175, Me.xrLabel106, Me.xrLabel107, Me.xrLabel108, Me.xrLabel109, Me.xrLabel110, Me.xrLabel111, Me.xrLabel112, Me.xrLabel113, Me.xrLabel114, Me.xrLabel115, Me.xrLabel116, Me.xrLabel117, Me.xrLabel118, Me.xrLabel119, Me.xrLabel120, Me.xrLabel105})
        Me.Detail.Dpi = 100.0!
        Me.Detail.HeightF = 991.1249!
        Me.Detail.Name = "Detail"
        Me.Detail.Padding = New DevExpress.XtraPrinting.PaddingInfo(0, 0, 0, 0, 100.0!)
        Me.Detail.TextAlignment = DevExpress.XtraPrinting.TextAlignment.TopLeft
        '
        'xrLabel7
        '
        Me.xrLabel7.Dpi = 100.0!
        Me.xrLabel7.Font = New System.Drawing.Font("Times New Roman", 9.75!, System.Drawing.FontStyle.Bold)
        Me.xrLabel7.LocationFloat = New DevExpress.Utils.PointFloat(417.5833!, 968.125!)
        Me.xrLabel7.Multiline = True
        Me.xrLabel7.Name = "xrLabel7"
        Me.xrLabel7.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel7.SizeF = New System.Drawing.SizeF(359.4167!, 22.99994!)
        Me.xrLabel7.StylePriority.UseFont = False
        Me.xrLabel7.StylePriority.UseTextAlignment = False
        Me.xrLabel7.Text = "ĐẠI DIỆN NGÂN HÀNG NGOẠI THƯƠNG VIỆT NAM"
        Me.xrLabel7.TextAlignment = DevExpress.XtraPrinting.TextAlignment.TopCenter
        '
        'xrLabel6
        '
        Me.xrLabel6.Dpi = 100.0!
        Me.xrLabel6.Font = New System.Drawing.Font("Times New Roman", 9.75!, System.Drawing.FontStyle.Bold)
        Me.xrLabel6.LocationFloat = New DevExpress.Utils.PointFloat(0.7500489!, 968.125!)
        Me.xrLabel6.Multiline = True
        Me.xrLabel6.Name = "xrLabel6"
        Me.xrLabel6.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel6.SizeF = New System.Drawing.SizeF(308.9792!, 22.99994!)
        Me.xrLabel6.StylePriority.UseFont = False
        Me.xrLabel6.StylePriority.UseTextAlignment = False
        Me.xrLabel6.Text = "KHÁCH HÀNG"
        Me.xrLabel6.TextAlignment = DevExpress.XtraPrinting.TextAlignment.TopCenter
        '
        'xrLabel5
        '
        Me.xrLabel5.DataBindings.AddRange(New DevExpress.XtraReports.UI.XRBinding() {New DevExpress.XtraReports.UI.XRBinding("Text", Nothing, "rpt_B_SIL_TL.MAIN_INDUSTRY")})
        Me.xrLabel5.Dpi = 100.0!
        Me.xrLabel5.LocationFloat = New DevExpress.Utils.PointFloat(358.2089!, 325.3543!)
        Me.xrLabel5.Name = "xrLabel5"
        Me.xrLabel5.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel5.SizeF = New System.Drawing.SizeF(418.7912!, 23.0!)
        '
        'xrLabel104
        '
        Me.xrLabel104.Dpi = 100.0!
        Me.xrLabel104.Font = New System.Drawing.Font("Times New Roman", 9.75!, System.Drawing.FontStyle.Bold)
        Me.xrLabel104.LocationFloat = New DevExpress.Utils.PointFloat(2.207899!, 768.8124!)
        Me.xrLabel104.Multiline = True
        Me.xrLabel104.Name = "xrLabel104"
        Me.xrLabel104.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel104.SizeF = New System.Drawing.SizeF(774.7921!, 22.99994!)
        Me.xrLabel104.StylePriority.UseFont = False
        Me.xrLabel104.Text = "CAM KẾT CỦA KHÁCH HÀNG (Customer’s Decleration)"
        '
        'xrLabel75
        '
        Me.xrLabel75.Dpi = 100.0!
        Me.xrLabel75.Font = New System.Drawing.Font("Times New Roman", 9.75!, System.Drawing.FontStyle.Bold)
        Me.xrLabel75.LocationFloat = New DevExpress.Utils.PointFloat(0.6666343!, 557.1459!)
        Me.xrLabel75.Multiline = True
        Me.xrLabel75.Name = "xrLabel75"
        Me.xrLabel75.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel75.SizeF = New System.Drawing.SizeF(776.3333!, 22.99994!)
        Me.xrLabel75.StylePriority.UseFont = False
        Me.xrLabel75.Text = "KẾ TOÁN TRƯỞNG, PHỤ TRÁCH KẾ TOÁN ( Fullname of Chief Accountant)"
        '
        'xrLabel85
        '
        Me.xrLabel85.Borders = CType((((DevExpress.XtraPrinting.BorderSide.Left Or DevExpress.XtraPrinting.BorderSide.Top) _
            Or DevExpress.XtraPrinting.BorderSide.Right) _
            Or DevExpress.XtraPrinting.BorderSide.Bottom), DevExpress.XtraPrinting.BorderSide)
        Me.xrLabel85.Dpi = 100.0!
        Me.xrLabel85.LocationFloat = New DevExpress.Utils.PointFloat(679.1251!, 603.1459!)
        Me.xrLabel85.Name = "xrLabel85"
        Me.xrLabel85.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel85.SizeF = New System.Drawing.SizeF(21.875!, 23.0!)
        Me.xrLabel85.StylePriority.UseBorders = False
        '
        'xrLabel84
        '
        Me.xrLabel84.Dpi = 100.0!
        Me.xrLabel84.Font = New System.Drawing.Font("Times New Roman", 9.75!)
        Me.xrLabel84.LocationFloat = New DevExpress.Utils.PointFloat(515.5834!, 603.1459!)
        Me.xrLabel84.Multiline = True
        Me.xrLabel84.Name = "xrLabel84"
        Me.xrLabel84.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel84.SizeF = New System.Drawing.SizeF(163.5418!, 23.0!)
        Me.xrLabel84.StylePriority.UseFont = False
        Me.xrLabel84.Text = "Cư trú ( Residence Y/N)"
        '
        'xrLabel83
        '
        Me.xrLabel83.Dpi = 100.0!
        Me.xrLabel83.LocationFloat = New DevExpress.Utils.PointFloat(385.7504!, 603.1459!)
        Me.xrLabel83.Name = "xrLabel83"
        Me.xrLabel83.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel83.SizeF = New System.Drawing.SizeF(129.8331!, 23.0!)
        Me.xrLabel83.Text = "....................................."
        '
        'xrLabel82
        '
        Me.xrLabel82.Dpi = 100.0!
        Me.xrLabel82.Font = New System.Drawing.Font("Times New Roman", 9.75!)
        Me.xrLabel82.LocationFloat = New DevExpress.Utils.PointFloat(232.6253!, 603.1459!)
        Me.xrLabel82.Multiline = True
        Me.xrLabel82.Name = "xrLabel82"
        Me.xrLabel82.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel82.SizeF = New System.Drawing.SizeF(152.9581!, 23.0!)
        Me.xrLabel82.StylePriority.UseFont = False
        Me.xrLabel82.Text = "Quốc tịch (Nationality)"
        '
        'xrLabel81
        '
        Me.xrLabel81.Dpi = 100.0!
        Me.xrLabel81.LocationFloat = New DevExpress.Utils.PointFloat(121.1255!, 603.1459!)
        Me.xrLabel81.Name = "xrLabel81"
        Me.xrLabel81.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel81.SizeF = New System.Drawing.SizeF(111.458!, 22.99994!)
        Me.xrLabel81.Text = "........./........./.........."
        '
        'xrLabel80
        '
        Me.xrLabel80.Dpi = 100.0!
        Me.xrLabel80.Font = New System.Drawing.Font("Times New Roman", 9.75!)
        Me.xrLabel80.LocationFloat = New DevExpress.Utils.PointFloat(0.3753265!, 603.1459!)
        Me.xrLabel80.Multiline = True
        Me.xrLabel80.Name = "xrLabel80"
        Me.xrLabel80.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel80.SizeF = New System.Drawing.SizeF(120.7085!, 23.0!)
        Me.xrLabel80.StylePriority.UseFont = False
        Me.xrLabel80.Text = "Ngày sinh (BOD)"
        '
        'xrLabel79
        '
        Me.xrLabel79.Dpi = 100.0!
        Me.xrLabel79.LocationFloat = New DevExpress.Utils.PointFloat(496.4172!, 580.146!)
        Me.xrLabel79.Name = "xrLabel79"
        Me.xrLabel79.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel79.SizeF = New System.Drawing.SizeF(280.5829!, 23.0!)
        Me.xrLabel79.Text = "..........................................................................."
        '
        'xrLabel78
        '
        Me.xrLabel78.Dpi = 100.0!
        Me.xrLabel78.Font = New System.Drawing.Font("Times New Roman", 9.75!)
        Me.xrLabel78.LocationFloat = New DevExpress.Utils.PointFloat(375.5836!, 580.146!)
        Me.xrLabel78.Multiline = True
        Me.xrLabel78.Name = "xrLabel78"
        Me.xrLabel78.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel78.SizeF = New System.Drawing.SizeF(120.7085!, 23.0!)
        Me.xrLabel78.StylePriority.UseFont = False
        Me.xrLabel78.Text = "Nghề nghiệp (Job)"
        '
        'xrLabel77
        '
        Me.xrLabel77.Dpi = 100.0!
        Me.xrLabel77.LocationFloat = New DevExpress.Utils.PointFloat(121.0838!, 580.146!)
        Me.xrLabel77.Name = "xrLabel77"
        Me.xrLabel77.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel77.SizeF = New System.Drawing.SizeF(250.9581!, 23.0!)
        Me.xrLabel77.Text = "...................................................................."
        '
        'xrLabel76
        '
        Me.xrLabel76.Dpi = 100.0!
        Me.xrLabel76.Font = New System.Drawing.Font("Times New Roman", 9.75!)
        Me.xrLabel76.LocationFloat = New DevExpress.Utils.PointFloat(0.3753265!, 580.146!)
        Me.xrLabel76.Multiline = True
        Me.xrLabel76.Name = "xrLabel76"
        Me.xrLabel76.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel76.SizeF = New System.Drawing.SizeF(120.7085!, 23.0!)
        Me.xrLabel76.StylePriority.UseFont = False
        Me.xrLabel76.Text = "Chức vụ (Possition)"
        '
        'xrLabel103
        '
        Me.xrLabel103.Dpi = 100.0!
        Me.xrLabel103.LocationFloat = New DevExpress.Utils.PointFloat(661.7079!, 734.3542!)
        Me.xrLabel103.Name = "xrLabel103"
        Me.xrLabel103.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel103.SizeF = New System.Drawing.SizeF(115.2921!, 23.0!)
        Me.xrLabel103.Text = "................................"
        '
        'xrLabel102
        '
        Me.xrLabel102.Dpi = 100.0!
        Me.xrLabel102.Font = New System.Drawing.Font("Times New Roman", 9.75!)
        Me.xrLabel102.LocationFloat = New DevExpress.Utils.PointFloat(515.6251!, 734.354!)
        Me.xrLabel102.Multiline = True
        Me.xrLabel102.Name = "xrLabel102"
        Me.xrLabel102.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel102.SizeF = New System.Drawing.SizeF(146.0831!, 34.45831!)
        Me.xrLabel102.StylePriority.UseFont = False
        Me.xrLabel102.StylePriority.UseTextAlignment = False
        Me.xrLabel102.Text = "Hộp thư điện tử" & Global.Microsoft.VisualBasic.ChrW(13) & Global.Microsoft.VisualBasic.ChrW(10) & "( Email)"
        Me.xrLabel102.TextAlignment = DevExpress.XtraPrinting.TextAlignment.TopCenter
        '
        'xrLabel101
        '
        Me.xrLabel101.Dpi = 100.0!
        Me.xrLabel101.LocationFloat = New DevExpress.Utils.PointFloat(385.5417!, 734.354!)
        Me.xrLabel101.Name = "xrLabel101"
        Me.xrLabel101.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel101.SizeF = New System.Drawing.SizeF(129.8331!, 23.0!)
        Me.xrLabel101.Text = "....................................."
        '
        'xrLabel100
        '
        Me.xrLabel100.Dpi = 100.0!
        Me.xrLabel100.Font = New System.Drawing.Font("Times New Roman", 9.75!)
        Me.xrLabel100.LocationFloat = New DevExpress.Utils.PointFloat(250.9586!, 734.354!)
        Me.xrLabel100.Multiline = True
        Me.xrLabel100.Name = "xrLabel100"
        Me.xrLabel100.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel100.SizeF = New System.Drawing.SizeF(134.6248!, 34.45831!)
        Me.xrLabel100.StylePriority.UseFont = False
        Me.xrLabel100.StylePriority.UseTextAlignment = False
        Me.xrLabel100.Text = "ĐTDD" & Global.Microsoft.VisualBasic.ChrW(13) & Global.Microsoft.VisualBasic.ChrW(10) & "(Mobile Phone)"
        Me.xrLabel100.TextAlignment = DevExpress.XtraPrinting.TextAlignment.TopCenter
        '
        'xrLabel99
        '
        Me.xrLabel99.Dpi = 100.0!
        Me.xrLabel99.LocationFloat = New DevExpress.Utils.PointFloat(121.042!, 734.354!)
        Me.xrLabel99.Name = "xrLabel99"
        Me.xrLabel99.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel99.SizeF = New System.Drawing.SizeF(129.8331!, 23.0!)
        Me.xrLabel99.Text = "....................................."
        '
        'xrLabel98
        '
        Me.xrLabel98.Dpi = 100.0!
        Me.xrLabel98.Font = New System.Drawing.Font("Times New Roman", 9.75!)
        Me.xrLabel98.LocationFloat = New DevExpress.Utils.PointFloat(0.2083699!, 734.354!)
        Me.xrLabel98.Multiline = True
        Me.xrLabel98.Name = "xrLabel98"
        Me.xrLabel98.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel98.SizeF = New System.Drawing.SizeF(120.917!, 34.45831!)
        Me.xrLabel98.StylePriority.UseFont = False
        Me.xrLabel98.Text = "Điện thoại cố định" & Global.Microsoft.VisualBasic.ChrW(13) & Global.Microsoft.VisualBasic.ChrW(10) & "(Bussiness Phone)"
        '
        'xrLabel97
        '
        Me.xrLabel97.Dpi = 100.0!
        Me.xrLabel97.LocationFloat = New DevExpress.Utils.PointFloat(272.0001!, 699.2293!)
        Me.xrLabel97.Name = "xrLabel97"
        Me.xrLabel97.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel97.SizeF = New System.Drawing.SizeF(504.9999!, 23.0!)
        Me.xrLabel97.Text = "................................................................................." &
    "............................................................."
        '
        'xrLabel96
        '
        Me.xrLabel96.Dpi = 100.0!
        Me.xrLabel96.Font = New System.Drawing.Font("Times New Roman", 9.75!)
        Me.xrLabel96.LocationFloat = New DevExpress.Utils.PointFloat(0.4582326!, 699.2293!)
        Me.xrLabel96.Multiline = True
        Me.xrLabel96.Name = "xrLabel96"
        Me.xrLabel96.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel96.SizeF = New System.Drawing.SizeF(271.4169!, 34.54156!)
        Me.xrLabel96.StylePriority.UseFont = False
        Me.xrLabel96.Text = "Địa chỉ đăng ký cư trú ở nước ngoài" & Global.Microsoft.VisualBasic.ChrW(13) & Global.Microsoft.VisualBasic.ChrW(10) & "(Overseas Register Recidence Address)"
        '
        'xrLabel95
        '
        Me.xrLabel95.Dpi = 100.0!
        Me.xrLabel95.LocationFloat = New DevExpress.Utils.PointFloat(199.7083!, 676.2291!)
        Me.xrLabel95.Name = "xrLabel95"
        Me.xrLabel95.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel95.SizeF = New System.Drawing.SizeF(577.2918!, 23.0!)
        Me.xrLabel95.Text = "................................................................................." &
    "................................................................................" &
    "..."
        '
        'xrLabel94
        '
        Me.xrLabel94.Dpi = 100.0!
        Me.xrLabel94.Font = New System.Drawing.Font("Times New Roman", 9.75!)
        Me.xrLabel94.LocationFloat = New DevExpress.Utils.PointFloat(0.2915621!, 676.2292!)
        Me.xrLabel94.Multiline = True
        Me.xrLabel94.Name = "xrLabel94"
        Me.xrLabel94.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel94.SizeF = New System.Drawing.SizeF(199.3334!, 23.0!)
        Me.xrLabel94.StylePriority.UseFont = False
        Me.xrLabel94.Text = "Địa chỉ liên hệ (Current Address)"
        '
        'xrLabel93
        '
        Me.xrLabel93.Dpi = 100.0!
        Me.xrLabel93.LocationFloat = New DevExpress.Utils.PointFloat(250.8334!, 653.2292!)
        Me.xrLabel93.Name = "xrLabel93"
        Me.xrLabel93.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel93.SizeF = New System.Drawing.SizeF(526.1666!, 23.0!)
        Me.xrLabel93.Text = "................................................................................." &
    "......................................................................"
        '
        'xrLabel92
        '
        Me.xrLabel92.Dpi = 100.0!
        Me.xrLabel92.Font = New System.Drawing.Font("Times New Roman", 9.75!)
        Me.xrLabel92.LocationFloat = New DevExpress.Utils.PointFloat(0.3332694!, 653.2292!)
        Me.xrLabel92.Multiline = True
        Me.xrLabel92.Name = "xrLabel92"
        Me.xrLabel92.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel92.SizeF = New System.Drawing.SizeF(250.3751!, 23.0!)
        Me.xrLabel92.StylePriority.UseFont = False
        Me.xrLabel92.Text = "Địa chỉ thường chú (Permanent Address)"
        '
        'xrLabel91
        '
        Me.xrLabel91.Dpi = 100.0!
        Me.xrLabel91.LocationFloat = New DevExpress.Utils.PointFloat(661.5828!, 630.2293!)
        Me.xrLabel91.Name = "xrLabel91"
        Me.xrLabel91.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel91.SizeF = New System.Drawing.SizeF(115.4172!, 23.0!)
        Me.xrLabel91.Text = "................................"
        '
        'xrLabel90
        '
        Me.xrLabel90.Dpi = 100.0!
        Me.xrLabel90.Font = New System.Drawing.Font("Times New Roman", 9.75!)
        Me.xrLabel90.LocationFloat = New DevExpress.Utils.PointFloat(515.4166!, 630.2293!)
        Me.xrLabel90.Multiline = True
        Me.xrLabel90.Name = "xrLabel90"
        Me.xrLabel90.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel90.SizeF = New System.Drawing.SizeF(146.0831!, 23.0!)
        Me.xrLabel90.StylePriority.UseFont = False
        Me.xrLabel90.Text = "Nơi cấp (Place of Issue)"
        '
        'xrLabel89
        '
        Me.xrLabel89.Dpi = 100.0!
        Me.xrLabel89.LocationFloat = New DevExpress.Utils.PointFloat(385.3748!, 630.2293!)
        Me.xrLabel89.Name = "xrLabel89"
        Me.xrLabel89.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel89.SizeF = New System.Drawing.SizeF(129.8331!, 23.0!)
        Me.xrLabel89.Text = "....................................."
        '
        'xrLabel88
        '
        Me.xrLabel88.Dpi = 100.0!
        Me.xrLabel88.Font = New System.Drawing.Font("Times New Roman", 9.75!)
        Me.xrLabel88.LocationFloat = New DevExpress.Utils.PointFloat(250.75!, 630.2293!)
        Me.xrLabel88.Multiline = True
        Me.xrLabel88.Name = "xrLabel88"
        Me.xrLabel88.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel88.SizeF = New System.Drawing.SizeF(134.6248!, 23.0!)
        Me.xrLabel88.StylePriority.UseFont = False
        Me.xrLabel88.Text = "Ngày cấp (Date Issue)"
        '
        'xrLabel87
        '
        Me.xrLabel87.Dpi = 100.0!
        Me.xrLabel87.LocationFloat = New DevExpress.Utils.PointFloat(120.8752!, 630.2293!)
        Me.xrLabel87.Name = "xrLabel87"
        Me.xrLabel87.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel87.SizeF = New System.Drawing.SizeF(129.8331!, 23.0!)
        Me.xrLabel87.Text = "....................................."
        '
        'xrLabel86
        '
        Me.xrLabel86.Dpi = 100.0!
        Me.xrLabel86.Font = New System.Drawing.Font("Times New Roman", 9.75!)
        Me.xrLabel86.LocationFloat = New DevExpress.Utils.PointFloat(0.02081394!, 630.2293!)
        Me.xrLabel86.Multiline = True
        Me.xrLabel86.Name = "xrLabel86"
        Me.xrLabel86.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel86.SizeF = New System.Drawing.SizeF(120.917!, 23.0!)
        Me.xrLabel86.StylePriority.UseFont = False
        Me.xrLabel86.Text = "Số CCCD/CMT/HC"
        '
        'xrLabel121
        '
        Me.xrLabel121.Dpi = 100.0!
        Me.xrLabel121.Font = New System.Drawing.Font("Times New Roman", 9.75!, System.Drawing.FontStyle.Bold)
        Me.xrLabel121.LocationFloat = New DevExpress.Utils.PointFloat(0.1042287!, 118.3543!)
        Me.xrLabel121.Multiline = True
        Me.xrLabel121.Name = "xrLabel121"
        Me.xrLabel121.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel121.SizeF = New System.Drawing.SizeF(287.5835!, 23.0!)
        Me.xrLabel121.StylePriority.UseFont = False
        Me.xrLabel121.Text = "CHỦ TÀI KHOẢN (Cus's name in Vietnamese)" & Global.Microsoft.VisualBasic.ChrW(13) & Global.Microsoft.VisualBasic.ChrW(10)
        '
        'xrLabel122
        '
        Me.xrLabel122.DataBindings.AddRange(New DevExpress.XtraReports.UI.XRBinding() {New DevExpress.XtraReports.UI.XRBinding("Text", Nothing, "rpt_B_SIL_TL.CFSNME")})
        Me.xrLabel122.Dpi = 100.0!
        Me.xrLabel122.LocationFloat = New DevExpress.Utils.PointFloat(287.7294!, 118.3542!)
        Me.xrLabel122.Name = "xrLabel122"
        Me.xrLabel122.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel122.SizeF = New System.Drawing.SizeF(464.3958!, 22.99999!)
        '
        'xrLabel123
        '
        Me.xrLabel123.DataBindings.AddRange(New DevExpress.XtraReports.UI.XRBinding() {New DevExpress.XtraReports.UI.XRBinding("Text", Nothing, "rpt_B_SIL_TL.CFSNME")})
        Me.xrLabel123.Dpi = 100.0!
        Me.xrLabel123.LocationFloat = New DevExpress.Utils.PointFloat(315.5002!, 141.3542!)
        Me.xrLabel123.Name = "xrLabel123"
        Me.xrLabel123.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel123.SizeF = New System.Drawing.SizeF(451.4998!, 23.0!)
        '
        'xrLabel124
        '
        Me.xrLabel124.Dpi = 100.0!
        Me.xrLabel124.Font = New System.Drawing.Font("Times New Roman", 9.75!)
        Me.xrLabel124.LocationFloat = New DevExpress.Utils.PointFloat(0.1042287!, 141.3542!)
        Me.xrLabel124.Multiline = True
        Me.xrLabel124.Name = "xrLabel124"
        Me.xrLabel124.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel124.SizeF = New System.Drawing.SizeF(309.6251!, 23.0!)
        Me.xrLabel124.StylePriority.UseFont = False
        Me.xrLabel124.Text = "TÊN TÀI KHOẢN (Account's name in Vietnamese)" & Global.Microsoft.VisualBasic.ChrW(13) & Global.Microsoft.VisualBasic.ChrW(10)
        '
        'xrLabel125
        '
        Me.xrLabel125.Dpi = 100.0!
        Me.xrLabel125.LocationFloat = New DevExpress.Utils.PointFloat(254.4586!, 164.3542!)
        Me.xrLabel125.Name = "xrLabel125"
        Me.xrLabel125.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel125.SizeF = New System.Drawing.SizeF(512.5414!, 23.0!)
        Me.xrLabel125.Text = "................................................................................." &
    "......................................................................"
        '
        'xrLabel126
        '
        Me.xrLabel126.Dpi = 100.0!
        Me.xrLabel126.Font = New System.Drawing.Font("Times New Roman", 9.75!)
        Me.xrLabel126.LocationFloat = New DevExpress.Utils.PointFloat(0.2500454!, 164.3542!)
        Me.xrLabel126.Multiline = True
        Me.xrLabel126.Name = "xrLabel126"
        Me.xrLabel126.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel126.SizeF = New System.Drawing.SizeF(254.1669!, 23.0!)
        Me.xrLabel126.StylePriority.UseFont = False
        Me.xrLabel126.Text = "TÊN TIẾNG ANH (Cus's name in English)" & Global.Microsoft.VisualBasic.ChrW(13) & Global.Microsoft.VisualBasic.ChrW(10)
        '
        'xrLabel127
        '
        Me.xrLabel127.Dpi = 100.0!
        Me.xrLabel127.LocationFloat = New DevExpress.Utils.PointFloat(192.0!, 187.3543!)
        Me.xrLabel127.Name = "xrLabel127"
        Me.xrLabel127.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel127.SizeF = New System.Drawing.SizeF(585.0001!, 23.0!)
        Me.xrLabel127.Text = "................................................................................." &
    "................................................................................" &
    "........"
        '
        'xrLabel128
        '
        Me.xrLabel128.Dpi = 100.0!
        Me.xrLabel128.Font = New System.Drawing.Font("Times New Roman", 9.75!)
        Me.xrLabel128.LocationFloat = New DevExpress.Utils.PointFloat(0.1042287!, 187.3543!)
        Me.xrLabel128.Multiline = True
        Me.xrLabel128.Name = "xrLabel128"
        Me.xrLabel128.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel128.SizeF = New System.Drawing.SizeF(181.8749!, 23.0!)
        Me.xrLabel128.StylePriority.UseFont = False
        Me.xrLabel128.Text = "TÊN VIẾT TẮT (Short name)" & Global.Microsoft.VisualBasic.ChrW(13) & Global.Microsoft.VisualBasic.ChrW(10)
        '
        'xrLabel129
        '
        Me.xrLabel129.DataBindings.AddRange(New DevExpress.XtraReports.UI.XRBinding() {New DevExpress.XtraReports.UI.XRBinding("Text", Nothing, "rpt_B_SIL_TL.ADDRESS")})
        Me.xrLabel129.Dpi = 100.0!
        Me.xrLabel129.LocationFloat = New DevExpress.Utils.PointFloat(309.771!, 210.3542!)
        Me.xrLabel129.Name = "xrLabel129"
        Me.xrLabel129.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel129.SizeF = New System.Drawing.SizeF(467.2291!, 23.0!)
        '
        'xrLabel130
        '
        Me.xrLabel130.Dpi = 100.0!
        Me.xrLabel130.Font = New System.Drawing.Font("Times New Roman", 9.75!)
        Me.xrLabel130.LocationFloat = New DevExpress.Utils.PointFloat(0.1042287!, 210.3542!)
        Me.xrLabel130.Multiline = True
        Me.xrLabel130.Name = "xrLabel130"
        Me.xrLabel130.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel130.SizeF = New System.Drawing.SizeF(309.6251!, 23.0!)
        Me.xrLabel130.StylePriority.UseFont = False
        Me.xrLabel130.Text = "ĐỊA CHỈ TRỤ SỞ CHÍNH (Headquater Address)"
        '
        'xrLabel131
        '
        Me.xrLabel131.DataBindings.AddRange(New DevExpress.XtraReports.UI.XRBinding() {New DevExpress.XtraReports.UI.XRBinding("Text", Nothing, "rpt_B_SIL_TL.ADDRESS")})
        Me.xrLabel131.Dpi = 100.0!
        Me.xrLabel131.LocationFloat = New DevExpress.Utils.PointFloat(272.1253!, 233.3543!)
        Me.xrLabel131.Name = "xrLabel131"
        Me.xrLabel131.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel131.SizeF = New System.Drawing.SizeF(504.8748!, 23.00003!)
        '
        'xrLabel132
        '
        Me.xrLabel132.Dpi = 100.0!
        Me.xrLabel132.Font = New System.Drawing.Font("Times New Roman", 9.75!)
        Me.xrLabel132.LocationFloat = New DevExpress.Utils.PointFloat(0.2083699!, 233.3543!)
        Me.xrLabel132.Multiline = True
        Me.xrLabel132.Name = "xrLabel132"
        Me.xrLabel132.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel132.SizeF = New System.Drawing.SizeF(271.8752!, 23.0!)
        Me.xrLabel132.StylePriority.UseFont = False
        Me.xrLabel132.Text = "ĐỊA CHỈ GIAO DỊCH (Transaction Address)"
        '
        'xrLabel133
        '
        Me.xrLabel133.DataBindings.AddRange(New DevExpress.XtraReports.UI.XRBinding() {New DevExpress.XtraReports.UI.XRBinding("Text", Nothing, "rpt_B_SIL_TL.DOCID")})
        Me.xrLabel133.Dpi = 100.0!
        Me.xrLabel133.LocationFloat = New DevExpress.Utils.PointFloat(272.0002!, 256.3543!)
        Me.xrLabel133.Name = "xrLabel133"
        Me.xrLabel133.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel133.SizeF = New System.Drawing.SizeF(113.4997!, 23.0!)
        '
        'xrLabel134
        '
        Me.xrLabel134.Dpi = 100.0!
        Me.xrLabel134.Font = New System.Drawing.Font("Times New Roman", 9.75!)
        Me.xrLabel134.LocationFloat = New DevExpress.Utils.PointFloat(0.1250823!, 256.3543!)
        Me.xrLabel134.Multiline = True
        Me.xrLabel134.Name = "xrLabel134"
        Me.xrLabel134.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel134.SizeF = New System.Drawing.SizeF(271.8335!, 23.0!)
        Me.xrLabel134.StylePriority.UseFont = False
        Me.xrLabel134.Text = "SĐKKD/ĐKDN (Bussiness License Number)"
        '
        'xrLabel135
        '
        Me.xrLabel135.DataBindings.AddRange(New DevExpress.XtraReports.UI.XRBinding() {New DevExpress.XtraReports.UI.XRBinding("Text", Nothing, "rpt_B_SIL_TL.DOC_ISSUE_PLACE")})
        Me.xrLabel135.Dpi = 100.0!
        Me.xrLabel135.LocationFloat = New DevExpress.Utils.PointFloat(549.1252!, 256.3543!)
        Me.xrLabel135.Name = "xrLabel135"
        Me.xrLabel135.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel135.SizeF = New System.Drawing.SizeF(227.8749!, 23.0!)
        '
        'xrLabel136
        '
        Me.xrLabel136.Dpi = 100.0!
        Me.xrLabel136.Font = New System.Drawing.Font("Times New Roman", 9.75!)
        Me.xrLabel136.LocationFloat = New DevExpress.Utils.PointFloat(385.5417!, 256.3543!)
        Me.xrLabel136.Multiline = True
        Me.xrLabel136.Name = "xrLabel136"
        Me.xrLabel136.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel136.SizeF = New System.Drawing.SizeF(163.5418!, 23.0!)
        Me.xrLabel136.StylePriority.UseFont = False
        Me.xrLabel136.Text = "Nơi cấp (Place of Issue)"
        '
        'xrLabel137
        '
        Me.xrLabel137.Dpi = 100.0!
        Me.xrLabel137.Font = New System.Drawing.Font("Times New Roman", 9.75!)
        Me.xrLabel137.LocationFloat = New DevExpress.Utils.PointFloat(309.7085!, 279.3542!)
        Me.xrLabel137.Multiline = True
        Me.xrLabel137.Name = "xrLabel137"
        Me.xrLabel137.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel137.SizeF = New System.Drawing.SizeF(163.5418!, 23.0!)
        Me.xrLabel137.StylePriority.UseFont = False
        Me.xrLabel137.Text = "Cư trú ( Residence Y/N)"
        '
        'xrLabel138
        '
        Me.xrLabel138.DataBindings.AddRange(New DevExpress.XtraReports.UI.XRBinding() {New DevExpress.XtraReports.UI.XRBinding("Text", Nothing, "rpt_B_SIL_TL.TAXCOD")})
        Me.xrLabel138.Dpi = 100.0!
        Me.xrLabel138.LocationFloat = New DevExpress.Utils.PointFloat(109.5004!, 279.3542!)
        Me.xrLabel138.Name = "xrLabel138"
        Me.xrLabel138.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel138.SizeF = New System.Drawing.SizeF(200.2081!, 23.0!)
        '
        'xrLabel139
        '
        Me.xrLabel139.Dpi = 100.0!
        Me.xrLabel139.Font = New System.Drawing.Font("Times New Roman", 9.75!)
        Me.xrLabel139.LocationFloat = New DevExpress.Utils.PointFloat(0.1251459!, 279.3542!)
        Me.xrLabel139.Multiline = True
        Me.xrLabel139.Name = "xrLabel139"
        Me.xrLabel139.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel139.SizeF = New System.Drawing.SizeF(109.3336!, 23.0!)
        Me.xrLabel139.StylePriority.UseFont = False
        Me.xrLabel139.Text = "MST (Tax Code)"
        '
        'xrLabel140
        '
        Me.xrLabel140.Borders = CType((((DevExpress.XtraPrinting.BorderSide.Left Or DevExpress.XtraPrinting.BorderSide.Top) _
            Or DevExpress.XtraPrinting.BorderSide.Right) _
            Or DevExpress.XtraPrinting.BorderSide.Bottom), DevExpress.XtraPrinting.BorderSide)
        Me.xrLabel140.Dpi = 100.0!
        Me.xrLabel140.LocationFloat = New DevExpress.Utils.PointFloat(474.4171!, 279.3542!)
        Me.xrLabel140.Name = "xrLabel140"
        Me.xrLabel140.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel140.SizeF = New System.Drawing.SizeF(21.875!, 23.0!)
        Me.xrLabel140.StylePriority.UseBorders = False
        '
        'xrLabel141
        '
        Me.xrLabel141.Dpi = 100.0!
        Me.xrLabel141.Font = New System.Drawing.Font("Times New Roman", 9.75!)
        Me.xrLabel141.LocationFloat = New DevExpress.Utils.PointFloat(332.6669!, 302.3543!)
        Me.xrLabel141.Multiline = True
        Me.xrLabel141.Name = "xrLabel141"
        Me.xrLabel141.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel141.SizeF = New System.Drawing.SizeF(163.5418!, 23.0!)
        Me.xrLabel141.StylePriority.UseFont = False
        Me.xrLabel141.Text = "Fax (Fax No)"
        '
        'xrLabel142
        '
        Me.xrLabel142.DataBindings.AddRange(New DevExpress.XtraReports.UI.XRBinding() {New DevExpress.XtraReports.UI.XRBinding("Text", Nothing, "rpt_B_SIL_TL.OFFICE_PHONE")})
        Me.xrLabel142.Dpi = 100.0!
        Me.xrLabel142.LocationFloat = New DevExpress.Utils.PointFloat(121.0004!, 302.3543!)
        Me.xrLabel142.Name = "xrLabel142"
        Me.xrLabel142.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel142.SizeF = New System.Drawing.SizeF(200.2081!, 23.0!)
        '
        'xrLabel143
        '
        Me.xrLabel143.Dpi = 100.0!
        Me.xrLabel143.Font = New System.Drawing.Font("Times New Roman", 9.75!)
        Me.xrLabel143.LocationFloat = New DevExpress.Utils.PointFloat(0.1668533!, 302.3543!)
        Me.xrLabel143.Multiline = True
        Me.xrLabel143.Name = "xrLabel143"
        Me.xrLabel143.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel143.SizeF = New System.Drawing.SizeF(120.8335!, 23.0!)
        Me.xrLabel143.StylePriority.UseFont = False
        Me.xrLabel143.Text = "Điện thoại (Phone)"
        '
        'xrLabel144
        '
        Me.xrLabel144.DataBindings.AddRange(New DevExpress.XtraReports.UI.XRBinding() {New DevExpress.XtraReports.UI.XRBinding("Text", Nothing, "rpt_B_SIL_TL.FAX_NUMBER")})
        Me.xrLabel144.Dpi = 100.0!
        Me.xrLabel144.LocationFloat = New DevExpress.Utils.PointFloat(496.4172!, 302.3543!)
        Me.xrLabel144.Name = "xrLabel144"
        Me.xrLabel144.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel144.SizeF = New System.Drawing.SizeF(280.6663!, 23.0!)
        '
        'xrLabel145
        '
        Me.xrLabel145.Dpi = 100.0!
        Me.xrLabel145.Font = New System.Drawing.Font("Times New Roman", 9.75!)
        Me.xrLabel145.LocationFloat = New DevExpress.Utils.PointFloat(0.3750722!, 325.3542!)
        Me.xrLabel145.Multiline = True
        Me.xrLabel145.Name = "xrLabel145"
        Me.xrLabel145.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel145.SizeF = New System.Drawing.SizeF(357.1252!, 23.00003!)
        Me.xrLabel145.StylePriority.UseFont = False
        Me.xrLabel145.Text = "LĨNH VỰC HOẠT ĐỘNG KINH DOANH (Main Bussiness)"
        '
        'xrLabel146
        '
        Me.xrLabel146.Dpi = 100.0!
        Me.xrLabel146.Font = New System.Drawing.Font("Times New Roman", 9.75!, System.Drawing.FontStyle.Bold)
        Me.xrLabel146.LocationFloat = New DevExpress.Utils.PointFloat(0.1042287!, 348.3543!)
        Me.xrLabel146.Multiline = True
        Me.xrLabel146.Name = "xrLabel146"
        Me.xrLabel146.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel146.SizeF = New System.Drawing.SizeF(385.4166!, 23.00003!)
        Me.xrLabel146.StylePriority.UseFont = False
        Me.xrLabel146.Text = "NGƯỜI ĐẠI DIỆN HỢP PHÁP (Full name of Account Holder)"
        '
        'xrLabel147
        '
        Me.xrLabel147.DataBindings.AddRange(New DevExpress.XtraReports.UI.XRBinding() {New DevExpress.XtraReports.UI.XRBinding("Text", Nothing, "rpt_B_SIL_TL.CONTACT_PERSON")})
        Me.xrLabel147.Dpi = 100.0!
        Me.xrLabel147.LocationFloat = New DevExpress.Utils.PointFloat(395.8337!, 348.3542!)
        Me.xrLabel147.Name = "xrLabel147"
        Me.xrLabel147.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel147.SizeF = New System.Drawing.SizeF(381.1664!, 23.0!)
        '
        'xrLabel148
        '
        Me.xrLabel148.Dpi = 100.0!
        Me.xrLabel148.Font = New System.Drawing.Font("Times New Roman", 9.75!)
        Me.xrLabel148.LocationFloat = New DevExpress.Utils.PointFloat(0.29188!, 371.3543!)
        Me.xrLabel148.Multiline = True
        Me.xrLabel148.Name = "xrLabel148"
        Me.xrLabel148.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel148.SizeF = New System.Drawing.SizeF(120.7085!, 23.0!)
        Me.xrLabel148.StylePriority.UseFont = False
        Me.xrLabel148.Text = "Chức vụ (Possition)"
        '
        'xrLabel149
        '
        Me.xrLabel149.DataBindings.AddRange(New DevExpress.XtraReports.UI.XRBinding() {New DevExpress.XtraReports.UI.XRBinding("Text", Nothing, "rpt_B_SIL_TL.CONTACT_POSITION")})
        Me.xrLabel149.Dpi = 100.0!
        Me.xrLabel149.LocationFloat = New DevExpress.Utils.PointFloat(121.0004!, 371.3543!)
        Me.xrLabel149.Name = "xrLabel149"
        Me.xrLabel149.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel149.SizeF = New System.Drawing.SizeF(250.9581!, 23.0!)
        '
        'xrLabel150
        '
        Me.xrLabel150.Dpi = 100.0!
        Me.xrLabel150.LocationFloat = New DevExpress.Utils.PointFloat(496.3338!, 371.3543!)
        Me.xrLabel150.Name = "xrLabel150"
        Me.xrLabel150.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel150.SizeF = New System.Drawing.SizeF(280.6663!, 23.0!)
        Me.xrLabel150.Text = "..........................................................................."
        '
        'xrLabel151
        '
        Me.xrLabel151.Dpi = 100.0!
        Me.xrLabel151.Font = New System.Drawing.Font("Times New Roman", 9.75!)
        Me.xrLabel151.LocationFloat = New DevExpress.Utils.PointFloat(375.5002!, 371.3543!)
        Me.xrLabel151.Multiline = True
        Me.xrLabel151.Name = "xrLabel151"
        Me.xrLabel151.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel151.SizeF = New System.Drawing.SizeF(120.7085!, 23.0!)
        Me.xrLabel151.StylePriority.UseFont = False
        Me.xrLabel151.Text = "Nghề nghiệp (Job)"
        '
        'xrLabel152
        '
        Me.xrLabel152.DataBindings.AddRange(New DevExpress.XtraReports.UI.XRBinding() {New DevExpress.XtraReports.UI.XRBinding("Text", Nothing, "rpt_B_SIL_TL.NATIONALITY")})
        Me.xrLabel152.Dpi = 100.0!
        Me.xrLabel152.LocationFloat = New DevExpress.Utils.PointFloat(385.6669!, 394.3542!)
        Me.xrLabel152.Name = "xrLabel152"
        Me.xrLabel152.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel152.SizeF = New System.Drawing.SizeF(129.8331!, 23.0!)
        '
        'xrLabel153
        '
        Me.xrLabel153.Dpi = 100.0!
        Me.xrLabel153.Font = New System.Drawing.Font("Times New Roman", 9.75!)
        Me.xrLabel153.LocationFloat = New DevExpress.Utils.PointFloat(232.5419!, 394.3542!)
        Me.xrLabel153.Multiline = True
        Me.xrLabel153.Name = "xrLabel153"
        Me.xrLabel153.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel153.SizeF = New System.Drawing.SizeF(152.9581!, 23.0!)
        Me.xrLabel153.StylePriority.UseFont = False
        Me.xrLabel153.Text = "Quốc tịch (Nationality)"
        '
        'xrLabel154
        '
        Me.xrLabel154.Dpi = 100.0!
        Me.xrLabel154.LocationFloat = New DevExpress.Utils.PointFloat(121.0421!, 394.3542!)
        Me.xrLabel154.Name = "xrLabel154"
        Me.xrLabel154.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel154.SizeF = New System.Drawing.SizeF(111.458!, 22.99994!)
        Me.xrLabel154.Text = "........./........./.........."
        '
        'xrLabel155
        '
        Me.xrLabel155.Dpi = 100.0!
        Me.xrLabel155.Font = New System.Drawing.Font("Times New Roman", 9.75!)
        Me.xrLabel155.LocationFloat = New DevExpress.Utils.PointFloat(0.29188!, 394.3542!)
        Me.xrLabel155.Multiline = True
        Me.xrLabel155.Name = "xrLabel155"
        Me.xrLabel155.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel155.SizeF = New System.Drawing.SizeF(120.7085!, 23.0!)
        Me.xrLabel155.StylePriority.UseFont = False
        Me.xrLabel155.Text = "Ngày sinh (BOD)"
        '
        'xrLabel156
        '
        Me.xrLabel156.Borders = CType((((DevExpress.XtraPrinting.BorderSide.Left Or DevExpress.XtraPrinting.BorderSide.Top) _
            Or DevExpress.XtraPrinting.BorderSide.Right) _
            Or DevExpress.XtraPrinting.BorderSide.Bottom), DevExpress.XtraPrinting.BorderSide)
        Me.xrLabel156.Dpi = 100.0!
        Me.xrLabel156.LocationFloat = New DevExpress.Utils.PointFloat(679.0417!, 394.3542!)
        Me.xrLabel156.Name = "xrLabel156"
        Me.xrLabel156.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel156.SizeF = New System.Drawing.SizeF(21.875!, 23.0!)
        Me.xrLabel156.StylePriority.UseBorders = False
        '
        'xrLabel157
        '
        Me.xrLabel157.Dpi = 100.0!
        Me.xrLabel157.Font = New System.Drawing.Font("Times New Roman", 9.75!)
        Me.xrLabel157.LocationFloat = New DevExpress.Utils.PointFloat(515.5!, 394.3542!)
        Me.xrLabel157.Multiline = True
        Me.xrLabel157.Name = "xrLabel157"
        Me.xrLabel157.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel157.SizeF = New System.Drawing.SizeF(163.5418!, 23.0!)
        Me.xrLabel157.StylePriority.UseFont = False
        Me.xrLabel157.Text = "Cư trú ( Residence Y/N)"
        '
        'xrLabel158
        '
        Me.xrLabel158.Dpi = 100.0!
        Me.xrLabel158.LocationFloat = New DevExpress.Utils.PointFloat(121.1672!, 417.3543!)
        Me.xrLabel158.Name = "xrLabel158"
        Me.xrLabel158.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel158.SizeF = New System.Drawing.SizeF(118.3748!, 23.0!)
        Me.xrLabel158.Text = "....................................."
        '
        'xrLabel159
        '
        Me.xrLabel159.Dpi = 100.0!
        Me.xrLabel159.Font = New System.Drawing.Font("Times New Roman", 9.75!)
        Me.xrLabel159.LocationFloat = New DevExpress.Utils.PointFloat(0.1042287!, 417.3543!)
        Me.xrLabel159.Multiline = True
        Me.xrLabel159.Name = "xrLabel159"
        Me.xrLabel159.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel159.SizeF = New System.Drawing.SizeF(120.917!, 23.0!)
        Me.xrLabel159.StylePriority.UseFont = False
        Me.xrLabel159.Text = "Số CCCD/CMT/HC"
        '
        'xrLabel160
        '
        Me.xrLabel160.Dpi = 100.0!
        Me.xrLabel160.Font = New System.Drawing.Font("Times New Roman", 9.75!)
        Me.xrLabel160.LocationFloat = New DevExpress.Utils.PointFloat(250.8752!, 417.3543!)
        Me.xrLabel160.Multiline = True
        Me.xrLabel160.Name = "xrLabel160"
        Me.xrLabel160.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel160.SizeF = New System.Drawing.SizeF(134.6248!, 23.0!)
        Me.xrLabel160.StylePriority.UseFont = False
        Me.xrLabel160.Text = "Ngày cấp (Date Issue)"
        '
        'xrLabel161
        '
        Me.xrLabel161.Dpi = 100.0!
        Me.xrLabel161.LocationFloat = New DevExpress.Utils.PointFloat(385.5!, 417.3543!)
        Me.xrLabel161.Name = "xrLabel161"
        Me.xrLabel161.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel161.SizeF = New System.Drawing.SizeF(129.8331!, 23.0!)
        Me.xrLabel161.Text = "....................................."
        '
        'xrLabel162
        '
        Me.xrLabel162.Dpi = 100.0!
        Me.xrLabel162.LocationFloat = New DevExpress.Utils.PointFloat(661.6665!, 417.3543!)
        Me.xrLabel162.Name = "xrLabel162"
        Me.xrLabel162.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel162.SizeF = New System.Drawing.SizeF(115.3336!, 23.0!)
        Me.xrLabel162.Text = "................................"
        '
        'xrLabel163
        '
        Me.xrLabel163.Dpi = 100.0!
        Me.xrLabel163.Font = New System.Drawing.Font("Times New Roman", 9.75!)
        Me.xrLabel163.LocationFloat = New DevExpress.Utils.PointFloat(515.5418!, 417.3543!)
        Me.xrLabel163.Multiline = True
        Me.xrLabel163.Name = "xrLabel163"
        Me.xrLabel163.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel163.SizeF = New System.Drawing.SizeF(146.0831!, 23.0!)
        Me.xrLabel163.StylePriority.UseFont = False
        Me.xrLabel163.Text = "Nơi cấp (Place of Issue)"
        '
        'xrLabel164
        '
        Me.xrLabel164.DataBindings.AddRange(New DevExpress.XtraReports.UI.XRBinding() {New DevExpress.XtraReports.UI.XRBinding("Text", Nothing, "rpt_B_SIL_TL.ADDRESS")})
        Me.xrLabel164.Dpi = 100.0!
        Me.xrLabel164.LocationFloat = New DevExpress.Utils.PointFloat(250.9586!, 440.3543!)
        Me.xrLabel164.Name = "xrLabel164"
        Me.xrLabel164.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel164.SizeF = New System.Drawing.SizeF(526.0414!, 23.0!)
        '
        'xrLabel165
        '
        Me.xrLabel165.Dpi = 100.0!
        Me.xrLabel165.Font = New System.Drawing.Font("Times New Roman", 9.75!)
        Me.xrLabel165.LocationFloat = New DevExpress.Utils.PointFloat(0.4583915!, 440.3544!)
        Me.xrLabel165.Multiline = True
        Me.xrLabel165.Name = "xrLabel165"
        Me.xrLabel165.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel165.SizeF = New System.Drawing.SizeF(250.3751!, 23.0!)
        Me.xrLabel165.StylePriority.UseFont = False
        Me.xrLabel165.Text = "Địa chỉ thường chú (Permanent Address)"
        '
        'xrLabel166
        '
        Me.xrLabel166.DataBindings.AddRange(New DevExpress.XtraReports.UI.XRBinding() {New DevExpress.XtraReports.UI.XRBinding("Text", Nothing, "rpt_B_SIL_TL.ADDRESS")})
        Me.xrLabel166.Dpi = 100.0!
        Me.xrLabel166.LocationFloat = New DevExpress.Utils.PointFloat(199.8335!, 463.3542!)
        Me.xrLabel166.Name = "xrLabel166"
        Me.xrLabel166.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel166.SizeF = New System.Drawing.SizeF(577.1665!, 23.0!)
        '
        'xrLabel167
        '
        Me.xrLabel167.Dpi = 100.0!
        Me.xrLabel167.Font = New System.Drawing.Font("Times New Roman", 9.75!)
        Me.xrLabel167.LocationFloat = New DevExpress.Utils.PointFloat(0.4166842!, 463.3542!)
        Me.xrLabel167.Multiline = True
        Me.xrLabel167.Name = "xrLabel167"
        Me.xrLabel167.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel167.SizeF = New System.Drawing.SizeF(199.3334!, 23.0!)
        Me.xrLabel167.StylePriority.UseFont = False
        Me.xrLabel167.Text = "Địa chỉ liên hệ (Current Address)"
        '
        'xrLabel168
        '
        Me.xrLabel168.Dpi = 100.0!
        Me.xrLabel168.LocationFloat = New DevExpress.Utils.PointFloat(272.1253!, 486.3542!)
        Me.xrLabel168.Name = "xrLabel168"
        Me.xrLabel168.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel168.SizeF = New System.Drawing.SizeF(504.8748!, 23.0!)
        Me.xrLabel168.Text = "................................................................................." &
    ".............................................................."
        '
        'xrLabel169
        '
        Me.xrLabel169.Dpi = 100.0!
        Me.xrLabel169.Font = New System.Drawing.Font("Times New Roman", 9.75!)
        Me.xrLabel169.LocationFloat = New DevExpress.Utils.PointFloat(0.5833547!, 486.3542!)
        Me.xrLabel169.Multiline = True
        Me.xrLabel169.Name = "xrLabel169"
        Me.xrLabel169.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel169.SizeF = New System.Drawing.SizeF(271.4169!, 34.54156!)
        Me.xrLabel169.StylePriority.UseFont = False
        Me.xrLabel169.Text = "Địa chỉ đăng ký cư trú ở nước ngoài" & Global.Microsoft.VisualBasic.ChrW(13) & Global.Microsoft.VisualBasic.ChrW(10) & "(Overseas Register Recidence Address)"
        '
        'xrLabel170
        '
        Me.xrLabel170.DataBindings.AddRange(New DevExpress.XtraReports.UI.XRBinding() {New DevExpress.XtraReports.UI.XRBinding("Text", Nothing, "rpt_B_SIL_TL.EMAIL")})
        Me.xrLabel170.Dpi = 100.0!
        Me.xrLabel170.LocationFloat = New DevExpress.Utils.PointFloat(661.8333!, 521.4793!)
        Me.xrLabel170.Name = "xrLabel170"
        Me.xrLabel170.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel170.SizeF = New System.Drawing.SizeF(115.1669!, 22.99994!)
        '
        'xrLabel171
        '
        Me.xrLabel171.Dpi = 100.0!
        Me.xrLabel171.Font = New System.Drawing.Font("Times New Roman", 9.75!)
        Me.xrLabel171.LocationFloat = New DevExpress.Utils.PointFloat(515.7503!, 521.4793!)
        Me.xrLabel171.Multiline = True
        Me.xrLabel171.Name = "xrLabel171"
        Me.xrLabel171.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel171.SizeF = New System.Drawing.SizeF(146.0831!, 34.45831!)
        Me.xrLabel171.StylePriority.UseFont = False
        Me.xrLabel171.StylePriority.UseTextAlignment = False
        Me.xrLabel171.Text = "Hộp thư điện tử" & Global.Microsoft.VisualBasic.ChrW(13) & Global.Microsoft.VisualBasic.ChrW(10) & "( Email)"
        Me.xrLabel171.TextAlignment = DevExpress.XtraPrinting.TextAlignment.TopCenter
        '
        'xrLabel172
        '
        Me.xrLabel172.DataBindings.AddRange(New DevExpress.XtraReports.UI.XRBinding() {New DevExpress.XtraReports.UI.XRBinding("Text", Nothing, "rpt_B_SIL_TL.OFFICE_PHONE")})
        Me.xrLabel172.Dpi = 100.0!
        Me.xrLabel172.LocationFloat = New DevExpress.Utils.PointFloat(385.6669!, 521.4793!)
        Me.xrLabel172.Name = "xrLabel172"
        Me.xrLabel172.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel172.SizeF = New System.Drawing.SizeF(129.8331!, 23.0!)
        '
        'xrLabel173
        '
        Me.xrLabel173.Dpi = 100.0!
        Me.xrLabel173.Font = New System.Drawing.Font("Times New Roman", 9.75!)
        Me.xrLabel173.LocationFloat = New DevExpress.Utils.PointFloat(251.0838!, 521.4793!)
        Me.xrLabel173.Multiline = True
        Me.xrLabel173.Name = "xrLabel173"
        Me.xrLabel173.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel173.SizeF = New System.Drawing.SizeF(134.6248!, 34.45831!)
        Me.xrLabel173.StylePriority.UseFont = False
        Me.xrLabel173.StylePriority.UseTextAlignment = False
        Me.xrLabel173.Text = "ĐTDD" & Global.Microsoft.VisualBasic.ChrW(13) & Global.Microsoft.VisualBasic.ChrW(10) & "(Mobile Phone)"
        Me.xrLabel173.TextAlignment = DevExpress.XtraPrinting.TextAlignment.TopCenter
        '
        'xrLabel174
        '
        Me.xrLabel174.DataBindings.AddRange(New DevExpress.XtraReports.UI.XRBinding() {New DevExpress.XtraReports.UI.XRBinding("Text", Nothing, "rpt_B_SIL_TL.CONTACT_TELEPHONE")})
        Me.xrLabel174.Dpi = 100.0!
        Me.xrLabel174.LocationFloat = New DevExpress.Utils.PointFloat(121.1672!, 521.4793!)
        Me.xrLabel174.Name = "xrLabel174"
        Me.xrLabel174.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel174.SizeF = New System.Drawing.SizeF(129.8331!, 23.0!)
        '
        'xrLabel175
        '
        Me.xrLabel175.Dpi = 100.0!
        Me.xrLabel175.Font = New System.Drawing.Font("Times New Roman", 9.75!)
        Me.xrLabel175.LocationFloat = New DevExpress.Utils.PointFloat(0.333492!, 521.4793!)
        Me.xrLabel175.Multiline = True
        Me.xrLabel175.Name = "xrLabel175"
        Me.xrLabel175.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel175.SizeF = New System.Drawing.SizeF(120.917!, 34.45831!)
        Me.xrLabel175.StylePriority.UseFont = False
        Me.xrLabel175.Text = "Điện thoại cố định" & Global.Microsoft.VisualBasic.ChrW(13) & Global.Microsoft.VisualBasic.ChrW(10) & "(Bussiness Phone)"
        '
        'xrLabel106
        '
        Me.xrLabel106.Dpi = 100.0!
        Me.xrLabel106.Font = New System.Drawing.Font("Times New Roman", 9.75!, System.Drawing.FontStyle.Bold)
        Me.xrLabel106.LocationFloat = New DevExpress.Utils.PointFloat(173.9587!, 0!)
        Me.xrLabel106.Name = "xrLabel106"
        Me.xrLabel106.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel106.SizeF = New System.Drawing.SizeF(505.2083!, 23.0!)
        Me.xrLabel106.StylePriority.UseFont = False
        Me.xrLabel106.Text = "Kính gửi: NGÂN HÀNG THƯƠNG MẠI CỔ PHẦN CÔNG THƯƠNG VIỆT NAM"
        '
        'xrLabel107
        '
        Me.xrLabel107.Dpi = 100.0!
        Me.xrLabel107.LocationFloat = New DevExpress.Utils.PointFloat(85.83367!, 36.83332!)
        Me.xrLabel107.Multiline = True
        Me.xrLabel107.Name = "xrLabel107"
        Me.xrLabel107.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel107.SizeF = New System.Drawing.SizeF(140.0833!, 44.875!)
        Me.xrLabel107.StylePriority.UseTextAlignment = False
        Me.xrLabel107.Text = "LOẠI TÀI KHOẢN" & Global.Microsoft.VisualBasic.ChrW(13) & Global.Microsoft.VisualBasic.ChrW(10) & "Type of A/C Required"
        Me.xrLabel107.TextAlignment = DevExpress.XtraPrinting.TextAlignment.MiddleLeft
        '
        'xrLabel108
        '
        Me.xrLabel108.Borders = CType((((DevExpress.XtraPrinting.BorderSide.Left Or DevExpress.XtraPrinting.BorderSide.Top) _
            Or DevExpress.XtraPrinting.BorderSide.Right) _
            Or DevExpress.XtraPrinting.BorderSide.Bottom), DevExpress.XtraPrinting.BorderSide)
        Me.xrLabel108.DataBindings.AddRange(New DevExpress.XtraReports.UI.XRBinding() {New DevExpress.XtraReports.UI.XRBinding("Text", Nothing, "rpt_B_SIL_TL.TTYPE")})
        Me.xrLabel108.Dpi = 100.0!
        Me.xrLabel108.LocationFloat = New DevExpress.Utils.PointFloat(225.9171!, 48.29165!)
        Me.xrLabel108.Name = "xrLabel108"
        Me.xrLabel108.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel108.SizeF = New System.Drawing.SizeF(21.875!, 23.0!)
        Me.xrLabel108.StylePriority.UseBorders = False
        '
        'xrLabel109
        '
        Me.xrLabel109.Dpi = 100.0!
        Me.xrLabel109.LocationFloat = New DevExpress.Utils.PointFloat(247.9171!, 36.83332!)
        Me.xrLabel109.Multiline = True
        Me.xrLabel109.Name = "xrLabel109"
        Me.xrLabel109.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel109.SizeF = New System.Drawing.SizeF(55.20831!, 44.875!)
        Me.xrLabel109.StylePriority.UseTextAlignment = False
        Me.xrLabel109.Text = "TGTT" & Global.Microsoft.VisualBasic.ChrW(13) & Global.Microsoft.VisualBasic.ChrW(10) & "Current"
        Me.xrLabel109.TextAlignment = DevExpress.XtraPrinting.TextAlignment.MiddleCenter
        '
        'xrLabel110
        '
        Me.xrLabel110.Borders = CType((((DevExpress.XtraPrinting.BorderSide.Left Or DevExpress.XtraPrinting.BorderSide.Top) _
            Or DevExpress.XtraPrinting.BorderSide.Right) _
            Or DevExpress.XtraPrinting.BorderSide.Bottom), DevExpress.XtraPrinting.BorderSide)
        Me.xrLabel110.DataBindings.AddRange(New DevExpress.XtraReports.UI.XRBinding() {New DevExpress.XtraReports.UI.XRBinding("Text", Nothing, "rpt_B_SIL_TL.DTYPE")})
        Me.xrLabel110.Dpi = 100.0!
        Me.xrLabel110.LocationFloat = New DevExpress.Utils.PointFloat(315.4586!, 48.29165!)
        Me.xrLabel110.Name = "xrLabel110"
        Me.xrLabel110.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel110.SizeF = New System.Drawing.SizeF(21.875!, 23.0!)
        Me.xrLabel110.StylePriority.UseBorders = False
        '
        'xrLabel111
        '
        Me.xrLabel111.Dpi = 100.0!
        Me.xrLabel111.LocationFloat = New DevExpress.Utils.PointFloat(337.3752!, 36.83332!)
        Me.xrLabel111.Multiline = True
        Me.xrLabel111.Name = "xrLabel111"
        Me.xrLabel111.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel111.SizeF = New System.Drawing.SizeF(242.7083!, 44.875!)
        Me.xrLabel111.StylePriority.UseTextAlignment = False
        Me.xrLabel111.Text = "TÀI KHOẢN THANH TOÁN CHUNG" & Global.Microsoft.VisualBasic.ChrW(13) & Global.Microsoft.VisualBasic.ChrW(10) & "Joint Account Holder"
        Me.xrLabel111.TextAlignment = DevExpress.XtraPrinting.TextAlignment.MiddleCenter
        '
        'xrLabel112
        '
        Me.xrLabel112.Borders = CType((((DevExpress.XtraPrinting.BorderSide.Left Or DevExpress.XtraPrinting.BorderSide.Top) _
            Or DevExpress.XtraPrinting.BorderSide.Right) _
            Or DevExpress.XtraPrinting.BorderSide.Bottom), DevExpress.XtraPrinting.BorderSide)
        Me.xrLabel112.DataBindings.AddRange(New DevExpress.XtraReports.UI.XRBinding() {New DevExpress.XtraReports.UI.XRBinding("Text", Nothing, "rpt_B_SIL_TL.LTYPE")})
        Me.xrLabel112.Dpi = 100.0!
        Me.xrLabel112.LocationFloat = New DevExpress.Utils.PointFloat(580.1252!, 48.29165!)
        Me.xrLabel112.Name = "xrLabel112"
        Me.xrLabel112.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel112.SizeF = New System.Drawing.SizeF(21.875!, 23.0!)
        Me.xrLabel112.StylePriority.UseBorders = False
        '
        'xrLabel113
        '
        Me.xrLabel113.Dpi = 100.0!
        Me.xrLabel113.LocationFloat = New DevExpress.Utils.PointFloat(602.0004!, 36.83332!)
        Me.xrLabel113.Multiline = True
        Me.xrLabel113.Name = "xrLabel113"
        Me.xrLabel113.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel113.SizeF = New System.Drawing.SizeF(97.54169!, 44.875!)
        Me.xrLabel113.StylePriority.UseTextAlignment = False
        Me.xrLabel113.Text = "KHÁC" & Global.Microsoft.VisualBasic.ChrW(13) & Global.Microsoft.VisualBasic.ChrW(10) & "Other"
        Me.xrLabel113.TextAlignment = DevExpress.XtraPrinting.TextAlignment.MiddleCenter
        '
        'xrLabel114
        '
        Me.xrLabel114.Dpi = 100.0!
        Me.xrLabel114.LocationFloat = New DevExpress.Utils.PointFloat(602.0004!, 81.7084!)
        Me.xrLabel114.Name = "xrLabel114"
        Me.xrLabel114.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel114.SizeF = New System.Drawing.SizeF(97.50018!, 23.0!)
        Me.xrLabel114.StylePriority.UseTextAlignment = False
        Me.xrLabel114.Text = " LOẠI KHÁC"
        Me.xrLabel114.TextAlignment = DevExpress.XtraPrinting.TextAlignment.MiddleLeft
        '
        'xrLabel115
        '
        Me.xrLabel115.Borders = CType((((DevExpress.XtraPrinting.BorderSide.Left Or DevExpress.XtraPrinting.BorderSide.Top) _
            Or DevExpress.XtraPrinting.BorderSide.Right) _
            Or DevExpress.XtraPrinting.BorderSide.Bottom), DevExpress.XtraPrinting.BorderSide)
        Me.xrLabel115.DataBindings.AddRange(New DevExpress.XtraReports.UI.XRBinding() {New DevExpress.XtraReports.UI.XRBinding("Text", Nothing, "rpt_B_SIL_TL.KHAC")})
        Me.xrLabel115.Dpi = 100.0!
        Me.xrLabel115.LocationFloat = New DevExpress.Utils.PointFloat(580.0839!, 81.7084!)
        Me.xrLabel115.Name = "xrLabel115"
        Me.xrLabel115.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel115.SizeF = New System.Drawing.SizeF(21.875!, 23.0!)
        Me.xrLabel115.StylePriority.UseBorders = False
        '
        'xrLabel116
        '
        Me.xrLabel116.Dpi = 100.0!
        Me.xrLabel116.LocationFloat = New DevExpress.Utils.PointFloat(337.3755!, 81.7084!)
        Me.xrLabel116.Name = "xrLabel116"
        Me.xrLabel116.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel116.SizeF = New System.Drawing.SizeF(242.7083!, 23.0!)
        Me.xrLabel116.StylePriority.UseTextAlignment = False
        Me.xrLabel116.Text = " USD"
        Me.xrLabel116.TextAlignment = DevExpress.XtraPrinting.TextAlignment.MiddleLeft
        '
        'xrLabel117
        '
        Me.xrLabel117.Borders = CType((((DevExpress.XtraPrinting.BorderSide.Left Or DevExpress.XtraPrinting.BorderSide.Top) _
            Or DevExpress.XtraPrinting.BorderSide.Right) _
            Or DevExpress.XtraPrinting.BorderSide.Bottom), DevExpress.XtraPrinting.BorderSide)
        Me.xrLabel117.DataBindings.AddRange(New DevExpress.XtraReports.UI.XRBinding() {New DevExpress.XtraReports.UI.XRBinding("Text", Nothing, "rpt_B_SIL_TL.USD")})
        Me.xrLabel117.Dpi = 100.0!
        Me.xrLabel117.LocationFloat = New DevExpress.Utils.PointFloat(315.4588!, 81.7084!)
        Me.xrLabel117.Name = "xrLabel117"
        Me.xrLabel117.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel117.SizeF = New System.Drawing.SizeF(21.875!, 23.0!)
        Me.xrLabel117.StylePriority.UseBorders = False
        '
        'xrLabel118
        '
        Me.xrLabel118.Dpi = 100.0!
        Me.xrLabel118.LocationFloat = New DevExpress.Utils.PointFloat(247.8755!, 81.7084!)
        Me.xrLabel118.Name = "xrLabel118"
        Me.xrLabel118.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel118.SizeF = New System.Drawing.SizeF(39.58331!, 23.0!)
        Me.xrLabel118.StylePriority.UseTextAlignment = False
        Me.xrLabel118.Text = "VND"
        Me.xrLabel118.TextAlignment = DevExpress.XtraPrinting.TextAlignment.MiddleCenter
        '
        'xrLabel119
        '
        Me.xrLabel119.Borders = CType((((DevExpress.XtraPrinting.BorderSide.Left Or DevExpress.XtraPrinting.BorderSide.Top) _
            Or DevExpress.XtraPrinting.BorderSide.Right) _
            Or DevExpress.XtraPrinting.BorderSide.Bottom), DevExpress.XtraPrinting.BorderSide)
        Me.xrLabel119.DataBindings.AddRange(New DevExpress.XtraReports.UI.XRBinding() {New DevExpress.XtraReports.UI.XRBinding("Text", Nothing, "rpt_B_SIL_TL.VND")})
        Me.xrLabel119.Dpi = 100.0!
        Me.xrLabel119.LocationFloat = New DevExpress.Utils.PointFloat(225.9589!, 81.7084!)
        Me.xrLabel119.Name = "xrLabel119"
        Me.xrLabel119.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel119.SizeF = New System.Drawing.SizeF(21.875!, 23.0!)
        Me.xrLabel119.StylePriority.UseBorders = False
        '
        'xrLabel120
        '
        Me.xrLabel120.Dpi = 100.0!
        Me.xrLabel120.LocationFloat = New DevExpress.Utils.PointFloat(85.83389!, 81.7084!)
        Me.xrLabel120.Name = "xrLabel120"
        Me.xrLabel120.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel120.SizeF = New System.Drawing.SizeF(140.0833!, 23.0!)
        Me.xrLabel120.StylePriority.UseTextAlignment = False
        Me.xrLabel120.Text = "LOẠI TIỀN"
        Me.xrLabel120.TextAlignment = DevExpress.XtraPrinting.TextAlignment.MiddleLeft
        '
        'xrLabel105
        '
        Me.xrLabel105.Dpi = 100.0!
        Me.xrLabel105.Font = New System.Drawing.Font("Times New Roman", 10.0!)
        Me.xrLabel105.LocationFloat = New DevExpress.Utils.PointFloat(2.416198!, 791.8124!)
        Me.xrLabel105.Multiline = True
        Me.xrLabel105.Name = "xrLabel105"
        Me.xrLabel105.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel105.SizeF = New System.Drawing.SizeF(774.5839!, 161.7293!)
        Me.xrLabel105.StylePriority.UseFont = False
        Me.xrLabel105.StylePriority.UseTextAlignment = False
        Me.xrLabel105.Text = resources.GetString("xrLabel105.Text")
        Me.xrLabel105.TextAlignment = DevExpress.XtraPrinting.TextAlignment.TopJustify
        '
        'TopMargin
        '
        Me.TopMargin.Dpi = 100.0!
        Me.TopMargin.HeightF = 53.0!
        Me.TopMargin.Name = "TopMargin"
        Me.TopMargin.Padding = New DevExpress.XtraPrinting.PaddingInfo(0, 0, 0, 0, 100.0!)
        Me.TopMargin.TextAlignment = DevExpress.XtraPrinting.TextAlignment.TopLeft
        '
        'BottomMargin
        '
        Me.BottomMargin.Dpi = 100.0!
        Me.BottomMargin.HeightF = 100.0!
        Me.BottomMargin.Name = "BottomMargin"
        Me.BottomMargin.Padding = New DevExpress.XtraPrinting.PaddingInfo(0, 0, 0, 0, 100.0!)
        Me.BottomMargin.TextAlignment = DevExpress.XtraPrinting.TextAlignment.TopLeft
        '
        'PageFooter
        '
        Me.PageFooter.Dpi = 100.0!
        Me.PageFooter.HeightF = 0!
        Me.PageFooter.Name = "PageFooter"
        '
        'ReportHeader
        '
        Me.ReportHeader.Controls.AddRange(New DevExpress.XtraReports.UI.XRControl() {Me.xrPictureBox1, Me.xrLabel4, Me.xrLabel2, Me.xrLabel3, Me.xrLabel1})
        Me.ReportHeader.Dpi = 100.0!
        Me.ReportHeader.HeightF = 112.9166!
        Me.ReportHeader.Name = "ReportHeader"
        '
        'xrPictureBox1
        '
        Me.xrPictureBox1.Dpi = 100.0!
        Me.xrPictureBox1.ImageUrl = "~\Images\print1.png"
        Me.xrPictureBox1.LocationFloat = New DevExpress.Utils.PointFloat(0.2500375!, 0!)
        Me.xrPictureBox1.Name = "xrPictureBox1"
        Me.xrPictureBox1.SizeF = New System.Drawing.SizeF(776.7501!, 83.35237!)
        Me.xrPictureBox1.Sizing = DevExpress.XtraPrinting.ImageSizeMode.StretchImage
        '
        'xrLabel4
        '
        Me.xrLabel4.Borders = CType((((DevExpress.XtraPrinting.BorderSide.Left Or DevExpress.XtraPrinting.BorderSide.Top) _
            Or DevExpress.XtraPrinting.BorderSide.Right) _
            Or DevExpress.XtraPrinting.BorderSide.Bottom), DevExpress.XtraPrinting.BorderSide)
        Me.xrLabel4.DataBindings.AddRange(New DevExpress.XtraReports.UI.XRBinding() {New DevExpress.XtraReports.UI.XRBinding("Text", Nothing, "rpt_B_SIL_TL.CFCIFN")})
        Me.xrLabel4.Dpi = 100.0!
        Me.xrLabel4.LocationFloat = New DevExpress.Utils.PointFloat(623.75!, 83.35237!)
        Me.xrLabel4.Name = "xrLabel4"
        Me.xrLabel4.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel4.SizeF = New System.Drawing.SizeF(153.2501!, 25.00001!)
        Me.xrLabel4.StylePriority.UseBorders = False
        Me.xrLabel4.StylePriority.UseTextAlignment = False
        Me.xrLabel4.TextAlignment = DevExpress.XtraPrinting.TextAlignment.MiddleCenter
        '
        'xrLabel2
        '
        Me.xrLabel2.DataBindings.AddRange(New DevExpress.XtraReports.UI.XRBinding() {New DevExpress.XtraReports.UI.XRBinding("Text", Nothing, "rpt_B_SIL_TL.Trandate", "{0:dd/MM/yyyy}")})
        Me.xrLabel2.Dpi = 100.0!
        Me.xrLabel2.LocationFloat = New DevExpress.Utils.PointFloat(453.9165!, 83.35237!)
        Me.xrLabel2.Name = "xrLabel2"
        Me.xrLabel2.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel2.SizeF = New System.Drawing.SizeF(99.99997!, 25.0!)
        Me.xrLabel2.StylePriority.UseTextAlignment = False
        Me.xrLabel2.TextAlignment = DevExpress.XtraPrinting.TextAlignment.MiddleCenter
        '
        'xrLabel3
        '
        Me.xrLabel3.Dpi = 100.0!
        Me.xrLabel3.LocationFloat = New DevExpress.Utils.PointFloat(575.7083!, 83.35237!)
        Me.xrLabel3.Name = "xrLabel3"
        Me.xrLabel3.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel3.SizeF = New System.Drawing.SizeF(47.91669!, 25.0!)
        Me.xrLabel3.StylePriority.UseTextAlignment = False
        Me.xrLabel3.Text = "Số CIF"
        Me.xrLabel3.TextAlignment = DevExpress.XtraPrinting.TextAlignment.MiddleCenter
        '
        'xrLabel1
        '
        Me.xrLabel1.Dpi = 100.0!
        Me.xrLabel1.LocationFloat = New DevExpress.Utils.PointFloat(417.4581!, 83.35237!)
        Me.xrLabel1.Name = "xrLabel1"
        Me.xrLabel1.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel1.SizeF = New System.Drawing.SizeF(36.45837!, 25.0!)
        Me.xrLabel1.StylePriority.UseTextAlignment = False
        Me.xrLabel1.Text = "Ngày"
        Me.xrLabel1.TextAlignment = DevExpress.XtraPrinting.TextAlignment.MiddleCenter
        '
        'sqlDataSource1
        '
        Me.sqlDataSource1.Name = "sqlDataSource1"
        '
        'sqlDataSource2
        '
        Me.sqlDataSource2.Name = "sqlDataSource2"
        '
        'ID
        '
        Me.ID.Name = "ID"
        Me.ID.Type = GetType(System.Guid)
        Me.ID.ValueInfo = "00000000-0000-0000-0000-000000000000"
        '
        'sqlDataSource3
        '
        Me.sqlDataSource3.Name = "sqlDataSource3"
        '
        'sqlDataSource4
        '
        Me.sqlDataSource4.ConnectionName = "PortalConnectionString"
        Me.sqlDataSource4.Name = "sqlDataSource4"
        storedProcQuery1.Name = "rpt_B_SIL_TL"
        queryParameter1.Name = "@ID"
        queryParameter1.Type = GetType(DevExpress.DataAccess.Expression)
        queryParameter1.Value = New DevExpress.DataAccess.Expression("[Parameters.ID]", GetType(System.Guid))
        storedProcQuery1.Parameters.Add(queryParameter1)
        storedProcQuery1.StoredProcName = "rpt_B_SIL_TL"
        Me.sqlDataSource4.Queries.AddRange(New DevExpress.DataAccess.Sql.SqlQuery() {storedProcQuery1})
        Me.sqlDataSource4.ResultSchemaSerializable = resources.GetString("sqlDataSource4.ResultSchemaSerializable")
        '
        'rptSILTL
        '
        Me.Bands.AddRange(New DevExpress.XtraReports.UI.Band() {Me.Detail, Me.TopMargin, Me.BottomMargin, Me.PageFooter, Me.ReportHeader})
        Me.ComponentStorage.AddRange(New System.ComponentModel.IComponent() {Me.sqlDataSource4})
        Me.DataMember = "rpt_B_SIL_TL"
        Me.DataSource = Me.sqlDataSource4
        Me.Margins = New System.Drawing.Printing.Margins(26, 24, 53, 100)
        Me.PageHeight = 1169
        Me.PageWidth = 827
        Me.PaperKind = System.Drawing.Printing.PaperKind.A4
        Me.Parameters.AddRange(New DevExpress.XtraReports.Parameters.Parameter() {Me.ID})
        Me.ScriptLanguage = DevExpress.XtraReports.ScriptLanguage.VisualBasic
        Me.ShowPreviewMarginLines = False
        Me.Version = "16.1"
        CType(Me, System.ComponentModel.ISupportInitialize).EndInit()

    End Sub
    Friend WithEvents Detail As DevExpress.XtraReports.UI.DetailBand
    Friend WithEvents TopMargin As DevExpress.XtraReports.UI.TopMarginBand
    Friend WithEvents BottomMargin As DevExpress.XtraReports.UI.BottomMarginBand

    Private Sub rptSILTL_ParametersRequestBeforeShow(sender As Object, e As DevExpress.XtraReports.Parameters.ParametersRequestEventArgs) Handles MyBase.ParametersRequestBeforeShow
        Me.RequestParameters = False
        Me.Parameters("ID").Value = HttpContext.Current.Request("objId")
        Me.Parameters("ID").Visible = False
    End Sub

#End Region

End Class