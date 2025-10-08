<%@ Control Language="VB" AutoEventWireup="false" CodeFile="Inc_Default.ascx.vb" Inherits="SV.Portal.UI.TCDB.DanhMuc.chuong.Inc_Default" %>
<%@ Register Assembly="DevExpress.Web.v16.1, Version=16.1.2.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.Web" TagPrefix="dx" %>

<div class="pane_input">
        <div style="margin:0px auto;">
        <dx:ASPxGridView runat="server" AutoGenerateColumns="False" 
            DataSourceID="SQLDataSource" Width="100%" ID="grid" OnCustomCallback="grid_CustomCallback" EnableRowsCache="false" 
             
        KeyFieldName="ID" ClientInstanceName="grid" Styles-RowHotTrack-BackColor="Window" Styles-RowHotTrack-Cursor="pointer" 
            SettingsBehavior-EnableRowHotTrack="true" PreviewFieldName="Remark" Theme="MetropolisBlue" Font-Names="Arial" Font-Size="12px">            
            <Columns>                
                <dx:GridViewDataTextColumn FieldName="ID" VisibleIndex="1" ReadOnly="True" Visible="false"></dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn FieldName="ActionTypeId" VisibleIndex="2" Caption="Loại" Width="100px" Visible="false" />
                <dx:GridViewDataTextColumn FieldName="ActionTypeName" VisibleIndex="2" Caption="Loại" Width="100px" />
                <dx:GridViewDataTextColumn FieldName="ObjectID" VisibleIndex="2" Caption="ObjID" Width="100px" Visible="false" />
                <dx:GridViewDataTextColumn FieldName="ObjectNumber" Caption="Số/ SCT" VisibleIndex="3" Width="100px"/>
                <dx:GridViewDataTextColumn FieldName="Module" Caption="Loại giao dịch" VisibleIndex="3" Visible="false"/>
                <dx:GridViewDataTextColumn FieldName="ObjectTitle" Caption="Object Title" VisibleIndex="3" Visible="false"/>
                 <dx:GridViewDataTextColumn FieldName="CurrentWorkflowStepId" Caption="CurrentWorkflowStepId" VisibleIndex="3" Visible="false"/>

                <dx:GridViewDataTextColumn FieldName="IsFinal" Caption="IsFinal" VisibleIndex="3" Visible="false"/>
                  <dx:GridViewDataTextColumn Caption="Công việc" UnboundType="String" VisibleIndex="4" Width="350px" Settings-AllowAutoFilter="False">
                      <EditFormSettings Visible="False" />
						<DataItemTemplate>                           
                            <dx:ASPxHyperLink ID="hyperDetailLink" runat="server" OnInit="hyperDetailLink_Init">                                
							</dx:ASPxHyperLink>
                        </DataItemTemplate>
                      </dx:GridViewDataTextColumn>               
                <dx:GridViewDataTextColumn FieldName="ObjectType" Caption="Kiểu" VisibleIndex="5" Width="150px"/>                
                <dx:GridViewDataTextColumn FieldName="ReceivedDate" Caption="Ngày nhận" VisibleIndex="6" Width="200px"/>
                <dx:GridViewDataTextColumn FieldName="AssignBy" Caption="Người gán" VisibleIndex="6" Width="150px"/>
                <dx:GridViewDataTextColumn FieldName="CurrentWorkflowStepName" Caption="Bước" VisibleIndex="7" Width="250px"/>            
               <dx:GridViewDataTextColumn FieldName="Total" Caption="Số tiền" VisibleIndex="7" Width="250px" PropertiesTextEdit-DisplayFormatString="n0"/> 
                <dx:GridViewDataTextColumn Caption="#" UnboundType="String" VisibleIndex="0" Settings-AllowAutoFilter="False">
                      <EditFormSettings Visible="False" />
						<DataItemTemplate>
							<dx:ASPxHyperLink ID="hyperNextLink" runat="server" OnInit="hyperNextLink_Init">                                
							</dx:ASPxHyperLink>
                            <dx:ASPxHyperLink ID="hyperRejectLink" runat="server" OnInit="hyperRejectLink_Init">                                
							</dx:ASPxHyperLink>
                            <dx:ASPxHyperLink ID="hyperReAssignLink" runat="server" OnInit="hyperReAssignLink_Init">                                
							</dx:ASPxHyperLink>
                            <dx:ASPxHyperLink ID="hyperHistoryLink" runat="server" OnInit="hyperHistoryLink_Init">                                
							</dx:ASPxHyperLink>
						</DataItemTemplate>
					</dx:GridViewDataTextColumn>
            </Columns> 
            
            <FormatConditions>
                <dx:GridViewFormatConditionHighlight FieldName="ActionTypeName" Expression="ActionTypeName='Working'" Format="LightRedFillWithDarkRedText" /> 
                <dx:GridViewFormatConditionHighlight FieldName="ActionTypeName" Expression="ActionTypeName='Management'" Format="GreenFillWithDarkGreenText" />
            </FormatConditions> 
            <SettingsBehavior AllowGroup="true" AutoExpandAllGroups="true" EnableRowHotTrack="true"  />         
            <SettingsPager PageSize="500" Mode="ShowAllRecords"></SettingsPager> 
            <Styles>
                <RowHotTrack BackColor="LightBlue"></RowHotTrack>
            </Styles>        
            <Settings HorizontalScrollBarMode="Auto" VerticalScrollBarMode="Auto" ShowFilterRow="true" AutoFilterCondition="Contains"  />     
        </dx:ASPxGridView>
<asp:SqlDataSource ID="SQLDataSource" ConnectionString="<%$ ConnectionStrings:PortalConnectionString %>" runat="server" 
    SelectCommand="select a.*, b.UserName AssignBy from WF_ObjectAssignedUser a left outer join Users b on a.AssignedBy=b.UserID
     where a.userid in (select roleid from UserRole where Userid=@userid)  and iscomplete=0 order by ReceivedDate desc" SelectCommandType="Text">
    <SelectParameters>
        <asp:Parameter Name="userid" Type="Int32" />
    </SelectParameters>
</asp:SqlDataSource>
     
     
   <dx:ASPxPopupControl ID="popupControl" runat="server" ClientInstanceName="popupControl" 
       CloseAction="CloseButton" Height="500px" Modal="True" Width="700px" 
       PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" HeaderText="">
			<ContentCollection>
				<dx:PopupControlContentControl runat="server">                    
				</dx:PopupControlContentControl>
			</ContentCollection>
		</dx:ASPxPopupControl>
    <dx:ASPxPopupControl ID="popupHistory" runat="server" ClientInstanceName="popupHistory" 
       CloseAction="CloseButton" Height="500px" Modal="True" Width="600px" 
       PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" HeaderText="">
			<ContentCollection>
				<dx:PopupControlContentControl runat="server">                    
				</dx:PopupControlContentControl>
			</ContentCollection>
		</dx:ASPxPopupControl>
       <dx:ASPxPopupControl ID="popupDetail" runat="server" ClientInstanceName="popupDetail" 
       CloseAction="CloseButton" Height="700px" Modal="True" Width="1000px" 
       PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" HeaderText="Chi tiết">
			<ContentCollection>
				<dx:PopupControlContentControl runat="server">                    
				</dx:PopupControlContentControl>
			</ContentCollection>
		</dx:ASPxPopupControl> 
</div>
 </div>
<asp:HiddenField runat="server" ID="hdHeight" Value="450" />

<script type="text/javascript">        
        function ShowInfo(contentUrl) {
            popupControl.SetContentUrl(contentUrl);
            popupControl.Show();
        }
        function ShowDetail(contentUrl) {
            popupControl.SetContentUrl(contentUrl);
            popupControl.Show();
        }
        function ShowHistoryInfo(contentUrl) {
            popupHistory.SetContentUrl(contentUrl);
            popupHistory.Show();
        }

        function Refresh() {
            grid.PerformCallback();           
            popupControl.Hide();
            popupHistory.Hide();
            popupDetail.Hide();
        }
         $j(document).ready(function () {
             var height = Math.max(0, document.documentElement.clientHeight - 180);            
             $j('#<%=hdHeight.ClientID%>').val(height);
             grid.SetHeight(height);
             if (height != grid.GetHeight())
                 grid.AdjustControl();       
            })   

    </script>