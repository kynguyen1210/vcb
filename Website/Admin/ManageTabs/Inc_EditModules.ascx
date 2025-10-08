<%@ Control Language="VB" AutoEventWireup="false" Inherits="SV.Portal.UI.Admin.ManageTabs.Inc_EditModules,SV.Portal.UI.Admin"%>
<%@ Register Assembly="DevExpress.Web.v16.1, Version=16.1.2.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.Web" TagPrefix="dx" %>
<%@ Register TagPrefix="SV" TagName="Title" Src="~/Controls/ModuleContainer.ascx"%>

<asp:UpdateProgress ID="UpdateProgress1" runat="server">
    <ProgressTemplate>
        <img src="/images/loading.gif" alt="Loading" />
        Loading...
    </ProgressTemplate>
</asp:UpdateProgress> 

<table>
    <tr>
        <td valign="top">
            <table >
	<tr>
	    <td valign="top" class="key" width="120px">
          Module</td>
		<td >
           
			&nbsp;<asp:Label ID="lbl_ModuleDef" runat="server" CssClass="subhead"></asp:Label><br />
			<div style="padding-left:3px"><asp:Label ID="lbl_ModuleDefDescrip" runat="server" ></asp:Label></div><br /></td>
	</tr>

	<tr>
		<td class="key" >
            Module name</td>
		<td >
             <asp:TextBox ID="moduleTitle" runat="server" Width="200px"></asp:TextBox>          
            <asp:RequiredFieldValidator ID="Require_Modulename" runat="server" ControlToValidate="moduleTitle"
                CssClass="NormalRed" Display="Dynamic" ErrorMessage="Bạn cần nhập tên module"
                ForeColor="Brown" SetFocusOnError="True"></asp:RequiredFieldValidator>
		</td>
	</tr>

    <tr>
        <td class="key" >
            Frame</td>
        <td >
            <asp:UpdatePanel ID="UpdatePanel1" UpdateMode ="Conditional" runat="server">
                <ContentTemplate>
                <asp:DropDownList ID="ddlContainer" runat="server" AutoPostBack="True" Width="200px"></asp:DropDownList>&nbsp;
                    <asp:HyperLink ID="hplSkinViewer" runat="server" NavigateUrl="#" CssClass="subhead">Xem trước</asp:HyperLink>&nbsp;
                </ContentTemplate>
                <%--<Triggers>
                    <asp:AsyncPostBackTrigger ControlID="ddlContainer" EventName="SelectedIndexChanged" />
                </Triggers>--%>
            </asp:UpdatePanel>        
        </td>
    </tr>
    <tr>
        <td class="key" >
            Content frame</td>
        <td >
            <asp:DropDownList ID="ddlPane" runat="server" Width="200px">
            </asp:DropDownList></td>
    </tr>
	<tr>
		<td  class="key" style="height: 28px;">
			Catch time
		</td>
		<td>
              <asp:TextBox ID="cacheTime" runat="server" Width="200px"></asp:TextBox> 
          
            (s)
            <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="cacheTime"
                CssClass="NormalRed" Display="Dynamic" ErrorMessage="Bạn chưa nhập dữ liệu" ForeColor="Brown"
                SetFocusOnError="True"></asp:RequiredFieldValidator><asp:CompareValidator ID="Valid_Cache"
                    runat="server" ControlToValidate="cacheTime" Display="Dynamic" ErrorMessage="Bạn cần nhập dữ liệu dạng số"
                    ForeColor="Brown" Operator="DataTypeCheck" SetFocusOnError="True" Type="Integer"></asp:CompareValidator></td>
	</tr>
	<tr>
	    <td class="key" style="height:28px;">
	        Cache Parametter
	    </td>
	    <td>
             <asp:TextBox ID="txtCacheParams" runat="server" Width="200px"></asp:TextBox> 
	        spit by "," <span style="font-weight:bold;color:Brown;">&</span>
	        <br /><asp:RegularExpressionValidator ID="RegularExpressionValidator1" runat="server" 
                ControlToValidate="txtCacheParams" Display="Dynamic" 
                ErrorMessage="Tham số Cache truyền vào không đúng" ForeColor="Brown" 
                ValidationExpression="(([a-z_0-9A-Z]+)(\&amp;[a-z_0-9A-Z])*)*"></asp:RegularExpressionValidator>
	    </td>
	</tr>
	</table>

        </td>
        <td valign="top">
                <table>
	<tr>
		<td  class="key" valign="top" >
            Permission
		</td>
		<td >
		    <table cellpadding="0" cellspacing="0">
                <tr>
                    <td>
                        <div class="subhead">Xem</div>
                        <asp:CheckBoxList ID="viewAuthRoles" runat="server" >
                        </asp:CheckBoxList></td>
                    <td><div class="subhead">Quản trị</div>
                        <asp:CheckBoxList ID="adminAuthRoles" runat="server" >
                        </asp:CheckBoxList></td>
                </tr>
            </table>
		</td>
	</tr>
    <tr>
        <td class="key"  valign="top">
            Other setting</td>
        <td >
            
        </td>
    </tr>
    </table>
        </td>
    </tr>
</table>

    <table cellpadding="2" cellspacing="1" width="100%" border="0" class="admintable">
    <tr>
        <td><asp:PlaceHolder ID="pldSetting"  runat="server"></asp:PlaceHolder></td>
    </tr>
    </table>
    <table cellpadding="2" cellspacing="1" border="0">
    <tr>
        <td width="120px">
        </td>
        <td >
            <asp:Button runat="server" ID="ApplyButton" Text="Cập nhật" Image-Url="/images/admin/save.png"></asp:Button>
              <asp:Button runat="server" ID="bt_Cancel" Text="Quay lại" Image-Url="/images/admin/back.png"></asp:Button>
   
        </td>
    </tr>
	
</table>
<div id='dragDiv' style="BORDER: #6796E9 1px solid; Z-INDEX: 1000; VISIBILITY: hidden; POSITION: absolute; TOP: 0px; BACKGROUND-COLOR: #fff">
    <div id='handle' class="DragBoxHeader">
        <table width="250px" cellpadding="0" cellspacing="0">
            <tr>
                <td style="width:70%">Interface Image</td>
                <td style="width:30%" align="right"><a href="javascript: void writeDrag.hide()"><img class='xBox' alt="close box" src="/images/close.gif" style="width:12px; height:12px; border:0px;"/></a></td>
            </tr>
        </table> 
    </div>
    <div id='cntnt' style="PADDING-RIGHT: 6px; PADDING-LEFT: 6px; PADDING-BOTTOM: 6px; PADDING-TOP: 6px"></div>
</div>					