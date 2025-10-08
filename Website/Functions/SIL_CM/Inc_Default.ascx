<%@ Control Language="VB" AutoEventWireup="false" CodeFile="Inc_Default.ascx.vb" Inherits="SV.Portal.UI.Functions.SIL_CM.Inc_Default" %>
<%@ Register Assembly="DevExpress.XtraCharts.v16.1.Web, Version=16.1.2.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.XtraCharts.Web" TagPrefix="dx" %>
<%@ Register assembly="DevExpress.Web.v16.1, Version=16.1.2.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" namespace="DevExpress.Web" tagprefix="dx" %>
<%@ Register assembly="DevExpress.XtraCharts.v16.1, Version=16.1.2.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" namespace="DevExpress.XtraCharts" tagprefix="cc1" %>

 <div class="form-row">
        <div class="form-group col-sm-2">
        <label for="InputTK">Số tài khoản</label>
        </div>
      <div class="form-group col-sm-3">
        <asp:TextBox runat="server" id="txtTK" CssClass="form-control" />
      </div>
        <div class="form-group col-sm-2">
        <label for="inputInfor">Loại tài khoản</label>
        </div>
        <div class="form-group col-sm-3">
        <asp:TextBox runat="server" id="txtTKTYPE" CssClass="form-control"  />
        </div>
</div>
<div class="form-row">
    <div class="form-group col-sm-2">
        <label for="InputNT4">Loại ngoại tệ</label>
    </div>
      <div class="form-group col-sm-3">
        <asp:TextBox runat="server" id="txtNT4" CssClass="form-control"  /></div>
    <div class="form-group col-sm-2">
        <label for="inputInfor">Hợp đồng vay</label>
    </div>
      <div class="form-group col-sm-3">
        <asp:TextBox runat="server" id="txtAFCPNO" CssClass="form-control"  />
    </div>
</div>
<div class="form-row">
    <div class="form-group col-sm-2">
        <label for="InputTERM">Thời hạn</label>
    </div>
      <div class="form-group col-sm-3">
        <asp:TextBox runat="server" id="txtTERM" CssClass="form-control"  /></div>
    <div class="form-group col-sm-2">
        <label for="inputInfor">Kiểu thời hạn</label>
    </div>
      <div class="form-group col-sm-3">
        <asp:TextBox runat="server" id="txtDORM" CssClass="form-control"  />
    </div>
</div>
<div class="form-row">
    <div class="form-group col-sm-2">
        <label for="InputNPDD">Ngày hạn gốc</label>
    </div>
      <div class="form-group col-sm-3">
        <dx:ASPxDateEdit runat="server" id="txtNPDD" CssClass="form-control"  /></div>
    <div class="form-group col-sm-2">
        <label for="inputInfor">NIPDD</label>
    </div>
      <div class="form-group col-sm-3">
        <dx:ASPxDateEdit runat="server" id="txtNIPDD" CssClass="form-control"  />
    </div>
</div>
<div class="form-row">
    <div class="form-group col-sm-2">
        <label for="InputMATDAT">Ngày hạn cuối</label>
        </div>
      <div class="form-group col-sm-3">
        <dx:ASPxDateEdit runat="server" id="txtMATDAT" CssClass="form-control"  /></div>
    <div class="form-group col-sm-2">
        <label for="inputInfor">Mã cán bộ</label>
    </div>
      <div class="form-group col-sm-3">
        <asp:TextBox runat="server" id="txtOFFICR" CssClass="form-control"  />
    </div>
</div>
<div class="form-row">
    <div class="form-group col-sm-2">
        <label for="InputGLGRUP">Mã nhóm tài khoản tổng</label>
        </div>
      <div class="form-group col-sm-3">
        <asp:TextBox runat="server" id="txtGLGRUP" CssClass="form-control"  /></div>
<div class="form-group col-sm-2">
        <label for="inputInfor">Hạn mức tài khoản</label>
    </div>
      <div class="form-group col-sm-3">
        <asp:TextBox runat="server" id="txtXRLIMT" CssClass="form-control"  />
    </div>
</div>
<div class="form-row">
    <div class="form-group col-sm-2">
        <label for="InputIFREQ">Tần số trả lãi</label>
        </div>
      <div class="form-group col-sm-3">
        <asp:TextBox runat="server" id="txtIFREQ" CssClass="form-control"  /></div>
<div class="form-group col-sm-2">
        <label for="inputInfor">Ngày đáo hạn lãi trước</label>
    </div>
      <div class="form-group col-sm-3">
        <asp:TextBox runat="server" id="txtPIPDD" CssClass="form-control"  />
    </div>
</div>
<div class="form-row">
    <div class="form-group col-sm-2">
        <label for="InputDEPTCD">Mã phòng</label>
    </div>
      <div class="form-group col-sm-3">
        <asp:TextBox runat="server" id="txtDEPTCD" CssClass="form-control"  /></div>
<div class="form-group col-sm-2">
        <label for="inputInfor">Mã mặt hàng</label>
    </div>
      <div class="form-group col-sm-3">
        <asp:TextBox runat="server" id="txtGOODCD" CssClass="form-control"  />
    </div>
</div>
<div class="form-row">
    <div class="form-group col-sm-2">
        <label for="InputUNDLIE">Khoanh FD</label>
        </div>
      <div class="form-group col-sm-3">
        <asp:TextBox runat="server" id="txtUNDLIE" CssClass="form-control"  /></div>
<div class="form-group col-sm-2">
        <label for="inputInfor">Vay luân chuyển</label>
    </div>
      <div class="form-group col-sm-3">
        <asp:TextBox runat="server" id="txtREVOLV" CssClass="form-control"  />
    </div>
</div>
<div class="form-row">
    <div class="form-group col-sm-2">
        <label for="InputXDRINT">Lãi treo FD</label>
        </div>
      <div class="form-group col-sm-3">
        <asp:TextBox runat="server" id="txtXDRINT" CssClass="form-control" /></div>
<div class="form-group col-sm-2">
        <label for="inputInfor">Ngày khoanh FD</label>
    </div>
      <div class="form-group col-sm-3">
        <asp:TextBox runat="server" id="txtDATEFD" CssClass="form-control" />
    </div>
</div>
<div class="form-row">
    <div class="form-group col-sm-2">
        <label for="InputXILINT">BILLED INT AMT</label>
        </div>
      <div class="form-group col-sm-3">
        <asp:TextBox runat="server" id="txtXILINT" CssClass="form-control"  /></div>
<div class="form-group col-sm-2">
        <label for="inputInfor">BILLED LATE CHGS</label>
    </div>
      <div class="form-group col-sm-3">
        <asp:TextBox runat="server" id="txtXILLC" CssClass="form-control"  />
    </div>
</div>