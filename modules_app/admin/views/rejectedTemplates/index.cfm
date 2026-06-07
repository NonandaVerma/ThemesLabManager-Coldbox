<cfoutput>
    <!---cb message box--->
    <div id="cbpop" class="position-fixed top-30 mt-4 fw-semibold" style="right:-500px; z-index: 9999;">
        #cbMessageBox().renderIt()#
    </div>
 
    <section class="mx-4 my-4 p-4 rounded-2 text-light" style=" background-color:##4B3FA0 ">
        <div class="mb-5 py-3 d-flex justfiy-content-center align-items-center gap-3" style="padding-left:0px">
              <div class="bg-light rounded-circle py-2 px-1">
                  <i class="fa-solid fa-ban dashboardCardIcons fs-2"></i> 
              </div>
              <h4 class="text-capitalize fw-bold fs-2">Rejected and In-Active Templates :</h4>
        </div>
        <!--- dyanamic template list table--->
        <table class="table table-bordered table-hover table-light text-dark align-middle" style="" id="themesTable">
           <thead class="table-dark">
               <tr>
                   <th></th>
                   <th>Template Name</th> 
                   <th>Description</th>
                   <th>Lab Status</th>
                   <th>View Details</th>
                   <th>Made by :</th>
                   <th>Created At:</th>
               </tr>
           </thead>
           <tbody>
               <cfif StructKeyExists(prc,"RejectedTemplatesList") AND prc.RejectedTemplatesList.recordCount GT 0>
                
                 <cfloop query="#prc.RejectedTemplatesList#">
                   <tr scope="row" id="row-#id#">
                      <td></td>
                      <td>#themeName#</td>
                      <td>#description#</td>
                      <td>
                          <cfset LabStatus = val(labStatus)>
                          <cfif LabStatus EQ 0>
                             Under-review
                            <cfelseif LabStatus EQ 1>
                              Approved
                            <cfelseif LabStatus EQ 2>
                              Rejected  
                            <cfelse>
                              Unknown  
                          </cfif>
                      </td>
                      <td>
                        <a class="text-dark" href="#event.buildLink('admin:reviewTemplate.index')#?templateId=#id#">
                            <i class="fa-solid fa-pen-to-square fs-4" data-id="#id#"></i>
                         </a>
                      </td>
                      <td>#userName#</td>
                      <td>
                          #dateFormat(created_at, "dd-mm-yy")#
                      </td>
                   </tr>
                 </cfloop>
              </cfif>
           </tbody>
        </table> 
    </section>
    
<script>
 $(document).ready(function () {

    //  When login failed
    const $popup = $("##cbpop");
    if ($popup.length > 0 && $popup.text().trim() !== "") {
  
      $popup.animate({ right: "0px" }, 1500); 
      setTimeout(function () {
        $popup.fadeOut(3000);
      }, 5000);
    };

    // Initialising datatable
    new DataTable('##themesTable', { 
       responsive: true,
       paging: true,
       searching: true,
       ordering: true,
       pageLength: 3,
       language: {
          emptyTable: "No rejected templates yet" 
        }
    });

  });
</script>

</cfoutput>