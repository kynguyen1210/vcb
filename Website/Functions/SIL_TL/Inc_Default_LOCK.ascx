<%@ Control Language="VB" AutoEventWireup="false"  Inherits="SV.Portal.UI.Modules.SIL_TL.Inc_Default_LOCK,SV.Portal.UI.Modules" %>
<%@ Register Assembly="DevExpress.XtraCharts.v16.1.Web, Version=16.1.2.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.XtraCharts.Web" TagPrefix="dx" %>
<%@ Register assembly="DevExpress.Web.v16.1, Version=16.1.2.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" namespace="DevExpress.Web" tagprefix="dx" %>
<%@ Register assembly="DevExpress.XtraCharts.v16.1, Version=16.1.2.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" namespace="DevExpress.XtraCharts" tagprefix="cc1" %>


<div class="form-row">
		<div class="form-group col-sm-2">
        <label for="InputTK">Tài khoản</label>
		</div>
		<div class="form-group col-sm-3">
        <asp:TextBox runat="server" id="txtTK" CssClass="form-control" /></div>
        <div class="form-group col-sm-2">
            <label for="inputAddress">Loại tài khoản</label>
		    </div>
		    <div class="form-group col-sm-3">
            <asp:DropDownList runat="server" id="cboTKTYPE" CssClass="form-control" />
        </div>
</div>
<div class="form-row">
		<div class="form-group col-sm-2">
        <label for="InputNT4">Tiền tệ</label>
		</div>
		<div class="form-group col-sm-3">
        <asp:DropDownList runat="server" id="cboNT4" CssClass="form-control" /></div>
<div class="form-group col-sm-2">
        <label for="inputAddress">Khách hàng</label>
		</div>
		<div class="form-group col-sm-3">
        <asp:DropDownList runat="server" id="cboCFNO" CssClass="form-control" />
    </div>
</div>
<div class="form-row">
<div class="form-group col-sm-2">
        <label for="inputAddress">Chu kỳ</label>
		</div>
		<div class="form-group col-sm-3">
        <asp:DropDownList runat="server" id="cboPRDTYP" CssClass="form-control" />
    </div>
    <div class="form-group col-sm-2">
        <label for="inputAddress">Lãi suất</label>
		</div>
		<div class="form-group col-sm-3">
        <asp:DropDownList runat="server" id="cboPRD_LINE" CssClass="form-control" />
    </div>
</div>


<div class="form-row">		
<div class="form-group col-sm-2">
        <label for="inputAddress">Nhân viên giao dịch</label>
		</div>
		<div class="form-group col-sm-3">
        <asp:DropDownList runat="server" id="cboTELLERID" CssClass="form-control" />
    </div>
		<div class="form-group col-sm-2">
        <label for="InputCHINHANH">Chi nhánh</label>
		</div>
		<div class="form-group col-sm-3">
        <asp:DropDownList runat="server" id="cboCHINHANH" CssClass="form-control" /></div>
</div>

<div class="form-row">
<div class="form-group col-sm-2">
        <label for="inputAddress">Tên tài khoản</label>
		</div>
		<div class="form-group col-sm-3">
        <asp:TextBox runat="server" id="txtACCOUNT_TITLE" CssClass="form-control" />
    </div>
		<div class="form-group col-sm-2">
        <label for="InputSHORT_TITLE">Tên ngắn gọn</label>
		</div>
		<div class="form-group col-sm-3">
        <asp:TextBox runat="server" id="txtSHORT_TITLE" CssClass="form-control" /></div>
</div>
<div class="form-row">
<div class="form-group col-sm-2">
        <label for="inputAddress">Mã phí</label>
		</div>
		<div class="form-group col-sm-3">
        <asp:DropDownList runat="server" id="cboCHARGE_CODE" CssClass="form-control" />
    </div>
</div>
<div class="form-row">
		<div class="form-group col-sm-2">
        <label for="InputID_JOINT_HOLDER">Đồng sở hữu</label>
		</div>
		<div class="form-group col-sm-3">
        <asp:TextBox runat="server" id="txtID_JOINT_HOLDER" CssClass="form-control" /></div>
<div class="form-group col-sm-2">
        <label for="inputAddress">Mối quan hệ</label>
		</div>
		<div class="form-group col-sm-3">
        <asp:TextBox runat="server" id="txtRELATION_CODE" CssClass="form-control" />
    </div>
</div>
<div class="form-row">
		<div class="form-group col-sm-2">
        <label for="InputJOINT_NOTE">Ghi chú</label>
		</div>
		<div class="form-group col-sm-8">
        <asp:TextBox runat="server" id="txtJOINT_NOTE" CssClass="form-control" /></div>

</div>


<div class="form-row">
		<div class="form-group col-sm-2">
        <label for="InputSTATUS">Trạng thái</label>
		</div>
		<div class="form-group col-sm-3">
        <asp:DropDownList runat="server" id="cboSTATUS" CssClass="form-control" /></div>
<div class="form-group col-sm-2">
        <label for="inputAddress">Ghi chú</label>
		</div>
		<div class="form-group col-sm-3">
        <asp:TextBox runat="server" id="txtSTATUS_NOTE" CssClass="form-control" />
    </div>
</div>

<div class="form-row">
		<div class="form-group col-sm-2">
        <label for="InputBLOCK_AMOUNT">Lượng tiền bị khóa</label>
		</div>
		<div class="form-group col-sm-3">
        <asp:TextBox runat="server" id="txtBLOCK_AMOUNT" CssClass="form-control" /></div>
<div class="form-group col-sm-2">
        <label for="inputAddress">Ngày khóa</label>
		</div>
		<div class="form-group col-sm-3">
       <dx:ASPxDateEdit runat="server" id="txtBLOCK_STARTDATE" CssClass="form-control" />
    </div>
</div>
<div class="form-row">
		<div class="form-group col-sm-2">
        <label for="InputBLOCK_FINISHDATE">Ngày kết thúc</label>
		</div>
		<div class="form-group col-sm-3">
        <dx:ASPxDateEdit runat="server" id="txtBLOCK_FINISHDATE" CssClass="form-control" /></div>
<div class="form-group col-sm-2">
        <label for="inputAddress">Diễn giải</label>
		</div>
		<div class="form-group col-sm-3">
        <asp:TextBox runat="server" id="txtBLOCK_DESC" CssClass="form-control" />
    </div>
</div>
