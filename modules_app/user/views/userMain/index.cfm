<cfoutput>
   <!--- Cb message box--->
   <div id="cbPopup" class="position-fixed top-0 mt-5 fw-semibold p-3" style="right:0px; z-index: 9999;">
      <p class="fs-3 p-3"> #cbMessageBox().renderIt()#</p>
   </div>

   <h1 class="px-3 pt-3 pb-3 fw-bold text-secondary fs-3  text-center text-lg-start">Dashboard</h1>

  <div class="container ">
    <div class="row">

      <!-- Charts Section -->
      <div class="col-lg-9 col-md-12">
         <div class="mb-3 d-flex flex-wrap justify-content-lg-start justify-content-center align-items-center  chart-container">
          <!-- Doughnut Chart categories -->
           <div class="chart-wrapper rounded-3 chartCard">
               <canvas id="doughnutChart" class="p-4"></canvas>
               <div id="chartFallBack"></div>
           </div>
           <!-- Pie Charts Total template and active templates -->
           <div class="chart-wrapper rounded-3 chartCard">
            <cfif StructKeyExists(prc, "qryDashBoardData") AND prc.qryDashBoardData.TOTALTEMPLATES GT 0 >
                 <canvas id="pieChart" class="p-4"></canvas>
              <cfelse>
                 <div class="card h-100 border-0 shadow-sm d-flex align-items-center justify-content-center" style="min-height:220px;">
                    <img src="/modules_app/user/includes/images/noChart.png" class="img-fluid">
                 </div>
            </cfif>
           </div>
         </div>
      </div>

      <!-- Cards Section -->
      <div class="col-lg-3  col-md-12">
         <!-- Total Templates -->
         <div class="rounded-3 dashBoardCards px-4 mb-3">
           <a href="#event.buildLink('user:templateList.index')#" style="color:##4B3FA0 !important;">
             <img src="includes/images/ic3.png" alt="icon" class="img-fluid rounded-circle mt-3 mb-2" width="50" height="50">
             <h5 class="fw-bold">Total Templates:</h5>
             <p class="pb-2 fw-semibold">
               <cfif StructKeyExists(prc, "qryDashBoardData")>
                 #prc.qryDashBoardData.totalTemplates# templates
               <cfelse>
                 <div class="spinner-border text-light mt-3" role="status" style="color:##4B3FA0 !important;">
                   <span class="visually-hidden">Loading...</span>
                 </div>
               </cfif>
             </h6>
           </a>
         </div>

         <!-- Active Templates -->
         <div class="rounded-3 dashBoardCards px-4 mb-3">
           <a href="#event.buildLink('user:templateList.index')#" style="color:##4B3FA0 !important;">
              <img src="includes/images/ic2.png" alt="icon" class="img-fluid rounded-circle mt-3 mb-2" width="50" height="50">
             <h5>Active Templates:</h5>
             <h6 class="pb-4">
               <cfif StructKeyExists(prc, "qryDashBoardData")>
                 #prc.qryDashBoardData.activeTemplates# templates
               <cfelse>
                 <div class="spinner-border text-light mt-3" role="status" style="color:##4B3FA0 !important;">
                   <span class="visually-hidden">Loading...</span>
                 </div>
               </cfif>
             </h6>
           </a>
         </div>

         <!-- Inactive Templates -->
         <div class="rounded-3 dashBoardCards px-4 mb-3">
           <a href="#event.buildLink('user:templateList.index')#" style="color:##4B3FA0 !important;">
              <img src="includes/images/ic1.png" alt="icon" class="img-fluid rounded-circle mt-3 mb-2" width="50" height="50">
             <h5>Inactive templates:</h5>
             <h6 class="pb-4">
               <cfif StructKeyExists(prc, "qryDashBoardData")>
                  #(prc.qryDashBoardData.totalTemplates - prc.qryDashBoardData.activeTemplates)#  template
               <cfelse>
                 <div class="spinner-border text-light mt-3" role="status" style="color:##4B3FA0 !important;">
                   <span class="visually-hidden">Loading...</span>
                 </div>
               </cfif>
             </h6>
           </a>
         </div>
      </div>
      <!---Card section over--->
    </div>
  </div>

<script>

$(document).ready( function(){
  // Cb message box animate
  const $cbPopupMessage = $("##cbPopup");
  if ($cbPopupMessage.length > 0 && $cbPopupMessage.text().trim() !== "") {
      $cbPopupMessage.animate({ right: "0px" }, 1000); 
      setTimeout(function () {
        $cbPopupMessage.fadeOut(1000);
      }, 3000);
  }

  // Charts---
  const dashboardStats = #serializeJSON(prc.qryDashBoardData)#;
  const dashTemplateCategoryStats = #serializeJSON(prc.qryDashBoardData.templateCategory)#;

  const templateCategoryLabel = dashTemplateCategoryStats.DATA.map(item => item[0]);
  const templateCategoryCount = dashTemplateCategoryStats.DATA.map(item => item[1]);
  
  const activeTemplates = dashboardStats.ACTIVETEMPLATES ;
  const totalTemplates = dashboardStats.TOTALTEMPLATES ;
  const inactiveTemplates = (totalTemplates - activeTemplates);

  // Doghnut chart
  const doughnutChart = $("##doughnutChart");
  if(templateCategoryCount.length > 0 && templateCategoryCount.some(val => val > 0)){
    new Chart(doughnutChart, {
        type: 'doughnut',
        data: {
                labels: templateCategoryLabel,
                datasets: [{
                              label: 'Count',
                              data: templateCategoryCount,
                              borderWidth: 1,
                              backgroundColor: [ "##5D3FD3","##7B68EE", "##9B59B6","##8120f0ff","##613897ff","##BA55D3","##9370DB", "##DDA0DD","##B19CD9","##E6E6FA", "##7115c7ff"]
                           }]
              },
         options: {
                     responsive: true,
                     plugins :{
                                  title: {
                                            display: true,
                                            text: 'Template categories Overview',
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
    doughnutChart.replaceWith( 
      `<div class="d-flex align-items-center justify-content-center p-5 text-muted border rounded bg-light">
       <img src="includes/images/noChart.png" class="img-fluid">
    </div>`);
  }

  // Pie Chart details --
  const pieChart = $("##pieChart");
  new Chart(pieChart, {
    type: 'pie',
    data: {
      labels: ['Active templates', 'Inactive templates', 'Total templates'],
      datasets: [{
        label: 'Template Status',
        data: [activeTemplates, inactiveTemplates,totalTemplates ],
        borderWidth: 1, 
        backgroundColor: ['##a299e6ff', '##7063d6ff', '##8c7fe9ff'],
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

});

</script>
</cfoutput>