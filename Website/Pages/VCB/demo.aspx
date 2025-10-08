<%@ Page Language="VB" AutoEventWireup="false" CodeFile="demo.aspx.vb" Inherits="Pages_VCB_demo" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">

<table style="width: 769px;">
	<tr>
	<td style="width: 747px; text-align: left; padding-bottom:20px">	
	<strong>
	<span style="font-size:16px;">
	ĐƠN YÊU CẦU CHUYỂN ĐỔI MÃ HÀNG</span></strong>	
	</td>
	</tr>
	<tr>
	<td style="width: 747px;"><strong>Kho cần đổi: </strong>${record.custrecordhvn_sm_f_location}</td>
	</tr>
	<tr>
	<td style="width: 747px;"><strong>Người yêu cầu: </strong>${record.owner}</td>
	</tr></table>

<table class="body" style="width: 700px; margin-top: 10px;"><tr>
	<th style="width: 30px;">STT</th>
	<th style="width: 120px;">Từ mã</th>
	<th style="width: 80px;">Giá</th>
	<th style="width: 120px;">Tới mã</th>
	<th style="width: 80px;">Giá</th>
	<th style="width: 80px;">Số lượng</th>
	<th style="width: 100px;">Chênh lệch giá/item</th>	
	</tr>	
	</table>

<div style="padding-top:20px;">
<table border="0" cellpadding="1" cellspacing="1" style="width: 700px;">
	<tr>
	<td colspan=2>
	<#assign nowdate = .now?date("dd/MM/yyyy")>
	Ngày ${nowdate}
	</td>
	</tr>
	<tr>
	<td style="width:50%;">Duyệt</td>	
	<td style="width:50%;">Người lập</td>
	</tr></table>
</div>
		<table class="body" style="width: 700px; margin-top: 10px;"><tr>
	<th style="width: 30px;">STT</th>
	<th style="width: 120px;">Từ mã</th>
	<th style="width: 80px;">Giá</th>
	<th style="width: 120px;">Tới mã</th>
	<th style="width: 80px;">Giá</th>
	<th style="width: 80px;">Số lượng</th>
	<th style="width: 100px;">Chênh lệch giá/item</th>	
	</tr>
	${dep.stringHtml}
	</table>


		<div style="padding-top:20px;">
<table border="0" cellpadding="1" cellspacing="1" style="width: 700px;">
	<tr>
	<td>	
	</td>
	<td>
	</td>
	</tr>
	<tr>
	<td style="width:50%;">
	</br>
	Duyệt</td>	
	<td style="width:50%;">
	<#assign nowdate = .now?date("dd/MM/yyyy")>
	Ngày ${nowdate}
	Người lập</td>
	</tr></table>
</div>

    </form>
</body>
</html>
