<%@ Control Language="VB" AutoEventWireup="false" CodeFile="Inc_Default.ascx.vb" Inherits="SV.Portal.UI.Functions.SIL_KH.Inc_Default" %>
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
        <label for="inputAddress">TKTYPE</label>
		</div>
		<div class="form-group col-sm-3">
        <asp:TextBox runat="server" id="txtTKTYPE" CssClass="form-control" />
    </div>
</div>
<div class="form-row">
		<div class="form-group col-sm-1">
        <label for="InputNT4">NT4</label>
		</div>
		<div class="form-group col-sm-3">
        <asp:TextBox runat="server" id="txtNT4" CssClass="form-control" /></div>
<div class="form-group col-sm-1">
        <label for="inputAddress">GLTYPE</label>
		</div>
		<div class="form-group col-sm-3">
        <asp:TextBox runat="server" id="txtGLTYPE" CssClass="form-control" />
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
<div class="form-row">
		<div class="form-group col-sm-1">
        <label for="InputCFNO">CFNO</label>
		</div>
		<div class="form-group col-sm-3">
        <asp:TextBox runat="server" id="txtCFNO" CssClass="form-control" /></div>
<div class="form-group col-sm-1">
        <label for="inputAddress">PRDTYP</label>
		</div>
		<div class="form-group col-sm-3">
        <asp:TextBox runat="server" id="txtPRDTYP" CssClass="form-control" />
    </div>
</div>
<div class="form-row">
		<div class="form-group col-sm-1">
        <label for="InputGLGRCD">GLGRCD</label>
		</div>
		<div class="form-group col-sm-3">
        <asp:TextBox runat="server" id="txtGLGRCD" CssClass="form-control" /></div>
<div class="form-group col-sm-1">
        <label for="inputAddress">GLABAL</label>
		</div>
		<div class="form-group col-sm-3">
        <asp:TextBox runat="server" id="txtGLABAL" CssClass="form-control" />
    </div>
</div>
<div class="form-row">
		<div class="form-group col-sm-1">
        <label for="InputVCBOFR">VCBOFR</label>
		</div>
		<div class="form-group col-sm-3">
        <asp:TextBox runat="server" id="txtVCBOFR" CssClass="form-control" /></div>
<div class="form-group col-sm-1">
        <label for="inputAddress">CFCUST</label>
		</div>
		<div class="form-group col-sm-3">
        <asp:TextBox runat="server" id="txtCFCUST" CssClass="form-control" />
    </div>
</div>
<div class="form-row">
		<div class="form-group col-sm-1">
        <label for="InputCFCLSL">CFCLSL</label>
		</div>
		<div class="form-group col-sm-3">
        <asp:TextBox runat="server" id="txtCFCLSL" CssClass="form-control" /></div>
<div class="form-group col-sm-1">
        <label for="inputAddress">RSVCHA1</label>
		</div>
		<div class="form-group col-sm-3">
        <asp:TextBox runat="server" id="txtRSVCHA1" CssClass="form-control" />
    </div>
</div>
<div class="form-row">
		<div class="form-group col-sm-1">
        <label for="InputRSVCHA2">RSVCHA2</label>
		</div>
		<div class="form-group col-sm-3">
        <asp:TextBox runat="server" id="txtRSVCHA2" CssClass="form-control" /></div>
<div class="form-group col-sm-1">
        <label for="inputAddress">RSVCHA3</label>
		</div>
		<div class="form-group col-sm-3">
        <asp:TextBox runat="server" id="txtRSVCHA3" CssClass="form-control" />
    </div>
</div>
<div class="form-row">
		<div class="form-group col-sm-1">
        <label for="InputRSVCHA4">RSVCHA4</label>
		</div>
		<div class="form-group col-sm-3">
        <asp:TextBox runat="server" id="txtRSVCHA4" CssClass="form-control" /></div>
<div class="form-group col-sm-1">
        <label for="inputAddress">RSVCHA5</label>
		</div>
		<div class="form-group col-sm-3">
        <asp:TextBox runat="server" id="txtRSVCHA5" CssClass="form-control" />
    </div>
</div>
<div class="form-row">
		<div class="form-group col-sm-1">
        <label for="InputRSVCHA6">RSVCHA6</label>
		</div>
		<div class="form-group col-sm-3">
        <asp:TextBox runat="server" id="txtRSVCHA6" CssClass="form-control" /></div>
<div class="form-group col-sm-1">
        <label for="inputAddress">RSVCHA7</label>
		</div>
		<div class="form-group col-sm-3">
        <asp:TextBox runat="server" id="txtRSVCHA7" CssClass="form-control" />
    </div>
</div>
<div class="form-row">
		<div class="form-group col-sm-1">
        <label for="InputRSVNUM1">RSVNUM1</label>
		</div>
		<div class="form-group col-sm-3">
        <asp:TextBox runat="server" id="txtRSVNUM1" CssClass="form-control" /></div>
<div class="form-group col-sm-1">
        <label for="inputAddress">RSVNUM2</label>
		</div>
		<div class="form-group col-sm-3">
        <asp:TextBox runat="server" id="txtRSVNUM2" CssClass="form-control" />
    </div>
</div>
<div class="form-row">
		<div class="form-group col-sm-1">
        <label for="InputRSVNUM3">RSVNUM3</label>
		</div>
		<div class="form-group col-sm-3">
        <asp:TextBox runat="server" id="txtRSVNUM3" CssClass="form-control" /></div>
<div class="form-group col-sm-1">
        <label for="inputAddress">RSVNUM4</label>
		</div>
		<div class="form-group col-sm-3">
        <asp:TextBox runat="server" id="txtRSVNUM4" CssClass="form-control" />
    </div>
</div>