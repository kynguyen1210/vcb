<%@ Control Language="VB" AutoEventWireup="false" CodeFile="Inc_Default.ascx.vb" Inherits="SV.Portal.UI.Functions.SETTING.Inc_Default" %>
<%@ Register Assembly="DevExpress.XtraCharts.v16.1.Web, Version=16.1.2.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.XtraCharts.Web" TagPrefix="dx" %>
<%@ Register assembly="DevExpress.Web.v16.1, Version=16.1.2.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" namespace="DevExpress.Web" tagprefix="dx" %>
<%@ Register assembly="DevExpress.XtraCharts.v16.1, Version=16.1.2.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" namespace="DevExpress.XtraCharts" tagprefix="cc1" %>

<%--<div style="width:33%; float:left;">
    <ul>
        <li><a href='<%=EditURL(TabId, "t=QT") %>'>  Danh mục Quốc gia/Quốc tịch</a></li>
        <li><a href='<%=EditURL(TabId, "t=CITY") %>'>  Danh mục Tỉnh/TP</a></li>
        <li><a href='<%=EditURL(TabId, "t=QUAN") %>'>  Danh mục Quận/huyện</a></li>
        <li><a href='<%=EditURL(TabId, "t=CHINHANH") %>'>  Danh mục Chi nhánh</a></li>
        <li><a href='<%=EditURL(TabId, "t=GT") %>'>  Danh mục giới tính</a></li>
        <li><a href='<%=EditURL(TabId, "t=NGHE") %>'>  Danh mục Lĩnh vực</a></li>
        <li><a href='<%=EditURL(TabId, "t=JOB") %>'>  Danh mục Nghề nghiệp</a></li>
        <li><a href='<%=EditURL(TabId, "t=DOCTYPE") %>'>  Danh mục Loại giấy tờ</a></li>
        <li><a href='<%=EditURL(TabId, "t=TTTN") %>'>  Tình trạng thất nghiệp</a></li>
         <li><a href='<%=EditURL(TabId, "t=TERM") %>'>  Điều khoản</a></li>
   </ul>
</div>
<div style="width:33%; float:left;">
    <ul>
        <li><a href='<%=EditURL(TabId, "t=BANKCODE") %>'>  Danh mục Bank Code</a></li>
        <li><a href='<%=EditURL(TabId, "t=BENCOM_CODE") %>'>  Danh mục mã Bencom</a></li>
        <li><a href='<%=EditURL(TabId, "t=CHEQUE_TYPE") %>'>  Danh mục loại Cheque</a></li>
        <li><a href='<%=EditURL(TabId, "t=COA") %>'>  Danh mục COA</a></li>
        <li><a href='<%=EditURL(TabId, "t=CURR") %>'>  Danh mục Loại tiền</a></li>
        <li><a href='<%=EditURL(TabId, "t=SANPHAM") %>'>  Danh mục kỳ hạn</a></li>
        <li><a href='<%=EditURL(TabId, "t=SUBSP") %>'>  Danh mục lãi suất</a></li>
        <li><a href='<%=EditURL(TabId, "t=ISCHARGE") %>'>Phí dịch vụ</a></li>
         <li><a href='<%=EditURL(TabId, "t=TKTYPE2") %>'>Loại tài khoản</a></li>
        <li><a href='<%=EditURL(TabId, "t=TKLCK") %>'>Tài khoản lãi cuối kỳ</a></li>
        <li><a href='<%=EditURL(TabId, "t=LIMIT") %>'>Hạn mức tài khoản</a></li>
   </ul>
</div>
<div style="width:33%; float:right;">
    <ul>
        <li><a href='<%=EditURL(TabId, "t=ISSCHEDULE") %>'>  Lựa chọn lịch trình</a></li>
        <li><a href='<%=EditURL(TabId, "t=SCHEDULE_TYPE") %>'>  Kiểu lịch trình</a></li>
        <li><a href='<%=EditURL(TabId, "t=NV") %>'>  Danh sách nhân viên</a></li>
        <li><a href='<%=EditURL(TabId, "t=STATUS_CF") %>'>  Trạng thái dòng tiền</a></li>
        <li><a href='<%=EditURL(TabId, "t=TKTYPE1") %>'>  Kiểu tài khoản</a></li>
        <li><a href='<%=EditURL(TabId, "t=TKSTATUS1") %>'>  Trạng thái tài khoản</a></li>
        <li><a href='<%=EditURL(TabId, "t=BPTK1") %>'>  Biểu phí tài khoản</a></li>
        <li><a href='<%=EditURL(TabId, "t=BPTK2") %>'>  Biểu phí giao dịch</a></li>
        <li><a href='<%=EditURL(TabId, "t=DENOMINATION") %>'>  Denomination</a></li>
        <li><a href='<%=EditURL(TabId, "t=WU") %>'>  Tài khoản Westen Union Cash</a></li>
        <li><a href='<%=EditURL(TabId, "t=ROUTE") %>'>  Lựa chọn tái vốn</a></li>
   </ul>
</div>--%>
<div class="form-row" style="padding:10px; width:90%;">
<asp:Repeater  runat="server" ID="rptCategory" DataSourceID="sqlDataSource" >
    <ItemTemplate>        
         <div class="form-group col-4">
             <a href='<%#EditURL(TabId, "t=" & Eval("Code")) %>'>
                 <i class="fab fa-mdb"></i>
                 <%#GetName(Eval("Name"), Eval("Name_en"))%></a>
        </div>
    </ItemTemplate>
</asp:Repeater>
</div>

<asp:SqlDataSource ID="sqlDataSource" ConnectionString="<%$ ConnectionStrings:PortalConnectionString %>" runat="server" 
    SelectCommand="SELECT * from B_Category" SelectCommandType="Text">    
</asp:SqlDataSource> 