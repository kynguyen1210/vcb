<%@ Page Language="VB" AutoEventWireup="false" Inherits="SV.Portal.UI.Modules.PREODIC.Page_PREODIC,SV.Portal.UI.Modules" %>
<%@ Register Assembly="DevExpress.XtraCharts.v16.1.Web, Version=16.1.2.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.XtraCharts.Web" TagPrefix="dx" %>
<%@ Register assembly="DevExpress.Web.v16.1, Version=16.1.2.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" namespace="DevExpress.Web" tagprefix="dx" %>
<%@ Register assembly="DevExpress.XtraCharts.v16.1, Version=16.1.2.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" namespace="DevExpress.XtraCharts" tagprefix="cc1" %>
<%@ Register Src="~/Controls/Admin/CtlNotification.ascx" TagPrefix="SV" TagName="CtlNotification" %>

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
           //  popupControl.Hide();
         }
    </script>
</head>
<body style="background:#fff;">
    <form id="form1" runat="server">
        <SV:CtlNotification runat="server" ID="CtlNotification" />
        <div style="width:95%; background:#fff;">    
            <dx:ASPxPageControl ID="Tabs" Width="100%" runat="server" CssClass="dxtcFixed" ActiveTabIndex="0" EnableHierarchyRecreation="True" >
        <TabPages>
            <dx:TabPage Text="Chi tiết">
                <ContentCollection>
                    <dx:ContentControl ID="ContentControl1" runat="server">
                       <div>
                                   
                                    <div class="form-row">
		                                    <div class="form-group col-sm-2">
                                            <label for="InputSCT"><%=lbSCT %></label>
		                                    </div>
		                                    <div class="form-group col-sm-3">
                                            <asp:TextBox runat="server" id="txtSCT" CssClass="form-control" /></div>
                                    <div class="form-group col-sm-2">
                                            <label for="inputAddress"><%=lbNCT %></label>
		                                    </div>
		                                    <div class="form-group col-sm-3">
                                            <dx:ASPxDateEdit runat="server" id="txtNCT" CssClass="form-control" />
                                        </div>
                                    </div>
                                    <div class="form-row">
		                                    <div class="form-group col-sm-2">
                                            <label for="InputCFINO"><%=lbCFINO %></label>
		                                    </div>
		                                    <div class="form-group col-sm-3">
                                            <asp:DropDownList runat="server" id="cboCFINO" CssClass="form-control" onchange="javascript:ChangeCFINO(0)"/></div>
                                    <div class="form-group col-sm-2">
                                            <label for="inputAddress"><%=lbCATE %></label>
		                                    </div>
		                                    <div class="form-group col-sm-3">
                                            <asp:DropDownList runat="server" id="cboCATE" CssClass="form-control" />
                                        </div>
                                    </div>
                                    <div class="form-row">
		                                    <div class="form-group col-sm-2">
                                            <label for="InputACC_TITLE"><%=lbACC_TITLE %></label>
		                                    </div>
		                                    <div class="form-group col-sm-3">
                                            <asp:TextBox runat="server" id="txtACC_TITLE" CssClass="form-control" /></div>
                                    <div class="form-group col-sm-2">
                                            <label for="inputAddress"><%=lbSHORT_TITLE %></label>
		                                    </div>
		                                    <div class="form-group col-sm-3">
                                            <asp:TextBox runat="server" id="txtSHORT_TITLE" CssClass="form-control" />
                                        </div>
                                    </div>
                                    <div class="form-row">
		                                    <div class="form-group col-sm-2">
                                            <label for="InputPRD_LINE"><%=lbPRD_LINE %></label>
		                                    </div>
		                                    <div class="form-group col-sm-3">
                                            <asp:DropDownList runat="server" id="cboPRD_LINE" CssClass="form-control" /></div>
                                    <div class="form-group col-sm-2">
                                            <label for="inputAddress"><%=lbNT4 %></label>
		                                    </div>
		                                    <div class="form-group col-sm-3">
                                            <asp:DropDownList runat="server" id="cboNT4" CssClass="form-control" />
                                        </div>
                                    </div>
                                    <div class="form-row">
		                                    <div class="form-group col-sm-2">
                                            <label for="InputJOIN_HOLDER"><%=lbJOIN_HOLDER %></label>
		                                    </div>
		                                    <div class="form-group col-sm-3">
                                            <asp:TextBox runat="server" id="txtJOIN_HOLDER" CssClass="form-control" /></div>
                                    <div class="form-group col-sm-2">
                                            <label for="inputAddress"><%=lbRELATIONSHIP %></label>
		                                    </div>
		                                    <div class="form-group col-sm-3">
                                            <asp:TextBox runat="server" id="txtRELATIONSHIP" CssClass="form-control" />
                                        </div>
                                    </div>
                                    <div class="form-row">
		                                    <div class="form-group col-sm-2">
                                            <label for="InputACC_OFFICE"><%=lbACC_OFFICE %></label>
		                                    </div>
		                                    <div class="form-group col-sm-3">
                                            <asp:DropDownList runat="server" id="cboACC_OFFICE" CssClass="form-control" /></div>
                                    <div class="form-group col-sm-2">
                                            <label for="inputAddress"><%=lbNOTE %></label>
		                                    </div>
		                                    <div class="form-group col-sm-3">
                                            <asp:TextBox runat="server" id="txtNOTE" CssClass="form-control" />
                                        </div>
                                    </div>
                           </div>
                    </dx:ContentControl>
                </ContentCollection>
            </dx:TabPage>
            <dx:TabPage Text="Tất cả trong 1 tài khoản">
                <ContentCollection>
                    <dx:ContentControl ID="ContentControl2" runat="server">
                       <div>
                        <div class="form-row">
		                        <div class="form-group col-sm-2">
                                <label for="InputPRODUCT"><%=lbPRODUCT %></label>
		                        </div>
		                        <div class="form-group col-sm-3">
                                <asp:DropDownList runat="server" id="cboPRODUCT" CssClass="form-control" /></div>
                        <div class="form-group col-sm-2">
                                <label for="inputAddress"><%=lbPRINCIPAL %></label>
		                        </div>
		                        <div class="form-group col-sm-3">
                                <asp:TextBox runat="server" id="txtPRINCIPAL" CssClass="form-control" />
                            </div>
                        </div>
                        <div class="form-row">
		                        <div class="form-group col-sm-2">
                                <label for="InputVALUE_DATE"><%=lbVALUE_DATE %></label>
		                        </div>
		                        <div class="form-group col-sm-3">
                                <dx:ASPxDateEdit runat="server" id="txtVALUE_DATE" CssClass="form-control" /></div>
                        <div class="form-group col-sm-2">
                                <label for="inputAddress"><%=lbTERM %></label>
		                        </div>
		                        <div class="form-group col-sm-3">
                                <asp:DropDownList runat="server" id="cboTERM" CssClass="form-control" />
                            </div>
                        </div>
                        <div class="form-row">
		                        <div class="form-group col-sm-2">
                                <label for="InputMATURITY_DATE"><%=lbMATURITY_DATE %></label>
		                        </div>
		                        <div class="form-group col-sm-3">
                                <dx:ASPxDateEdit runat="server" id="txtMATURITY_DATE" CssClass="form-control" /></div>
                        <div class="form-group col-sm-2">
                                <label for="inputAddress"><%=lbINTEREST_RATE %></label>
		                        </div>
		                        <div class="form-group col-sm-3">
                                <asp:TextBox runat="server" id="txtINTEREST_RATE" CssClass="form-control" />
                            </div>
                        </div>
                        <div class="form-row">
		                        <div class="form-group col-sm-2">
                                <label for="InputWORKING_ACC"><%=lbWORKING_ACC %></label>
		                        </div>
		                        <div class="form-group col-sm-3">
                                <asp:DropDownList runat="server" id="cboWORKING_ACC" CssClass="form-control"  onchange="javascript:ChangeTK(0)" /></div>
                        <div class="form-group col-sm-2">
                                <label for="inputAddress"><%=lbMATURITY_INSTR %></label>
		                        </div>
		                        <div class="form-group col-sm-3">
                                <asp:TextBox runat="server" id="txtMATURITY_INSTR" CssClass="form-control" />
                            </div>
                        </div>
                           <div class="form-row">
		                                    <div class="form-group col-sm-2">
                                            <label for="InputISSCHEDULE"><%=lbISSCHEDULE %></label>
		                                    </div>
		                                    <div class="form-group col-sm-3">
                                            <asp:DropDownList runat="server" id="cboISSCHEDULE" CssClass="form-control" /></div>
                                    </div>
                        <div class="form-row">
		                        <div class="form-group col-sm-2">
                                <label for="InputSCHEDULE_TYPE"><%=lbSCHEDULE_TYPE %></label>
		                        </div>
		                        <div class="form-group col-sm-3">
                                <asp:DropDownList runat="server" id="cboSCHEDULE_TYPE" CssClass="form-control" /></div>
                        <div class="form-group col-sm-2">
                                <label for="inputAddress"><%=lbFREQUENCY %></label>
		                        </div>
		                        <div class="form-group col-sm-3">
                                <asp:TextBox runat="server" id="txtFREQUENCY" CssClass="form-control" />
                            </div>
                        </div>
                            
                     </div>
                </dx:ContentControl>
                </ContentCollection>
            </dx:TabPage>
               <dx:TabPage Text="Review">
                <ContentCollection>
                    <dx:ContentControl ID="ContentControl3" runat="server">
                        <div class="form-row">
		                        <div class="form-group col-sm-2">
                                <label for="InputPAYMENTNO"><%=lbPAYMENTNO %></label>
		                        </div>
		                        <div class="form-group col-sm-3">
                                <asp:TextBox runat="server" id="txtPAYMENTNO" CssClass="form-control" /></div>
                        <div class="form-group col-sm-2">
                                <label for="inputAddress"><%=lbPAYMENT_CCY %></label>
		                        </div>
		                        <div class="form-group col-sm-3">
                                <asp:TextBox runat="server" id="txtPAYMENT_CCY" CssClass="form-control" />
                            </div>
                        </div>
                        <div class="form-row">
		                        <div class="form-group col-sm-2">
                                <label for="InputTELLER_ID"><%=lbTELLER_ID %></label>
		                        </div>
		                        <div class="form-group col-sm-3">
                                <asp:DropDownList runat="server" id="cboTELLER_ID" CssClass="form-control" /></div>
                        <div class="form-group col-sm-2">
                                <label for="inputAddress"><%=lbDEBIT_ACC %></label>
		                        </div>
		                        <div class="form-group col-sm-3">
                                <asp:DropDownList runat="server" id="cboDEBIT_ACC" CssClass="form-control" />
                            </div>
                        </div>
                        <div class="form-row">
		                        <div class="form-group col-sm-2">
                                <label for="InputDESCRIPTION"><%=lbDESCRIPTION %></label>
		                        </div>
		                        <div class="form-group col-sm-3">
                                <asp:TextBox runat="server" id="txtDESCRIPTION" CssClass="form-control" /></div>
                        <div class="form-group col-sm-2">
                                <label for="inputAddress"><%=lbSTATUS %></label>
		                        </div>
		                        <div class="form-group col-sm-3">
                                <asp:DropDownList runat="server" id="cboSTATUS" CssClass="form-control" />
                            </div>
                        </div>                       
                           </dx:ContentControl>
                </ContentCollection>
            </dx:TabPage>
        </TabPages>
    </dx:ASPxPageControl>
        </div>

  <asp:HiddenField runat="server" ID="hdAccount" />
<script>
    $(document).ready(function () {
        var idAccount ='<%=idAcount%>';
        ChangeCFINO(idAccount);
    })

    function ChangeCFINO(id) {
        var obj = document.getElementById('<%= cboCFINO.ClientID %>');
        if (obj != null) {
            var vl = obj.options[obj.selectedIndex].value;
            $.ajax({
                type: "GET",
                dataType: "text",
                data: "CFINO=" + vl + '&TK=' + id,
                url: "/Services/GetTK.ashx",
                success: function (text) {
                    $('#<%=cboWORKING_ACC.ClientID%>').html(text);
                }
            });
        }
    }
    function ChangeTK(id) {
        var obj = document.getElementById('<%=cboWORKING_ACC.ClientID %>');
        var vl = obj.options[obj.selectedIndex].value;
        if (obj != null) {
            var vl = obj.options[obj.selectedIndex].value;
            $('#<%=hdAccount.ClientID%>').val(vl);
        }
    }    
</script>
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
                     <dx:ASPxButton ID="btnSave" runat="server" Text="Cập nhật" OnClick="btnSave_Click">                            
                                </dx:ASPxButton>
                </td>
             
                <td>
                     <dx:ASPxButton ID="btnSelect" runat="server" Text="Trở lại">
                                <ClientSideEvents Click="ReturnToParentPage" />
                                </dx:ASPxButton>
                </td>
            </tr>
        </table>

   
    </form>
</body>
</html>
