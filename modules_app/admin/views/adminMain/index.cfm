<cfoutput>
<!---Cb message box --->
<div id="cbPopup" class="position-fixed top-30 mt-5 fw-semibold" style="right:-500px; z-index: 9999;">
  #cbMessageBox().renderIt()#
</div>
     
<!--- dashboard cards row--->   
<section class="row g-4 mx-2 my-1">
    <!--- Total--->
    <div class="col-12 col-sm-6 col-md-4 col-lg-3">
     <a href="#event.buildLink('admin:templateList/index')#">
        <div class="d-flex align-items-center dashboardCards text-light rounded-3 p-3 h-100">
            <aside class="bg-light p-2 rounded-circle">
                <img src="/modules_app/admin/includes/images/total.png" alt="icon" class="img-fluid rounded-circle" width="50" height="50">
            </aside>
            <aside class="mx-3">
                <h5>Total templates</h5>
              <cfif StructKeyExists(prc, "qryDashBoardData")>
                <p> #prc.qryDashBoardData.totalTemplates#</p>
              <cfelse>
                <p>Loading ...</p>    
              </cfif>  
            </aside>
        </div>
     </a>    
    </div>

    <!--- Approved and active--->
    <div class="col-12 col-sm-6 col-md-4 col-lg-3">
      <a href="#event.buildLink('admin:approvedTemplates/index')#">
        <div class="d-flex align-items-center dashboardCards text-light rounded-3 p-3 h-100">
            <aside class="bg-light p-2 rounded-circle">
                <img src="/modules_app/admin/includes/images/active.png" alt="icon" class="img-fluid rounded-circle" width="50" height="50">
            </aside>
            <aside class="mx-3">
                 <h5>Approved & Active </h5>
              <cfif StructKeyExists(prc, "qryDashBoardData")>
                <p> #prc.qryDashBoardData.activeTemplates# templates</p>
              <cfelse>
                <p>Loading ...</p>    
              </cfif> 
            </aside>
        </div>
      </a>
    </div>
    
    <!--- Rejected and Inactive--->
    <div class="col-12 col-sm-6 col-md-4 col-lg-3">
      <a href="#event.buildLink('admin:rejectedTemplates/index')#">
        <div class="d-flex align-items-center dashboardCards text-light rounded-3 p-3 h-100">
            <aside class="bg-light p-2 rounded-circle">
                <img src="/modules_app/admin/includes/images/inactive.png" alt="icon" class="img-fluid rounded-circle" width="50" height="50">
            </aside>
            <aside class="mx-3">
                <h5>Rejected and Inactive</h5>
              <cfif StructKeyExists(prc, "qryDashBoardData")>
                <p>  #prc.qryDashBoardData.inActiveTemplates# templates</p>
              <cfelse>
                <p>Loading ...</p>    
              </cfif> 
            </aside>
        </div>
      </a>
    </div>

    <!--- Unassigned --->
    <div class="col-12 col-sm-6 col-md-4 col-lg-3">
      <a href="#event.buildLink('admin:unAssignTemplate/index')#">
        <div class="d-flex align-items-center dashboardCards text-light rounded-3 p-3 h-100">
            <aside class="bg-light p-2 rounded-circle">
                <img src="/modules_app/admin/includes/images/unAssigned.png" alt="icon" class="img-fluid rounded-circle" width="50" height="50">
            </aside>
            <aside class="mx-3">
                <h5>Unassigned</h5>
              <cfif StructKeyExists(prc, "qryDashBoardData")>
                <p>  #prc.qryDashBoardData.unAssignedtemplates# templates</p>
              <cfelse>
                <p>Loading ...</p>    
              </cfif>
            </aside>
        </div>
      </a>
    </div>
</section>

<!---total category Chart and active user details --->
<section class="row justify-content-between mx-4 my-4">
   <aside class="col-lg-7  rounded-3 chartCard mb-2">
      <cfif StructKeyExists(prc,"qryDashBoardData") AND prc.qryDashBoardData.totalCategories GT 0>
         <canvas id="categoryStats" class="p-4"></canvas>
      <cfelse>
         <div class="card h-100 border-0 shadow-sm d-flex align-items-center justify-content-center" style="min-height:220px;">
            <img src="/modules_app/admin/includes/images/noChart.png" class="img-fluid">
         </div>
      </cfif>
   </aside>
   <aside class="col-lg-4 " >
      <!--- Total users--->
       <a href="#event.buildLink('admin:totalUsers/index')#">
         <div class="col-12 mb-4">
           <div class="d-flex align-items-center userDeatilsCard text-dark rounded-3 p-3 h-100">
               <aside class="bg-light p-2 rounded-circle">
                  <img src="/modules_app/admin/includes/images/totalUser.png" alt="icon" class="img-fluid rounded-circle"  width="50" height="50">
               </aside>
               <aside class="mx-3">
                 <h5>Total Registered Users</h5>
                 <cfif StructKeyExists(prc, "qryDashBoardData")>
                   <p> #prc.qryDashBoardData.totalUsers#</p>
                 <cfelse>
                   <p>Loading ...</p>    
                 </cfif>
               </aside>
           </div>
         </div>
       </a>  

      <!--- Active users--->
      <a href="#event.buildLink('admin:activeUsers/index')#">
        <div class="col-12 mb-4">
          <div class="d-flex align-items-center userDeatilsCard text-dark rounded-3 p-3 h-100">
              <aside class="bg-light p-2 rounded-circle">
                <img src="/modules_app/admin/includes/images/activeUser.png" alt="icon" class="img-fluid rounded-circle"  width="50" height="50">
              </aside>
              <aside class="mx-3">
                 <h5>Active Users</h5>
                <cfif StructKeyExists(prc, "qryDashBoardData")>
                  <p> #prc.qryDashBoardData.activeUsers#</p>
                <cfelse>
                  <p>Loading ...</p>    
                </cfif>
              </aside>
          </div>
        </div>
      </a>

   </aside>
</section>

<!---Pie Charts --->
<section class="row justify-content-between  mx-4 ">
   <aside class="col-lg-6  rounded-3 chartCard my-2">
     <cfif StructKeyExists(prc,"qryDashBoardData") AND (prc.qryDashBoardData.totalTemplates GT 0)>
         <canvas id="templateStatusChart" class="p-4"></canvas>
      <cfelse>
         <div class="card h-100 border-0 shadow-sm d-flex align-items-center justify-content-center" style="min-height:220px;">
            <img src="/modules_app/admin/includes/images/noChart.png" class="img-fluid">
         </div>
      </cfif>
   </aside>
   <aside class="col-lg-6  rounded-3 chartCard my-2">
      <canvas id="categoryStatusChart" class="p-4"></canvas>
      <div id="chartFallBack"></div>
   </aside>
</section>

<script>
$(document).ready(function(){
//   Cb message box ---
  const $cbPopupMessage = $("##cbPopup");
  if ($cbPopupMessage.length > 0 && $cbPopupMessage.text().trim() !== "") {
  
    $cbPopupMessage.animate({ right: "0px" }, 1000); 
    setTimeout(function () {
      $cbPopupMessage.fadeOut(1300);
    }, 3000);
  }

 // Charts---
  const dashboardStats = #serializeJSON(prc.qryDashBoardData)#;
  const dashTemplateCategoryStats = #serializeJSON(prc.qryDashBoardData.templateCategory)#;

  const templateCategoryLabel = dashTemplateCategoryStats.DATA.map(item => item[0]);
  const templateCategoryCount = dashTemplateCategoryStats.DATA.map(item => item[1]);
  
  const totalTemplates = dashboardStats.TOTALTEMPLATES ;
  const activeTemplates = dashboardStats.ACTIVETEMPLATES ;
  const inactiveTemplates = dashboardStats.INACTIVETEMPLATES ;

  const unAssignedtemplates = dashboardStats.UNASSIGNEDTEMPLATES ;

  const totalCategories = dashboardStats.TOTALCATEGORIES;
  const activeCategories = dashboardStats.ACTIVECATEGORIES ;
  const inactiveCategories = ( totalCategories - activeCategories ) ;

  // (Pie Chart) Template details--
  const templateStatusChart = $("##templateStatusChart");
  new Chart(templateStatusChart, {
    type: 'pie',
    data: {
      labels: ['Active templates', 'Inactive templates', 'Total Templates','Unassigned Templates'],
      datasets: [{
        label: 'Count',
        data: [activeTemplates, inactiveTemplates, totalTemplates, unAssignedtemplates ],
        borderWidth: 1, 
        backgroundColor: ['##6e5bfdff', '##4436adff', '##8c7fe9ff', "##6452caff", "##9B59B6"],
      }]
    },
    options: {
      responsive: true,
      maintainAspectRatio: false, 
      plugins: {
        title: {
          display: true,
          text: 'Template Status Overview',
          color: '##333',
          font: {
            size: 16,
            weight: 'bold',
            family: 'Poppins, Arial, sans-serif'
          },
          padding: {
            top: 10,
            bottom: 20
          }
        },
        legend: {
          position: 'bottom'
        }
      },
      scales: {
        y: {
          beginAtZero: true
        }
      }
    }
  });

  // (Pie Chart) Category details--
  const categoryStatusChart = $("##categoryStatusChart");
  if(templateCategoryCount.length > 0 && templateCategoryCount.some(val => val > 0)){
    new Chart(categoryStatusChart, {
      type: 'pie',
      data: {  
        labels: templateCategoryLabel,
        datasets: [{
          label: 'Count',
          data: templateCategoryCount,
          borderWidth: 1, 
          backgroundColor: ['##6e5bfdff', '##4436adff', '##8c7fe9ff',"##5D3FD3","##6452caff", "##9B59B6"],
        }]
      },
      options: {
        responsive: true,
        maintainAspectRatio: false, 
        plugins: {
          title: {
            display: true,
            text: 'Categories Overview',
            color: '##333',
            font: {
              size: 16,
              weight: 'bold',
              family: 'Poppins, Arial, sans-serif'
            },
            padding: {
              top: 10,
              bottom: 20
            }
          },
          legend: {
            position: 'bottom'
          }
        },
        scales: {
          y: {
             beginAtZero: true
          }
        }
      }
    });
  }
  else{
    categoryStatusChart.replaceWith( 
      `<div class="d-flex align-items-center justify-content-center p-5 text-muted border rounded bg-light">
       <img src="/modules_app/admin/includes/images/noChart.png" class="img-fluid">
    </div>`);
  } 


  //  Doghnut chart
  const categoryStats = $("##categoryStats");
  new Chart(categoryStats, {
       type: 'doughnut',
       data: {
         labels: ['Active categories', 'Inactive categories', 'Total Categories'],
         datasets: [{
           label: "Count",
           data: [activeCategories, inactiveCategories, totalCategories],
           backgroundColor: ["##6A5ACD","##7B68EE","##9370DB"],
           borderWidth: 1
         }]
      },
      options: {
        responsive: true,
        maintainAspectRatio: false, 
        plugins :{
          title: {
            display: true,
            text: "Categories Statistics",
            color: '##333',
            font: {
              size: 16,
              weight: 'bold',
              family: 'Poppins, Arial, sans-serif'
            },
            padding: {
              top: 10,
              bottom: 20
            }
          },
          legend: {
            position: 'bottom'
          }
        },
        scales: {
          y: {
            beginAtZero: true
          }
        }
      }
  });

});

</script>
</cfoutput>