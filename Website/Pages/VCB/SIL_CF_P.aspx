<%@ Page Language="VB" AutoEventWireup="false" Inherits="SV.Portal.UI.Modules.SIL_CF.Inc_Default_Person,SV.Portal.UI.Modules" %>
<%@ Register Assembly="DevExpress.XtraCharts.v16.1.Web, Version=16.1.2.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.XtraCharts.Web" TagPrefix="dx" %>
<%@ Register assembly="DevExpress.Web.v16.1, Version=16.1.2.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" namespace="DevExpress.Web" tagprefix="dx" %>
<%@ Register assembly="DevExpress.XtraCharts.v16.1, Version=16.1.2.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" namespace="DevExpress.XtraCharts" tagprefix="cc1" %>
<%@ Register Src="~/Controls/Admin/CtlNotification.ascx" TagPrefix="SV" TagName="CtlNotification" %>

<!DOCTYPE html>



<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
     <!-- Global stylesheets -->
	<link href="https://fonts.googleapis.com/css?family=Roboto:400,300,100,500,700,900" rel="stylesheet" type="text/css" />
    <link href="/Template/global_assets/css/icons/icomoon/styles.css" rel="stylesheet" type="text/css" />
    <link href="/Template/layout_1/LTR/default/full/assets/css/bootstrap.min.css" rel="stylesheet" type="text/css" />
    <link href="/Template/layout_1/LTR/default/full/assets/css/bootstrap_limitless.min.css" rel="stylesheet" type="text/css" />
    <link href="/Template/layout_1/LTR/default/full/assets/css/layout.min.css" rel="stylesheet" type="text/css" />
    <link href="/Template/layout_1/LTR/default/full/assets/css/colors.min.css" rel="stylesheet" type="text/css" />
	<!-- /global stylesheets -->
     <link href="~/BoxData/Interface/Admin/adminstyle.css" rel="stylesheet" />
    <!-- Core JS files -->
	<script src="/Template/global_assets/js/main/jquery.min.js" type="text/javascript"></script>
	<script src="/Template/global_assets/js/main/bootstrap.bundle.min.js" type="text/javascript"></script>
	<script src="/Template/global_assets/js/plugins/loaders/blockui.min.js" type="text/javascript"></script>
	<!-- /core JS files -->
     <script type="text/javascript">
         function ReturnToParentPage() {                   
             var parentWindow = window.parent
            parentWindow.Refresh();
         }
         function CloseScript() {
             if (window.opener != null) {
                 window.opener.focus();
                 window.opener.grid.Refresh();
             }
             window.close();
         }
         function ShowInfo(contentUrl) {
             popupControl.SetContentUrl(contentUrl);
             popupControl.Show();
         }

         function Refresh() {
             grid.PerformCallback();
             popupControl.Hide();
         }
         function ValidInput(s, e)
         {
             const strInput = s.GetInputElement().value;
             txtCFSNME.SetText(change_alias(strInput));
         }
         function ValidDOCID(s, e) {
            var DocType = GetDocTypeValue();
             if (DocType == "CMT" || DocType == "CCCD") {
                 const strInput = e.htmlEvent.keyCode;
                 if (!(e.htmlEvent.keyCode > 47 && e.htmlEvent.keyCode < 58)) {
                     alert('Bạn không thể nhập chữ cho trường thông tin này');
                 }
             }
                
         }
        
         function isEmail(email) {
             var regex = /^([a-zA-Z0-9_.+-])+\@(([a-zA-Z0-9-])+\.)+([a-zA-Z0-9]{2,4})+$/;
             return regex.test(email);
         }
         function change_alias(alias) {
             var str = alias;
             str = str.toLowerCase();
             str = str.replace(/à|á|ạ|ả|ã|â|ầ|ấ|ậ|ẩ|ẫ|ă|ằ|ắ|ặ|ẳ|ẵ/g, "a");
             str = str.replace(/è|é|ẹ|ẻ|ẽ|ê|ề|ế|ệ|ể|ễ/g, "e");
             str = str.replace(/ì|í|ị|ỉ|ĩ/g, "i");
             str = str.replace(/ò|ó|ọ|ỏ|õ|ô|ồ|ố|ộ|ổ|ỗ|ơ|ờ|ớ|ợ|ở|ỡ/g, "o");
             str = str.replace(/ù|ú|ụ|ủ|ũ|ư|ừ|ứ|ự|ử|ữ/g, "u");
             str = str.replace(/ỳ|ý|ỵ|ỷ|ỹ/g, "y");
             str = str.replace(/đ/g, "d");
             str = str.replace(/!|@|%|\^|\*|\(|\)|\+|\=|\<|\>|\?|\/|,|\.|\:|\;|\'|\"|\&|\#|\[|\]|~|\$|_|`|-|{|}|\||\\/g, " ");
             str = str.replace(/ + /g, " ");             
             return str.toUpperCase();
         }
         function VerifiedValue(s, e) {  
             if (txtCFSNME.GetText() == '') {            
                    alert('Hãy nhập đầy đủ họ tên( Please check the Name is not empty!)');
                 e.processOnServer= false;
                }               
             if (txtDOCID.GetText() == '') {
                 alert('Hãy nhập đầy đủ thông tin giấy tờ cá nhân( Please check the ID/PP No is not empty!)');
                 e.processOnServer= false;
             }
             if (txtADDRESS.GetText() == '') {
                 alert('Hãy nhập đầy đủ địa chỉ( Please check the address is not empty!)');
                 e.processOnServer = false;
             }   
            // alert(txtEMAIL.GetText());
             //if (!isEmail(txtEMAIL.GetText()))
             //{
             //    alert('Email không đúng!');
             //}

         }         
    </script>
</head>
<body style="background:#fff;">
    <form id="form1" runat="server">
        
<SV:CtlNotification runat="server" ID="CtlNotification" />
    <div style="width:95%; background:#fff;">
    
<div class="form-row">
         <div class="form-group col-sm-2">
        <label for="inputAddress"><%=lbCFCIFN %></label>
		</div>
		 <div class="form-group col-sm-4">
        <asp:TextBox runat="server" id="txtCFCIFN" CssClass="form-control" />
         </div>
     <div class="form-group col-sm-2">
        <label for="inputAddress"><%=lbCFSNME %>(*)</label>
		</div>
		<div class="form-group col-sm-4">
        <dx:ASPxTextBox runat="server" id="txtCFSNME" CssClass="form-control" ClientInstanceName="txtCFSNME">
            <ClientSideEvents KeyUp="ValidInput" />
        </dx:ASPxTextBox>
    </div>
</div>
<div class="form-row">
		<div class="form-group col-sm-2">
        <label for="InputADDRESS"><%=lbADDRESS %></label>
		</div>
		<div class="form-group col-sm-10">
        <dx:ASPxTextBox runat="server" id="txtADDRESS" CssClass="form-control" ClientInstanceName="txtADDRESS" /></div>
</div>
<div class="form-row">
    <div class="form-group col-sm-2">
        <label for="inputAddress"><%=lbBIRTHDAY %></label>
		</div>
		<div class="form-group col-sm-4">
        <dx:ASPxDateEdit runat="server" id="txtBIRTHDAY" CssClass="form-control" DisplayFormatString="dd/MM/yyyy" EditFormatString="dd/MM/yyyy" />
    </div>
<div class="form-group col-sm-2">
        <label for="inputAddress"><%=lbNATIONALITY %></label>
		</div>
		<div class="form-group col-sm-4">
        <asp:DropDownList runat="server" id="cboNATIONALITY" CssClass="form-control" />
    </div>
</div>
<div class="form-row">
    		<div class="form-group col-sm-2">
        <label for="InputCOUNTRY"><%=lbCOUNTRY %></label>
		</div>
		<div class="form-group col-sm-4">
        <asp:DropDownList runat="server" id="cboCOUNTRY" CssClass="form-control" onchange="javascript:ChangeCountry(0)"  /></div>
		
<div class="form-group col-sm-2">
        <label for="inputAddress"><%=lbPROVINCE %></label>
		</div>
		<div class="form-group col-sm-4">
        <asp:DropDownList runat="server" id="cboPROVINCE" CssClass="form-control" onchange="javascript:ChangeCity(0)" />
    </div>
</div>
<div class="form-row">
		<div class="form-group col-sm-2">
        <label for="InputDOCTYPE"><%=lbDOCTYPE %>(*)</label>
		</div>
		<div class="form-group col-sm-4">
        <asp:DropDownList runat="server" id="cboDOCTYPE" CssClass="form-control" /></div>
<div class="form-group col-sm-2">
        <label for="inputAddress"><%=lbDOCID %>(*)</label>
		</div>
		<div class="form-group col-sm-4">
        <dx:ASPxTextBox runat="server" id="txtDOCID" CssClass="form-control" ClientInstanceName="txtDOCID">
            <ClientSideEvents KeyPress="ValidDOCID" />
        </dx:ASPxTextBox>
    </div>
</div>
<div class="form-row">
		<div class="form-group col-sm-2">
        <label for="InputDOC_ISSUE_PLACE"><%=lbDOC_ISSUE_PLACE %></label>
		</div>
		<div class="form-group col-sm-4">
        <asp:TextBox runat="server" id="txtDOC_ISSUE_PLACE" CssClass="form-control" /></div>
<div class="form-group col-sm-2">
        <label for="inputAddress"><%=lbDOC_ISSUE_DATE %></label>
		</div>
		<div class="form-group col-sm-4">
        <dx:ASPxDateEdit runat="server" id="txtDOC_ISSUE_DATE" CssClass="form-control" />
    </div>
</div>
<div class="form-row">
		<div class="form-group col-sm-2">
        <label for="InputDOC_EXPIRY_DATE"><%=lbDOC_EXPIRY_DATE %></label>
		</div>
		<div class="form-group col-sm-4">
        <dx:ASPxDateEdit runat="server" id="txtDOC_EXPIRY_DATE" CssClass="form-control" /></div>
<div class="form-group col-sm-2">
        <label for="inputAddress"><%=lbEMAIL %></label>
		</div>
		<div class="form-group col-sm-4">
        <dx:ASPxTextBox runat="server" id="txtEMAIL" CssClass="form-control" ClientInstanceName="ASPxTextBox" />
    </div>
</div>
<%--<div class="form-row">
		<div class="form-group col-sm-2">
        <label for="InputMAIN_SECTOR">Lĩnh vực chính</label>
		</div>
		<div class="form-group col-sm-4">
        <asp:DropDownList runat="server" id="cboMAIN_SECTOR" CssClass="form-control" onchange="javascript:ChangeMainSector(0)" /></div>
<div class="form-group col-sm-2">
        <label for="inputAddress">Lĩnh vực con</label>
		</div>
		<div class="form-group col-sm-4">
        <asp:DropDownList runat="server" id="cboSUB_SECTOR" CssClass="form-control" onchange="javascript:ChangeSubSector(0)" />
    </div>
</div>--%>
<%--<div class="form-row">
		<div class="form-group col-sm-2">
        <label for="InputMAIN_INDUSTRY">Ngành nghề chính</label>
		</div>
		<div class="form-group col-sm-4">
        <asp:DropDownList runat="server" id="cboMAIN_INDUSTRY" CssClass="form-control" /></div>
<div class="form-group col-sm-2">
        <label for="inputAddress">Trạng thái</label>
		</div>
		<div class="form-group col-sm-4">
        <asp:DropDownList runat="server" id="cboSTATUS" CssClass="form-control" />
    </div>
</div>--%>
<div class="form-row">

    		<div class="form-group col-sm-2">
        <label for="InputTAXCOD"><%=lbTAX_CODE %></label>
		</div>
		<div class="form-group col-sm-4">
        <asp:TextBox runat="server" id="txtTAXCOD" CssClass="form-control" />
		</div>

<div class="form-group col-sm-2">
        <label for="inputAddress"><%=lbGENDER %></label>
		</div>
		<div class="form-group col-sm-4">
        
        <asp:CheckBox runat="server" id="chkGENDER" Text="Nam chọn, Nữ không" />
    </div>
</div>
<div class="form-row">
		<div class="form-group col-sm-2">
        <label for="InputRELATION_CODE"><%=lbCONTACT_TELEPHONE %></label>
		</div>
		<div class="form-group col-sm-4">
        <asp:TextBox runat="server" id="txtCONTACT_TELEPHONE" CssClass="form-control" /></div>
    		<div class="form-group col-sm-2">
        <label for="InputOFFICE_PHONE"><%=lbOFFICE_PHONE %></label>
		</div>
		<div class="form-group col-sm-4">
        <asp:TextBox runat="server" id="txtOFFICE_PHONE" CssClass="form-control" /></div>

</div>
<%--<div class="form-row">
		<div class="form-group col-sm-2">
        <label for="InputNUM_DEPENDENCY">Số người phụ thuộc</label>
		</div>
		<div class="form-group col-sm-2">
        <asp:TextBox runat="server" id="txtNUM_DEPENDENCY" CssClass="form-control" /></div>
<div class="form-group col-sm-2">
        <label for="inputAddress">Kiểu Residence</label>
		</div>
		<div class="form-group col-sm-2">
        <asp:TextBox runat="server" id="txtRESIDENCE_TYPE" CssClass="form-control" />
    </div>
</div>--%>
<%--<div class="form-row">
		<div class="form-group col-sm-2">
        <label for="InputEMPLOYEE_STATUS">Tình trạng nghề nghiệp</label>
		</div>
		<div class="form-group col-sm-2">
        <asp:DropDownList runat="server" id="cboEMPLOYEE_STATUS" CssClass="form-control" /></div>
<div class="form-group col-sm-2">
        <label for="inputAddress">Tên công ty</label>
		</div>
		<div class="form-group col-sm-2">
        <asp:TextBox runat="server" id="txtCOMPANY_NAME" CssClass="form-control" />
    </div>
</div>--%>
<%--<div class="form-row">
		<div class="form-group col-sm-2">
        <label for="InputCURR">Tiên tệ</label>
		</div>
		<div class="form-group col-sm-2">
        <asp:DropDownList runat="server" id="cboCURR" CssClass="form-control" /></div>
<div class="form-group col-sm-2">
        <label for="inputAddress">Thu nhập hàng tháng</label>
		</div>
		<div class="form-group col-sm-2">
        <asp:TextBox runat="server" id="txtMONTHLY_INCOME" CssClass="form-control" />
    </div>
</div>--%>
<div class="form-row">
		<%--<div class="form-group col-sm-2">
        <label for="InputOFFICE_ADDRESS">Địa chỉ công ty</label>
		</div>
		<div class="form-group col-sm-2">
        <asp:TextBox runat="server" id="txtOFFICE_ADDRESS" CssClass="form-control" /></div>--%>
    		<div class="form-group col-sm-2">
        <label for="InputSTAFF_CODE"><%=lbSTAFF_CODE %></label>
		</div>
		<div class="form-group col-sm-4">
        <asp:TextBox runat="server" id="txtSTAFF_CODE" CssClass="form-control" Enabled="false" /></div>
    <div class="form-group col-sm-2">
        <label for="inputAddress"><%=lbCONTACT_DATE %></label>
		</div>
		<div class="form-group col-sm-4"> 
        <dx:ASPxDateEdit runat="server" id="txtCONTACT_DATE" CssClass="form-control" Enabled="false" />
    </div>
</div>
        <div class="form-row">
        <div class="form-group col-sm-2">
        <label>Attach file</label>
		</div>
		<div class="form-group col-sm-10">
             <dx:ASPxHyperLink ID="linkAddFile" runat="server" Text="Attach" OnInit="linkAddFile_Init">
             </dx:ASPxHyperLink>
            <dx:ASPxGridView runat="server" AutoGenerateColumns="False" DataSourceID="SQLFileDataSource" Width="100%" ID="grid"  OnCustomCallback="grid_CustomCallback"
                 KeyFieldName="ID" ClientInstanceName="grid" PreviewFieldName="Remark" Theme="DevEx" Settings-GridLines="None" Settings-ShowColumnHeaders="false" Border-BorderWidth="0"> 
                <SettingsPager PageSize="3"></SettingsPager>         
                <Columns> 
                  <dx:GridViewDataHyperLinkColumn FieldName="" VisibleIndex="1" Width="500px">
                                     <DataItemTemplate>
                                           <dx:ASPxHyperLink ID="ASPxHyperLink1" runat="server" Text='<%#Eval("Name") %>' NavigateUrl='<%#String.Format("{0}", Eval("FilePath")) %>' Target="_blank">
                                           </dx:ASPxHyperLink>
                                     </DataItemTemplate>
                                </dx:GridViewDataHyperLinkColumn>                                        
                </Columns>            
            </dx:ASPxGridView>
        </div>
</div>
                    <dx:ASPxPopupControl ID="popupControl" runat="server" AllowDragging="True" AllowResize="True"
                        CloseAction="CloseButton"
                        EnableViewState="False" PopupElementID="popupArea" PopupHorizontalAlign="Center"
                        PopupVerticalAlign="Middle" ShowFooter="false" ShowOnPageLoad="false" Width="400px"
                        Height="200px"
                        HeaderText="Attach files" ClientInstanceName="popupControl" EnableHierarchyRecreation="True">
                              <ClientSideEvents CloseUp="function(s, e) {
	                                        grid.PerformCallback(); }" />
                    </dx:ASPxPopupControl>

        <table>
            <tr>
                <td>
                     <dx:ASPxButton ID="btnSave" runat="server" Text="Cập nhật CIF" OnClick="btnSave_Click">
                         <ClientSideEvents Click="VerifiedValue" />
                                </dx:ASPxButton>
                </td>
                 <td>
                     <dx:ASPxButton ID="btnNext" runat="server" Text="Tạo TK tiền gửi" OnClick="btnNext_Click">                           
                     </dx:ASPxButton>
                </td>
                <td>
                     <dx:ASPxButton ID="btnSaving" runat="server" Text="Tạo TK tiết kiệm" OnClick="btnSaving_Click" >                            
                     </dx:ASPxButton>
                </td>
                <td>
                     <dx:ASPxButton ID="btnLoan" runat="server" Text="Tạo TK tiền vay" OnClick="btnLoan_Click">                            
                     </dx:ASPxButton>
                </td>
                 <td>
                     <dx:ASPxButton ID="btnRefresh" runat="server" Text="Refresh" OnClick="btnRefresh_Click">                            
                     </dx:ASPxButton>
                </td>
                <td>
                     <dx:ASPxButton ID="btnSelect" runat="server" Text="Trở lại">
                     <ClientSideEvents Click="ReturnToParentPage" />
                    </dx:ASPxButton>
                </td>
            </tr>
        </table>
         <asp:SqlDataSource ID="SQLFileDataSource" ConnectionString="<%$ ConnectionStrings:PortalConnectionString %>" runat="server" 
    SelectCommand="select * from B_SIL_CF_ATTACH where CIF=@CIF" SelectCommandType="Text">
     <SelectParameters>
         <asp:Parameter Name="CIF" DbType="String" />
     </SelectParameters>
 </asp:SqlDataSource>

<asp:HiddenField runat="server" ID="hdSubSector" />
<asp:HiddenField runat="server" ID="hdCITY" />
<asp:HiddenField runat="server" ID="hdCIF"/>
<asp:HiddenField runat="server" ID="hdCountry" />
<asp:HiddenField runat="server" ID="hdDISTRICT" />
<script>
    $(document).ready(function () {       
       
        var idCity='<%= idCity%>';
        var idDistrict = '<%=idDistrict%>';
        var idSubSelect = '<%=idSubSector%>';
        if (!idCity)
            idCity = $('#<%=hdCITY.ClientID%>').val();     
        ChangeCountry(idCity);
    
        <%--if (idDistrict != '')
        {            
           $.ajax({
                    type: "GET",
                    dataType: "text",
                    data: "CITYID=" + idCity + '&DISTRICTID=' + idDistrict,
                    url: "/Services/GetHuyen.ashx",
                    success: function (text) {
                        $('#<%=cboDISTRICT.ClientID%>').html(text);
                    }
           });
            ChangeCity(idDistrict);
        }      --%>            
       
      
    })
    function GetDocTypeValue() {
        var obj = document.getElementById('<%=cboDOCTYPE.ClientID %>');
         var vl = obj.options[obj.selectedIndex].value;
         return vl;
     }
     function ChangeCountry(id) {
         var obj = document.getElementById('<%=cboCOUNTRY.ClientID %>');
         var vl = obj.options[obj.selectedIndex].value;
         $('#<%=hdCountry.ClientID%>').val(vl); 
            $.ajax({
                type: "GET",
                dataType: "text",
                data: "COUNTRYID=" + vl+'&CITYID='+id,
                url: "/Services/GetTinh.ashx",
                success: function (text) {
                    $('#<%=cboPROVINCE.ClientID%>').html(text);
                }
            });
         <%-- $('#<%=cboDISTRICT.ClientID%>').html('');--%>
        }
        function ChangeCity(id) {
                var obj = document.getElementById('<%=cboPROVINCE.ClientID %>');           
                var vlCity = obj.options[obj.selectedIndex].value;               
                $('#<%=hdCITY.ClientID%>').val(vlCity);              
               <%-- $.ajax({
                    type: "GET",
                    dataType: "text",
                    data: "CITYID=" + vlCity + '&DISTRICTID=' + id,
                    url: "/Services/GetHuyen.ashx",
                    success: function (text) {
                        $('#<%=cboDISTRICT.ClientID%>').html(text);
                    }
                });  --%>        
        }
    <%-- function ChangeDistrict(id) {
         var obj = document.getElementById('<%=cboDISTRICT.ClientID %>');
         if (obj != null) {
             var vl = obj.options[obj.selectedIndex].value;
             $('#<%=hdDISTRICT.ClientID%>').val(vl);
         }
        }   --%>  
  <%--  function ChangeMainSector(id) {
        var obj = document.getElementById('<%= cboMAIN_SECTOR.ClientID %>');
        if (obj != null) {
            var vl = obj.options[obj.selectedIndex].value;
            $.ajax({
                type: "GET",
                dataType: "text",
                data: "MainSector=" + vl + '&SubSector=' + id,
                url: "/Services/getSubSector.ashx",
                success: function (text) {
                    $('#<%=cboSUB_SECTOR.ClientID%>').html(text);
                }
            });
        }
    }  
    function ChangeSubSector(id) {
        var obj = document.getElementById('<%=cboSUB_SECTOR.ClientID %>');
        if (obj != null) {
            var vl = obj.options[obj.selectedIndex].value;
            $('#<%=hdSubSector.ClientID%>').val(vl);
        }
    }  --%>  
    
</script>
    </div>    
    </form>
</body>
</html>
