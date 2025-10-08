<%@ Control Language="VB" AutoEventWireup="false" CodeFile="Inc_Default.ascx.vb" Inherits="SV.Portal.UI.Functions.SIL_TK.Inc_Default" %>
<%@ Register Assembly="DevExpress.XtraCharts.v16.1.Web, Version=16.1.2.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.XtraCharts.Web" TagPrefix="dx" %>
<%@ Register assembly="DevExpress.Web.v16.1, Version=16.1.2.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" namespace="DevExpress.Web" tagprefix="dx" %>
<%@ Register assembly="DevExpress.XtraCharts.v16.1, Version=16.1.2.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" namespace="DevExpress.XtraCharts" tagprefix="cc1" %>

<div class="form-row">
		<div class="form-group col-sm-1">
        <label for="InputTK">TK</label>
		</div>
		<div class="form-group col-sm-3">
        <asp:TextBox runat="server" id="txtTK" CssClass="form-control" /></div>
<div class="form-group col-sm-1">
        <label for="inputAddress">VCBTYP</label>
		</div>
		<div class="form-group col-sm-3">
        <asp:TextBox runat="server" id="txtVCBTYP" CssClass="form-control" />
    </div>
</div>
<div class="form-row">
		<div class="form-group col-sm-1">
        <label for="InputBNKCOD">BNKCOD</label>
		</div>
		<div class="form-group col-sm-3">
        <asp:TextBox runat="server" id="txtBNKCOD" CssClass="form-control" /></div>
<div class="form-group col-sm-1">
        <label for="inputAddress">BNKTYP</label>
		</div>
		<div class="form-group col-sm-3">
        <asp:TextBox runat="server" id="txtBNKTYP" CssClass="form-control" />
    </div>
</div>