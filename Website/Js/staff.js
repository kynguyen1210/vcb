              function getStaff(a,t,n) {
                  $(a).css('color','#800');
                  var StaffIDs ='<%=_StaffIDs %>';
                  var nhanvien = $('#<%=hdIDs.ClientID %>').val();
                  nhanvien = nhanvien.replace('_', '/');
                  if (t == 1) {
                      $.ajax({
                          type: "GET",
                          dataType: "text",
                          data: "depid=" + n + "&Ids=" + StaffIDs,
                          url: "/Popup/GetStaffInDeps.ashx",
                          success: function (text) {
                              $('#divStaff').html(text);
                              $("[id*=chkStaff]").each(function () {
                                  var  n=this.id.replace('chkStaff','');
                                  if (nhanvien.indexOf('/n'+n+'/')!=-1)
                                  {
                                      $(this).attr('checked', true);
                                  }
                              });

                          }
                      });
                  } else {
                      $.ajax({
                          type: "GET",
                          dataType: "text",
                          data: "group=" + n + "&Ids=" + StaffIDs,
                          url: "/Popup/GetStaffInDeps.ashx",
                          success: function (text) {
                              $('#divStaff').html(text);
                              $("[id*=chkStaff]").each(function () {
                                  var  n=this.id.replace('chkStaff','');
                                  if (nhanvien.indexOf('/n'+n+'/')!=-1)
                                  {
                                      $(this).attr('checked', true);
                                  }
                              });
                          }
                      });


                  }

              }

                          function SelectAllCheckboxes(type, chk) {
                              if (type == 1) {
                                  var PBIDs = '/';
                                  $('#<%=grvDep.ClientID %> >tbody >tr >td:nth-child(1)').find("input:checkbox").attr('checked', chk.checked);
                                  if (chk.checked == false) {
                                      $('#<%=PBIds.ClientID %>').val('/');
                                  }
                                  else {
                                      $('#<%=grvDep.ClientID %> >tbody >tr >td:nth-child(1)').find("input:checkbox").each(function () {
                                          PBIDs = (PBIDs + 'p' + $(this).attr('id').replace('chkEdit', '') + '/').replace('//', '/');
                                      })
                                      $('#<%=PBIds.ClientID %>').val(PBIDs);
                                  }
                              }
                              else {
                                  var Groups = '/';
                                  $('#<%=grvGroup.ClientID %> >tbody >tr >td:nth-child(1)').find("input:checkbox").attr('checked', chk.checked);
                                  if (chk.checked == false) {
                                      $('#<%=GroupIds.ClientID %>').val('/');
                                  }
                                  else {
                                      $('#<%=grvGroup.ClientID %> >tbody >tr >td:nth-child(1)').find("input:checkbox").each(function () {
                                          Groups = (Groups + 'g' + $(this).attr('id').replace('chkEdit', '') + '/').replace('//', '/');
                                      })
                                      $('#<%=GroupIds.ClientID %>').val(Groups);
                                  }


                              }
                          }

              function ChangeCheckBox(chk,type,n) {
                  var checked = false;
                  if (type == 1) {
                      var phongban = $('#<%=PBIds.ClientID %>').val();
                      if (chk.checked) {
                          if (phongban.indexOf('/p' + n.toString() + '/') == -1) {
                              phongban += '/p' + n.toString() + '/';
                          }
                      }
                      else {
                          var st = '/p' + n + '/';
                          phongban = phongban.replace(st, '/');
                      };

                      $('#<%=PBIds.ClientID %>').val(phongban.replace('//', '/'));
                  }
                  else {
                      var group = $('#<%=GroupIds.ClientID %>').val();
                      if (chk.checked) {
                          if (group.indexOf('/g' + n.toString() + '/') == -1) {
                              group += '/g' + n.toString() + '/';
                          }
                      }
                      else {
                          var st = '/g' + n + '/';
                          group = group.replace(st, '/');
                      };

                      $('#<%=GroupIds.ClientID %>').val(group.replace('//', '/'));


                  }
              }
              function ChangeStaff(chk, n) {                  
                  var nhanvien = $('#<%=hdIDs.ClientID %>').val();
                  nhanvien = nhanvien.replace('_', '/');
                  if (chk.checked) {
                      if (nhanvien.indexOf('/n' + n.toString() + '/') == -1) {
                          nhanvien = nhanvien + '/n' + n.toString();
                      }
                  }
                  else {
                      var st = '/n' + n +'/';
                      nhanvien = nhanvien.replace(st, '/');
                  };
                  nhanvien=nhanvien+'/'; 
                  $('#<%=hdIDs.ClientID %>').val(nhanvien.replace('//', '/'));

              }
              function ChangeAllStaff(chk, d, g){
                  var nhanvien = $('#<%=hdIDs.ClientID %>').val();
                  nhanvien = nhanvien.replace('_', '/');
                  if (chk.checked){
                      $("[id*=chkStaff]").each(function () {
                          $(this).attr('checked', true);
                          var  n=this.id.replace('chkStaff','');
                          if (nhanvien.indexOf('/n' + n.toString() + '/') == -1) {
                              nhanvien = nhanvien + '/n' + n.toString() ;
                          };                  
                      });
                  }
                  else
                  {
                      $("[id*=chkStaff]").each(function () {  
                          $(this).attr('checked', false );
                          var  n=this.id.replace('chkStaff','');
                          var st = '/n' + n+'/';
                          nhanvien = nhanvien.replace(st, '/');
                      });
                  };
                  nhanvien=nhanvien+'/';            
                  $('#<%=hdIDs.ClientID %>').val(nhanvien.replace('//', '/'));
              }
              function ReturnValue() {
                  var type=<%=_type %>;
                  var ctl='<%=_ctlname %>';                    
                  var vl1= ($('#<%=PBIds.ClientID%>').val()+$('#<%=GroupIds.ClientID %>').val()).replace('//','/');         
                
                  var link1 ='';
                  $.ajax({
                      type: "GET",
                      dataType: "text",
                      data: "t=2&link=" + vl1.replace('/','_'),
                      url: "/Popup/GetNameFromString.ashx",
                      success: function (text) {
                          link1=text;                                                                               
                      }
                  });                                  
                  var isAllStaff;
                  if ($('#<%=chkAllStaff.ClientID%>').is(':checked')) 
                  {
                      vl2="/-1/";
                      link2= "<span class='selectdep'>Tất cả thành viên</span>";                                         
                      window.opener.document.getElementById("divCBNhan").innerHTML=link1+link2 ; 
                  }
                  else
                  {
                      var vl2= $('#<%=hdIDs.ClientID%>').val().replace('//','/');               
                      var link2 ='';
                      $.ajax({
                          type: "GET",
                          dataType: "text",
                          data: "t=1&link=" + vl2.replace('/','_'),
                          url: "/Popup/GetNameFromString.ashx",
                          success: function (text) {
                              link2= text;                                         
                              window.opener.document.getElementById("divCBNhan").innerHTML=link1+link2 ;                                      
                          }
                      });                                
                  }
                  window.opener.document.getElementById(ctl+'hdCBNhan').value=(vl1 + vl2).replace('//','/');  
                                
                  // window.close();
              }

$(document).ready(function () {
    $('#verticalTab').easyResponsiveTabs({
        type: 'horizol',
        width: 'auto',
        fit: true
    });
    $('#<%=hdIDs.ClientID%>').val(StaffIDs);
});
