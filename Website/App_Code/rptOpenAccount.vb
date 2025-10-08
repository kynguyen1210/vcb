Public Class rptOpenAccount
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
    Private WithEvents xrLabel4 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel1 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrPictureBox1 As DevExpress.XtraReports.UI.XRPictureBox
    Private WithEvents xrLabel22 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel21 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents PageFooter As DevExpress.XtraReports.UI.PageFooterBand
    Private WithEvents sqlDataSource1 As DevExpress.DataAccess.Sql.SqlDataSource
    Private WithEvents sqlDataSource2 As DevExpress.DataAccess.Sql.SqlDataSource
    Private WithEvents xrLabel10 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel8 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel6 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel7 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel9 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel5 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel3 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel2 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel31 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel32 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel29 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel30 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel27 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel28 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel19 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel20 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel17 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel18 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel15 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel16 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel11 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel12 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel13 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel14 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents xrLabel23 As DevExpress.XtraReports.UI.XRLabel
    Private WithEvents TK As DevExpress.XtraReports.Parameters.Parameter
    Private WithEvents sqlDataSource3 As DevExpress.DataAccess.Sql.SqlDataSource

    'Required by the Designer
    Private components As System.ComponentModel.IContainer

    'NOTE: The following procedure is required by the Designer
    'It can be modified using the Designer.  
    'Do not modify it using the code editor.
    <System.Diagnostics.DebuggerStepThrough()>
    Private Sub InitializeComponent()
        Dim resourceFileName As String = "rptOpenAccount.resx"
        Dim resources As System.Resources.ResourceManager = Global.Resources.rptOpenAccount.ResourceManager
        Me.components = New System.ComponentModel.Container()
        Dim storedProcQuery1 As DevExpress.DataAccess.Sql.StoredProcQuery = New DevExpress.DataAccess.Sql.StoredProcQuery()
        Dim queryParameter1 As DevExpress.DataAccess.Sql.QueryParameter = New DevExpress.DataAccess.Sql.QueryParameter()
        Dim storedProcQuery2 As DevExpress.DataAccess.Sql.StoredProcQuery = New DevExpress.DataAccess.Sql.StoredProcQuery()
        Dim queryParameter2 As DevExpress.DataAccess.Sql.QueryParameter = New DevExpress.DataAccess.Sql.QueryParameter()
        Dim storedProcQuery3 As DevExpress.DataAccess.Sql.StoredProcQuery = New DevExpress.DataAccess.Sql.StoredProcQuery()
        Dim queryParameter3 As DevExpress.DataAccess.Sql.QueryParameter = New DevExpress.DataAccess.Sql.QueryParameter()
        Me.Detail = New DevExpress.XtraReports.UI.DetailBand()
        Me.xrLabel31 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel32 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel29 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel30 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel27 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel28 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel19 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel20 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel17 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel18 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel15 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel16 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel11 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel12 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel13 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel14 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel10 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel8 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel6 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel7 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel9 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel5 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel3 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel2 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel22 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel21 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrLabel4 = New DevExpress.XtraReports.UI.XRLabel()
        Me.xrPictureBox1 = New DevExpress.XtraReports.UI.XRPictureBox()
        Me.xrLabel1 = New DevExpress.XtraReports.UI.XRLabel()
        Me.TopMargin = New DevExpress.XtraReports.UI.TopMarginBand()
        Me.BottomMargin = New DevExpress.XtraReports.UI.BottomMarginBand()
        Me.PageFooter = New DevExpress.XtraReports.UI.PageFooterBand()
        Me.sqlDataSource1 = New DevExpress.DataAccess.Sql.SqlDataSource(Me.components)
        Me.sqlDataSource2 = New DevExpress.DataAccess.Sql.SqlDataSource(Me.components)
        Me.TK = New DevExpress.XtraReports.Parameters.Parameter()
        Me.sqlDataSource3 = New DevExpress.DataAccess.Sql.SqlDataSource(Me.components)
        Me.xrLabel23 = New DevExpress.XtraReports.UI.XRLabel()
        CType(Me, System.ComponentModel.ISupportInitialize).BeginInit()
        '
        'Detail
        '
        Me.Detail.Controls.AddRange(New DevExpress.XtraReports.UI.XRControl() {Me.xrLabel23, Me.xrLabel31, Me.xrLabel32, Me.xrLabel29, Me.xrLabel30, Me.xrLabel27, Me.xrLabel28, Me.xrLabel19, Me.xrLabel20, Me.xrLabel17, Me.xrLabel18, Me.xrLabel15, Me.xrLabel16, Me.xrLabel11, Me.xrLabel12, Me.xrLabel13, Me.xrLabel14, Me.xrLabel10, Me.xrLabel8, Me.xrLabel6, Me.xrLabel7, Me.xrLabel9, Me.xrLabel5, Me.xrLabel3, Me.xrLabel2, Me.xrLabel22, Me.xrLabel21, Me.xrLabel4, Me.xrPictureBox1, Me.xrLabel1})
        Me.Detail.Dpi = 100.0!
        Me.Detail.HeightF = 1170.125!
        Me.Detail.Name = "Detail"
        Me.Detail.Padding = New DevExpress.XtraPrinting.PaddingInfo(0, 0, 0, 0, 100.0!)
        Me.Detail.TextAlignment = DevExpress.XtraPrinting.TextAlignment.TopLeft
        '
        'xrLabel31
        '
        Me.xrLabel31.Dpi = 100.0!
        Me.xrLabel31.LocationFloat = New DevExpress.Utils.PointFloat(41.08334!, 386.0625!)
        Me.xrLabel31.Name = "xrLabel31"
        Me.xrLabel31.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel31.SizeF = New System.Drawing.SizeF(161.1668!, 23.0!)
        Me.xrLabel31.StylePriority.UseTextAlignment = False
        Me.xrLabel31.Text = "Ngày tất toán (Closing date)"
        Me.xrLabel31.TextAlignment = DevExpress.XtraPrinting.TextAlignment.MiddleLeft
        '
        'xrLabel32
        '
        Me.xrLabel32.BorderDashStyle = DevExpress.XtraPrinting.BorderDashStyle.Dot
        Me.xrLabel32.Borders = DevExpress.XtraPrinting.BorderSide.Bottom
        Me.xrLabel32.DataBindings.AddRange(New DevExpress.XtraReports.UI.XRBinding() {New DevExpress.XtraReports.UI.XRBinding("Text", Nothing, "rpt_B_SIL_TL_SAVING.ClosingDate", "{0:dd/MM/yyyy}")})
        Me.xrLabel32.Dpi = 100.0!
        Me.xrLabel32.LocationFloat = New DevExpress.Utils.PointFloat(202.2502!, 386.0625!)
        Me.xrLabel32.Name = "xrLabel32"
        Me.xrLabel32.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel32.SizeF = New System.Drawing.SizeF(547.8334!, 23.0!)
        Me.xrLabel32.StylePriority.UseBorderDashStyle = False
        Me.xrLabel32.StylePriority.UseBorders = False
        Me.xrLabel32.StylePriority.UseTextAlignment = False
        Me.xrLabel32.TextAlignment = DevExpress.XtraPrinting.TextAlignment.TopCenter
        '
        'xrLabel29
        '
        Me.xrLabel29.Dpi = 100.0!
        Me.xrLabel29.LocationFloat = New DevExpress.Utils.PointFloat(415.1251!, 352.7292!)
        Me.xrLabel29.Name = "xrLabel29"
        Me.xrLabel29.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel29.SizeF = New System.Drawing.SizeF(147.8751!, 23.0!)
        Me.xrLabel29.StylePriority.UseTextAlignment = False
        Me.xrLabel29.Text = "Ngày đến hạn (Due date)"
        Me.xrLabel29.TextAlignment = DevExpress.XtraPrinting.TextAlignment.MiddleLeft
        '
        'xrLabel30
        '
        Me.xrLabel30.BorderDashStyle = DevExpress.XtraPrinting.BorderDashStyle.Dot
        Me.xrLabel30.Borders = DevExpress.XtraPrinting.BorderSide.Bottom
        Me.xrLabel30.DataBindings.AddRange(New DevExpress.XtraReports.UI.XRBinding() {New DevExpress.XtraReports.UI.XRBinding("Text", Nothing, "rpt_B_SIL_TL_SAVING.DueDate", "{0:dd/MM/yyyy}")})
        Me.xrLabel30.Dpi = 100.0!
        Me.xrLabel30.LocationFloat = New DevExpress.Utils.PointFloat(563.333!, 352.7292!)
        Me.xrLabel30.Name = "xrLabel30"
        Me.xrLabel30.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel30.SizeF = New System.Drawing.SizeF(187.6254!, 23.0!)
        Me.xrLabel30.StylePriority.UseBorderDashStyle = False
        Me.xrLabel30.StylePriority.UseBorders = False
        Me.xrLabel30.StylePriority.UseTextAlignment = False
        Me.xrLabel30.TextAlignment = DevExpress.XtraPrinting.TextAlignment.TopCenter
        '
        'xrLabel27
        '
        Me.xrLabel27.Dpi = 100.0!
        Me.xrLabel27.LocationFloat = New DevExpress.Utils.PointFloat(40.49992!, 352.7292!)
        Me.xrLabel27.Name = "xrLabel27"
        Me.xrLabel27.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel27.SizeF = New System.Drawing.SizeF(147.8751!, 23.0!)
        Me.xrLabel27.StylePriority.UseTextAlignment = False
        Me.xrLabel27.Text = "Ngày phát hành  (Iss date)"
        Me.xrLabel27.TextAlignment = DevExpress.XtraPrinting.TextAlignment.MiddleLeft
        '
        'xrLabel28
        '
        Me.xrLabel28.BorderDashStyle = DevExpress.XtraPrinting.BorderDashStyle.Dot
        Me.xrLabel28.Borders = DevExpress.XtraPrinting.BorderSide.Bottom
        Me.xrLabel28.DataBindings.AddRange(New DevExpress.XtraReports.UI.XRBinding() {New DevExpress.XtraReports.UI.XRBinding("Text", Nothing, "rpt_B_SIL_TL_SAVING.TranDate", "{0:dd/MM/yyyy}")})
        Me.xrLabel28.Dpi = 100.0!
        Me.xrLabel28.LocationFloat = New DevExpress.Utils.PointFloat(201.3751!, 352.7292!)
        Me.xrLabel28.Name = "xrLabel28"
        Me.xrLabel28.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel28.SizeF = New System.Drawing.SizeF(198.7084!, 23.0!)
        Me.xrLabel28.StylePriority.UseBorderDashStyle = False
        Me.xrLabel28.StylePriority.UseBorders = False
        Me.xrLabel28.StylePriority.UseTextAlignment = False
        Me.xrLabel28.TextAlignment = DevExpress.XtraPrinting.TextAlignment.TopCenter
        '
        'xrLabel19
        '
        Me.xrLabel19.Dpi = 100.0!
        Me.xrLabel19.LocationFloat = New DevExpress.Utils.PointFloat(415.1251!, 283.9792!)
        Me.xrLabel19.Name = "xrLabel19"
        Me.xrLabel19.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel19.SizeF = New System.Drawing.SizeF(130.5001!, 23.0!)
        Me.xrLabel19.StylePriority.UseTextAlignment = False
        Me.xrLabel19.Text = "Nơi cấp (Issue Place)"
        Me.xrLabel19.TextAlignment = DevExpress.XtraPrinting.TextAlignment.TopCenter
        '
        'xrLabel20
        '
        Me.xrLabel20.BorderDashStyle = DevExpress.XtraPrinting.BorderDashStyle.Dot
        Me.xrLabel20.Borders = DevExpress.XtraPrinting.BorderSide.Bottom
        Me.xrLabel20.DataBindings.AddRange(New DevExpress.XtraReports.UI.XRBinding() {New DevExpress.XtraReports.UI.XRBinding("Text", Nothing, "rpt_B_SIL_TL_SAVING.DOC_ISSUE_PLACE")})
        Me.xrLabel20.Dpi = 100.0!
        Me.xrLabel20.LocationFloat = New DevExpress.Utils.PointFloat(545.9167!, 283.9792!)
        Me.xrLabel20.Name = "xrLabel20"
        Me.xrLabel20.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel20.SizeF = New System.Drawing.SizeF(204.4583!, 23.0!)
        Me.xrLabel20.StylePriority.UseBorderDashStyle = False
        Me.xrLabel20.StylePriority.UseBorders = False
        Me.xrLabel20.StylePriority.UseTextAlignment = False
        Me.xrLabel20.TextAlignment = DevExpress.XtraPrinting.TextAlignment.TopCenter
        '
        'xrLabel17
        '
        Me.xrLabel17.Dpi = 100.0!
        Me.xrLabel17.LocationFloat = New DevExpress.Utils.PointFloat(40.20832!, 317.3125!)
        Me.xrLabel17.Name = "xrLabel17"
        Me.xrLabel17.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel17.SizeF = New System.Drawing.SizeF(128.2501!, 23.0!)
        Me.xrLabel17.StylePriority.UseTextAlignment = False
        Me.xrLabel17.Text = "Địa chỉ (Address)"
        Me.xrLabel17.TextAlignment = DevExpress.XtraPrinting.TextAlignment.MiddleLeft
        '
        'xrLabel18
        '
        Me.xrLabel18.BorderDashStyle = DevExpress.XtraPrinting.BorderDashStyle.Dot
        Me.xrLabel18.Borders = DevExpress.XtraPrinting.BorderSide.Bottom
        Me.xrLabel18.DataBindings.AddRange(New DevExpress.XtraReports.UI.XRBinding() {New DevExpress.XtraReports.UI.XRBinding("Text", Nothing, "rpt_B_SIL_TL_SAVING.Address")})
        Me.xrLabel18.Dpi = 100.0!
        Me.xrLabel18.LocationFloat = New DevExpress.Utils.PointFloat(173.0833!, 317.3125!)
        Me.xrLabel18.Name = "xrLabel18"
        Me.xrLabel18.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel18.SizeF = New System.Drawing.SizeF(577.2917!, 23.0!)
        Me.xrLabel18.StylePriority.UseBorderDashStyle = False
        Me.xrLabel18.StylePriority.UseBorders = False
        Me.xrLabel18.StylePriority.UseTextAlignment = False
        Me.xrLabel18.TextAlignment = DevExpress.XtraPrinting.TextAlignment.MiddleLeft
        '
        'xrLabel15
        '
        Me.xrLabel15.Dpi = 100.0!
        Me.xrLabel15.LocationFloat = New DevExpress.Utils.PointFloat(40.20831!, 283.9792!)
        Me.xrLabel15.Name = "xrLabel15"
        Me.xrLabel15.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel15.SizeF = New System.Drawing.SizeF(128.2501!, 23.0!)
        Me.xrLabel15.StylePriority.UseTextAlignment = False
        Me.xrLabel15.Text = "Ngày cấp (Issue Date)"
        Me.xrLabel15.TextAlignment = DevExpress.XtraPrinting.TextAlignment.TopCenter
        '
        'xrLabel16
        '
        Me.xrLabel16.BorderDashStyle = DevExpress.XtraPrinting.BorderDashStyle.Dot
        Me.xrLabel16.Borders = DevExpress.XtraPrinting.BorderSide.Bottom
        Me.xrLabel16.DataBindings.AddRange(New DevExpress.XtraReports.UI.XRBinding() {New DevExpress.XtraReports.UI.XRBinding("Text", Nothing, "rpt_B_SIL_TL_SAVING.DOC_ISSUE_DATE", "{0:dd/MM/yyyy}")})
        Me.xrLabel16.Dpi = 100.0!
        Me.xrLabel16.LocationFloat = New DevExpress.Utils.PointFloat(172.7917!, 283.9792!)
        Me.xrLabel16.Name = "xrLabel16"
        Me.xrLabel16.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel16.SizeF = New System.Drawing.SizeF(227.2918!, 23.0!)
        Me.xrLabel16.StylePriority.UseBorderDashStyle = False
        Me.xrLabel16.StylePriority.UseBorders = False
        Me.xrLabel16.StylePriority.UseTextAlignment = False
        Me.xrLabel16.TextAlignment = DevExpress.XtraPrinting.TextAlignment.TopCenter
        '
        'xrLabel11
        '
        Me.xrLabel11.Dpi = 100.0!
        Me.xrLabel11.LocationFloat = New DevExpress.Utils.PointFloat(41.375!, 214.75!)
        Me.xrLabel11.Name = "xrLabel11"
        Me.xrLabel11.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel11.SizeF = New System.Drawing.SizeF(147.0001!, 23.0!)
        Me.xrLabel11.StylePriority.UseTextAlignment = False
        Me.xrLabel11.Text = "Tên khách hàng (Name)"
        Me.xrLabel11.TextAlignment = DevExpress.XtraPrinting.TextAlignment.MiddleLeft
        '
        'xrLabel12
        '
        Me.xrLabel12.BorderDashStyle = DevExpress.XtraPrinting.BorderDashStyle.Dot
        Me.xrLabel12.Borders = DevExpress.XtraPrinting.BorderSide.Bottom
        Me.xrLabel12.DataBindings.AddRange(New DevExpress.XtraReports.UI.XRBinding() {New DevExpress.XtraReports.UI.XRBinding("Text", Nothing, "rpt_B_SIL_TL_SAVING.CFSNME")})
        Me.xrLabel12.Dpi = 100.0!
        Me.xrLabel12.LocationFloat = New DevExpress.Utils.PointFloat(201.6667!, 214.75!)
        Me.xrLabel12.Name = "xrLabel12"
        Me.xrLabel12.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel12.SizeF = New System.Drawing.SizeF(549.0001!, 23.0!)
        Me.xrLabel12.StylePriority.UseBorderDashStyle = False
        Me.xrLabel12.StylePriority.UseBorders = False
        Me.xrLabel12.StylePriority.UseTextAlignment = False
        Me.xrLabel12.TextAlignment = DevExpress.XtraPrinting.TextAlignment.MiddleLeft
        '
        'xrLabel13
        '
        Me.xrLabel13.Dpi = 100.0!
        Me.xrLabel13.LocationFloat = New DevExpress.Utils.PointFloat(41.375!, 249.125!)
        Me.xrLabel13.Name = "xrLabel13"
        Me.xrLabel13.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel13.SizeF = New System.Drawing.SizeF(230.5!, 23.0!)
        Me.xrLabel13.StylePriority.UseTextAlignment = False
        Me.xrLabel13.Text = "Số CMND/CCCD/Hộ chiếu (ID/PP No.)"
        Me.xrLabel13.TextAlignment = DevExpress.XtraPrinting.TextAlignment.TopCenter
        '
        'xrLabel14
        '
        Me.xrLabel14.BorderDashStyle = DevExpress.XtraPrinting.BorderDashStyle.Dot
        Me.xrLabel14.Borders = DevExpress.XtraPrinting.BorderSide.Bottom
        Me.xrLabel14.DataBindings.AddRange(New DevExpress.XtraReports.UI.XRBinding() {New DevExpress.XtraReports.UI.XRBinding("Text", Nothing, "rpt_B_SIL_TL_SAVING.DOCID")})
        Me.xrLabel14.Dpi = 100.0!
        Me.xrLabel14.LocationFloat = New DevExpress.Utils.PointFloat(272.375!, 249.125!)
        Me.xrLabel14.Name = "xrLabel14"
        Me.xrLabel14.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel14.SizeF = New System.Drawing.SizeF(478.2918!, 23.0!)
        Me.xrLabel14.StylePriority.UseBorderDashStyle = False
        Me.xrLabel14.StylePriority.UseBorders = False
        Me.xrLabel14.StylePriority.UseTextAlignment = False
        Me.xrLabel14.TextAlignment = DevExpress.XtraPrinting.TextAlignment.TopCenter
        '
        'xrLabel10
        '
        Me.xrLabel10.BorderDashStyle = DevExpress.XtraPrinting.BorderDashStyle.Dot
        Me.xrLabel10.Borders = DevExpress.XtraPrinting.BorderSide.Bottom
        Me.xrLabel10.DataBindings.AddRange(New DevExpress.XtraReports.UI.XRBinding() {New DevExpress.XtraReports.UI.XRBinding("Text", Nothing, "rpt_B_SIL_TL_SAVING.NT4")})
        Me.xrLabel10.Dpi = 100.0!
        Me.xrLabel10.LocationFloat = New DevExpress.Utils.PointFloat(173.0833!, 181.3333!)
        Me.xrLabel10.Name = "xrLabel10"
        Me.xrLabel10.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel10.SizeF = New System.Drawing.SizeF(204.4583!, 23.0!)
        Me.xrLabel10.StylePriority.UseBorderDashStyle = False
        Me.xrLabel10.StylePriority.UseBorders = False
        Me.xrLabel10.StylePriority.UseTextAlignment = False
        Me.xrLabel10.TextAlignment = DevExpress.XtraPrinting.TextAlignment.TopCenter
        '
        'xrLabel8
        '
        Me.xrLabel8.BorderDashStyle = DevExpress.XtraPrinting.BorderDashStyle.Dot
        Me.xrLabel8.Borders = DevExpress.XtraPrinting.BorderSide.Bottom
        Me.xrLabel8.DataBindings.AddRange(New DevExpress.XtraReports.UI.XRBinding() {New DevExpress.XtraReports.UI.XRBinding("Text", Nothing, "rpt_B_SIL_TL_SAVING.CFNO")})
        Me.xrLabel8.Dpi = 100.0!
        Me.xrLabel8.LocationFloat = New DevExpress.Utils.PointFloat(546.5!, 148.9583!)
        Me.xrLabel8.Name = "xrLabel8"
        Me.xrLabel8.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel8.SizeF = New System.Drawing.SizeF(204.4583!, 23.0!)
        Me.xrLabel8.StylePriority.UseBorderDashStyle = False
        Me.xrLabel8.StylePriority.UseBorders = False
        Me.xrLabel8.StylePriority.UseTextAlignment = False
        Me.xrLabel8.TextAlignment = DevExpress.XtraPrinting.TextAlignment.TopCenter
        '
        'xrLabel6
        '
        Me.xrLabel6.BorderDashStyle = DevExpress.XtraPrinting.BorderDashStyle.Dot
        Me.xrLabel6.Borders = DevExpress.XtraPrinting.BorderSide.Bottom
        Me.xrLabel6.DataBindings.AddRange(New DevExpress.XtraReports.UI.XRBinding() {New DevExpress.XtraReports.UI.XRBinding("Text", Nothing, "rpt_B_SIL_TL_SAVING.Maturity")})
        Me.xrLabel6.Dpi = 100.0!
        Me.xrLabel6.LocationFloat = New DevExpress.Utils.PointFloat(546.5!, 181.3333!)
        Me.xrLabel6.Name = "xrLabel6"
        Me.xrLabel6.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel6.SizeF = New System.Drawing.SizeF(54.45831!, 23.0!)
        Me.xrLabel6.StylePriority.UseBorderDashStyle = False
        Me.xrLabel6.StylePriority.UseBorders = False
        Me.xrLabel6.StylePriority.UseTextAlignment = False
        Me.xrLabel6.TextAlignment = DevExpress.XtraPrinting.TextAlignment.MiddleCenter
        '
        'xrLabel7
        '
        Me.xrLabel7.Dpi = 100.0!
        Me.xrLabel7.LocationFloat = New DevExpress.Utils.PointFloat(41.375!, 181.3333!)
        Me.xrLabel7.Name = "xrLabel7"
        Me.xrLabel7.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel7.SizeF = New System.Drawing.SizeF(115.9167!, 23.0!)
        Me.xrLabel7.StylePriority.UseTextAlignment = False
        Me.xrLabel7.Text = "Loại tiền (CCY)"
        Me.xrLabel7.TextAlignment = DevExpress.XtraPrinting.TextAlignment.MiddleLeft
        '
        'xrLabel9
        '
        Me.xrLabel9.Dpi = 100.0!
        Me.xrLabel9.LocationFloat = New DevExpress.Utils.PointFloat(430.5833!, 181.3333!)
        Me.xrLabel9.Name = "xrLabel9"
        Me.xrLabel9.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel9.SizeF = New System.Drawing.SizeF(115.9167!, 23.0!)
        Me.xrLabel9.StylePriority.UseTextAlignment = False
        Me.xrLabel9.Text = "Kỳ hạn (Term)"
        Me.xrLabel9.TextAlignment = DevExpress.XtraPrinting.TextAlignment.TopCenter
        '
        'xrLabel5
        '
        Me.xrLabel5.Dpi = 100.0!
        Me.xrLabel5.LocationFloat = New DevExpress.Utils.PointFloat(430.5833!, 148.9583!)
        Me.xrLabel5.Name = "xrLabel5"
        Me.xrLabel5.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel5.SizeF = New System.Drawing.SizeF(115.9167!, 23.0!)
        Me.xrLabel5.StylePriority.UseTextAlignment = False
        Me.xrLabel5.Text = "Số CIF (CIF No)"
        Me.xrLabel5.TextAlignment = DevExpress.XtraPrinting.TextAlignment.TopCenter
        '
        'xrLabel3
        '
        Me.xrLabel3.BorderDashStyle = DevExpress.XtraPrinting.BorderDashStyle.Dot
        Me.xrLabel3.Borders = DevExpress.XtraPrinting.BorderSide.Bottom
        Me.xrLabel3.DataBindings.AddRange(New DevExpress.XtraReports.UI.XRBinding() {New DevExpress.XtraReports.UI.XRBinding("Text", Nothing, "rpt_B_SIL_TL_SAVING.TK")})
        Me.xrLabel3.Dpi = 100.0!
        Me.xrLabel3.LocationFloat = New DevExpress.Utils.PointFloat(173.0833!, 148.9583!)
        Me.xrLabel3.Name = "xrLabel3"
        Me.xrLabel3.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel3.SizeF = New System.Drawing.SizeF(204.4583!, 23.0!)
        Me.xrLabel3.StylePriority.UseBorderDashStyle = False
        Me.xrLabel3.StylePriority.UseBorders = False
        Me.xrLabel3.StylePriority.UseTextAlignment = False
        Me.xrLabel3.TextAlignment = DevExpress.XtraPrinting.TextAlignment.TopCenter
        '
        'xrLabel2
        '
        Me.xrLabel2.Dpi = 100.0!
        Me.xrLabel2.LocationFloat = New DevExpress.Utils.PointFloat(41.08334!, 148.9583!)
        Me.xrLabel2.Name = "xrLabel2"
        Me.xrLabel2.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel2.SizeF = New System.Drawing.SizeF(116.2084!, 23.0!)
        Me.xrLabel2.StylePriority.UseTextAlignment = False
        Me.xrLabel2.Text = "Số thẻ (No)"
        Me.xrLabel2.TextAlignment = DevExpress.XtraPrinting.TextAlignment.MiddleLeft
        '
        'xrLabel22
        '
        Me.xrLabel22.Dpi = 100.0!
        Me.xrLabel22.Font = New System.Drawing.Font("Times New Roman", 9.75!, System.Drawing.FontStyle.Bold)
        Me.xrLabel22.LocationFloat = New DevExpress.Utils.PointFloat(483.8749!, 439.6249!)
        Me.xrLabel22.Multiline = True
        Me.xrLabel22.Name = "xrLabel22"
        Me.xrLabel22.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel22.SizeF = New System.Drawing.SizeF(266.7919!, 35.50003!)
        Me.xrLabel22.StylePriority.UseFont = False
        Me.xrLabel22.StylePriority.UseTextAlignment = False
        Me.xrLabel22.Text = "Xác nhận của chi nhánh tất toán" & Global.Microsoft.VisualBasic.ChrW(13) & Global.Microsoft.VisualBasic.ChrW(10) & "Confirmation of Closing Branch"
        Me.xrLabel22.TextAlignment = DevExpress.XtraPrinting.TextAlignment.TopCenter
        '
        'xrLabel21
        '
        Me.xrLabel21.Dpi = 100.0!
        Me.xrLabel21.Font = New System.Drawing.Font("Times New Roman", 9.75!, System.Drawing.FontStyle.Bold)
        Me.xrLabel21.LocationFloat = New DevExpress.Utils.PointFloat(53.95835!, 439.6249!)
        Me.xrLabel21.Multiline = True
        Me.xrLabel21.Name = "xrLabel21"
        Me.xrLabel21.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel21.SizeF = New System.Drawing.SizeF(285.7083!, 35.50003!)
        Me.xrLabel21.StylePriority.UseFont = False
        Me.xrLabel21.StylePriority.UseTextAlignment = False
        Me.xrLabel21.Text = "Xác nhận của chi nhánh phát hành" & Global.Microsoft.VisualBasic.ChrW(13) & Global.Microsoft.VisualBasic.ChrW(10) & "Confirmation of Issue Branch"
        Me.xrLabel21.TextAlignment = DevExpress.XtraPrinting.TextAlignment.TopCenter
        '
        'xrLabel4
        '
        Me.xrLabel4.Dpi = 100.0!
        Me.xrLabel4.Font = New System.Drawing.Font("Times New Roman", 12.75!, System.Drawing.FontStyle.Bold, System.Drawing.GraphicsUnit.Point, CType(0, Byte))
        Me.xrLabel4.LocationFloat = New DevExpress.Utils.PointFloat(272.6667!, 84.54164!)
        Me.xrLabel4.Name = "xrLabel4"
        Me.xrLabel4.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel4.SizeF = New System.Drawing.SizeF(409.125!, 22.99999!)
        Me.xrLabel4.StylePriority.UseFont = False
        Me.xrLabel4.StylePriority.UseTextAlignment = False
        Me.xrLabel4.Text = "THẺ TIẾT KIỆM CÓ KỲ HẠN"
        Me.xrLabel4.TextAlignment = DevExpress.XtraPrinting.TextAlignment.MiddleCenter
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
        Me.xrLabel1.Font = New System.Drawing.Font("Verdana", 9.75!, System.Drawing.FontStyle.Bold, System.Drawing.GraphicsUnit.Point, CType(0, Byte))
        Me.xrLabel1.LocationFloat = New DevExpress.Utils.PointFloat(251.8333!, 10.00001!)
        Me.xrLabel1.Multiline = True
        Me.xrLabel1.Name = "xrLabel1"
        Me.xrLabel1.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel1.SizeF = New System.Drawing.SizeF(532.9999!, 47.83331!)
        Me.xrLabel1.StylePriority.UseFont = False
        Me.xrLabel1.StylePriority.UseTextAlignment = False
        Me.xrLabel1.Text = "NGÂN HÀNG NGOẠI THƯƠNG VIỆT NAM" & Global.Microsoft.VisualBasic.ChrW(13) & Global.Microsoft.VisualBasic.ChrW(10) & "JOINT STOCK COMMERCIAL BANK FOR FOREIGN TRADE OF" &
    " VIET NAM"
        Me.xrLabel1.TextAlignment = DevExpress.XtraPrinting.TextAlignment.TopCenter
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
        storedProcQuery2.Name = "rpt_B_SIL_TL_CloseAcc"
        queryParameter2.Name = "@TK"
        queryParameter2.Type = GetType(DevExpress.DataAccess.Expression)
        queryParameter2.Value = New DevExpress.DataAccess.Expression("[Parameters.ID]", GetType(String))
        storedProcQuery2.Parameters.Add(queryParameter2)
        storedProcQuery2.StoredProcName = "rpt_B_SIL_TL_CloseAcc"
        Me.sqlDataSource2.Queries.AddRange(New DevExpress.DataAccess.Sql.SqlQuery() {storedProcQuery2})
        Me.sqlDataSource2.ResultSchemaSerializable = resources.GetString("sqlDataSource2.ResultSchemaSerializable")
        '
        'TK
        '
        Me.TK.Name = "TK"
        '
        'sqlDataSource3
        '
        Me.sqlDataSource3.ConnectionName = "PortalConnectionString"
        Me.sqlDataSource3.Name = "sqlDataSource3"
        storedProcQuery3.Name = "rpt_B_SIL_TL_SAVING"
        queryParameter3.Name = "@TK"
        queryParameter3.Type = GetType(DevExpress.DataAccess.Expression)
        queryParameter3.Value = New DevExpress.DataAccess.Expression("[Parameters.TK]", GetType(String))
        storedProcQuery3.Parameters.Add(queryParameter3)
        storedProcQuery3.StoredProcName = "rpt_B_SIL_TL_SAVING"
        Me.sqlDataSource3.Queries.AddRange(New DevExpress.DataAccess.Sql.SqlQuery() {storedProcQuery3})
        Me.sqlDataSource3.ResultSchemaSerializable = resources.GetString("sqlDataSource3.ResultSchemaSerializable")
        '
        'xrLabel23
        '
        Me.xrLabel23.BorderDashStyle = DevExpress.XtraPrinting.BorderDashStyle.Dot
        Me.xrLabel23.Borders = DevExpress.XtraPrinting.BorderSide.Bottom
        Me.xrLabel23.DataBindings.AddRange(New DevExpress.XtraReports.UI.XRBinding() {New DevExpress.XtraReports.UI.XRBinding("Text", Nothing, "rpt_B_SIL_TL_SAVING.UOM")})
        Me.xrLabel23.Dpi = 100.0!
        Me.xrLabel23.LocationFloat = New DevExpress.Utils.PointFloat(600.9583!, 181.3333!)
        Me.xrLabel23.Name = "xrLabel23"
        Me.xrLabel23.Padding = New DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100.0!)
        Me.xrLabel23.SizeF = New System.Drawing.SizeF(150.2918!, 23.0!)
        Me.xrLabel23.StylePriority.UseBorderDashStyle = False
        Me.xrLabel23.StylePriority.UseBorders = False
        Me.xrLabel23.StylePriority.UseTextAlignment = False
        Me.xrLabel23.TextAlignment = DevExpress.XtraPrinting.TextAlignment.MiddleLeft
        '
        'rptOpenAcc
        '
        Me.Bands.AddRange(New DevExpress.XtraReports.UI.Band() {Me.Detail, Me.TopMargin, Me.BottomMargin, Me.PageFooter})
        Me.ComponentStorage.AddRange(New System.ComponentModel.IComponent() {Me.sqlDataSource1, Me.sqlDataSource2, Me.sqlDataSource3})
        Me.DataMember = "rpt_B_SIL_TL_SAVING"
        Me.DataSource = Me.sqlDataSource3
        Me.Landscape = True
        Me.Margins = New System.Drawing.Printing.Margins(18, 0, 14, 2)
        Me.PageHeight = 583
        Me.PageWidth = 827
        Me.PaperKind = System.Drawing.Printing.PaperKind.A5
        Me.Parameters.AddRange(New DevExpress.XtraReports.Parameters.Parameter() {Me.TK})
        Me.ScriptLanguage = DevExpress.XtraReports.ScriptLanguage.VisualBasic
        Me.ShowPreviewMarginLines = False
        Me.Version = "16.1"
        CType(Me, System.ComponentModel.ISupportInitialize).EndInit()

    End Sub
    Friend WithEvents Detail As DevExpress.XtraReports.UI.DetailBand
    Friend WithEvents TopMargin As DevExpress.XtraReports.UI.TopMarginBand
    Friend WithEvents BottomMargin As DevExpress.XtraReports.UI.BottomMarginBand

    Private Sub rptTRANSC1_ParametersRequestBeforeShow(sender As Object, e As DevExpress.XtraReports.Parameters.ParametersRequestEventArgs) Handles MyBase.ParametersRequestBeforeShow
        Me.RequestParameters = False
        Me.Parameters("TK").Value = HttpContext.Current.Request("objId")
        Me.Parameters("TK").Visible = False
    End Sub

#End Region

End Class