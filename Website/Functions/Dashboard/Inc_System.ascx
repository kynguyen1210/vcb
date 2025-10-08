<%@ Control Language="VB" AutoEventWireup="false" CodeFile="Inc_System.ascx.vb" Inherits="SV.Portal.UI.Dashboard.Inc_Default" %>

   

<%@ Register assembly="DevExpress.XtraCharts.v16.1.Web, Version=16.1.2.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" namespace="DevExpress.XtraCharts.Web" tagprefix="dx" %>
<%@ Register assembly="DevExpress.XtraCharts.v16.1, Version=16.1.2.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" namespace="DevExpress.XtraCharts" tagprefix="dx" %>

   

<div>
    <div style="clear:both; font-family:Arial; font-size:12px; text-align:center;">
     <asp:SqlDataSource ID="ChartSource" ConnectionString="<%$ ConnectionStrings:PortalConnectionString %>" runat="server"
          SelectCommand="B_SIL_DASHBOAD_CHART1" SelectCommandType="StoredProcedure">         
    </asp:SqlDataSource>
<dx:WebChartControl ID="WebChartControl1" runat="server" CrosshairEnabled="True" DataSourceID="ChartSource" Height="300px" SeriesDataMember="Type" Width="300px">
    <DiagramSerializable>
        <dx:XYDiagram>
            <axisx visibleinpanesserializable="-1">
                <visualrange autosidemargins="False" sidemarginsvalue="0" />
                <wholerange autosidemargins="False" sidemarginsvalue="0" />
            </axisx>
            <axisy visibleinpanesserializable="-1">
            </axisy>
        </dx:XYDiagram>
    </DiagramSerializable>
<Legend Name="Default Legend" Font="Arial, 10pt"></Legend>
    <SeriesTemplate ArgumentDataMember="TimeLine" ValueDataMembersSerializable="Value">
        <ViewSerializable>
            <dx:AreaSeriesView Transparency="0">
            </dx:AreaSeriesView>
        </ViewSerializable>
    </SeriesTemplate>
    <Titles>
        <dx:ChartTitle Font="Times New Roman, 12pt, style=Bold" Text="Tổng hợp khối lượng giao dịch trong tháng(triệu)" />
    </Titles>
   
</dx:WebChartControl>
</div>
                                                                                        
   <div style="clear:both; padding-top:5px; padding-bottom:20px; width:90%; margin:0px auto; padding-bottom:20px"">
                                                    <div style="width:33%; float:left;text-align:center; padding-top:10px;">
                                                      <b style="padding:10px; color:#0094ff; font-family:Arial; font-size:50px;">
                                                            <asp:Label runat="server" ID="lb1"></asp:Label> triệu
                                                        </b>
                                                             <p style="font-size:20px; font-family:Arial;font-weight:bold">
                                                                 <%=Title1 %>
                                                             </p>
                                                    </div>
                                                    <div style="width:33%; float:left; text-align:center; padding-top:10px;">
                                                        
                                                         <b style="padding:10px; color:#ffd800; font-family:Arial; font-size:50px;">
                                                            <asp:Label runat="server" ID="lb2"></asp:Label> triệu
                                                        </b>
                                                             <p style="font-size:20px; font-family:Arial;font-weight:bold">
                                                                    <%=Title2 %>
                                                             </p>
                                                      
                                                       

                                                    </div>
                                                    <div style="width:33%; float:left; text-align:center; padding-top:10px;">
                                                        
                                                         <b style="padding:10px; color:#ff0000; font-family:Arial; font-size:50px;">
                                                             
                                                             <asp:Label runat="server" ID="lb3"></asp:Label> triệu
                                                        </b>
                                                        <p style="font-size:20px; font-family:Arial; font-weight:bold">
                                                               <%=Title3 %>
                                                            </p>
                                                      
                                                    </div>
                                                </div>
   <div style="padding-bottom:20px;"></div>                                                             

</div>
<asp:HiddenField runat="server" ID="hdWScreen" />
<script>

</script>