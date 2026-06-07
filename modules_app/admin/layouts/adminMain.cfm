<cfoutput>
<!doctype html>
<html lang="en">
<head>
	<!--- Metatags --->
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">

	<!---Base URL --->
	<base href="#event.getHTMLBaseURL()#" />

	<!--- Linking custom css --->
	<link rel="stylesheet" href="/modules_app/admin/includes/css/style.css">

	<!---CSS- Bootstrap  - Alpine.js font awesome, google fonts--->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-rbsA2VBKQhggwzxH7pPCaAqO46MgnOM80zW1RWuH61DGLwZJEdK2Kadq2F9CUG65" crossorigin="anonymous">

	<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/7.0.0/css/all.min.css" integrity="sha512-DxV+EoADOkOygM4IR9yXP8Sb2qwgidEmeqAEmDKIOfPRQZOWbXCzLC6vjbZyy0vPisbH2SyW27+ddLVCN+OMzQ==" crossorigin="anonymous" referrerpolicy="no-referrer" />

    <!--- jQuery cdn --->
    <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.7.1/jquery.min.js"></script>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/jquery-validate/1.19.5/jquery.validate.min.js"></script>
    
	<!-- Jquery dataTable 
    <link rel="stylesheet" href="https://cdn.datatables.net/1.13.6/css/jquery.dataTables.min.css">--->
	<link rel="stylesheet" href="https://cdn.datatables.net/2.3.3/css/dataTables.dataTables.css">
	<link rel="stylesheet" href="https://cdn.datatables.net/responsive/3.0.6/css/responsive.dataTables.css">

	<!--- Chart JS --->
	<script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
	
	<!--- Title --->
	<title>ThemesLab -Admin</title>

</head>

<body class="d-flex flex-column ">

	<!---Top Header --->
	<section class="container-fluid">
	   <header class="row text-light d-flex justify-content-between" style="background-color: ##4B3FA0 !important;">
	      <!--- Logo div--->
	      <aside class="col-lg-3 d-flex align-items-center gap-3 py-2 px-3">
		     <img src="/modules_app/admin/includes/images/logo.png" alt="logo" class="img-fluid" width="50" height="50">
			 <h4 class="fs-5 fw-bold">ThemesLab-Admin</h4>
		  </aside>
          
		  <aside class="col-lg-9 d-flex align-items-center justify-content-end gap-4 px-3 py-2">
			<!--- Notification bell---> 
			<div class="position-relative d-inline-block" data-bs-toggle="modal" data-bs-target="##notificationModal">
              <i class="fa-solid fa-bell fs-2" id="notificationBell"></i>
                <span class="notifCount"> 
				    <cfif StructKeyExists(prc, "unAssignedNotification")>
                      <cfif prc.unAssignedNotification.recordCount EQ 0>
                         0
                        <cfelse>
                          #prc.unAssignedNotification.recordCount#
                      </cfif>
                    </cfif>
				</span>
            </div>
           <!--- Notification modal --->
           <cfif StructKeyExists(prc, "unAssignedNotification")>
               <div class="modal fade" id="notificationModal" tabindex="-1" aria-labelledby="exampleModalLabel" aria-hidden="true">
                <div class="modal-dialog" >
                  <div class="modal-content">
                    <div class="modal-header">
                        <h1 class="modal-title text-dark fs-5" id="exampleModalLabel">Notifications</h1>
                        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                    </div>
                    <div class="modal-body">
					  <cfif StructKeyExists(prc, "unAssignedNotification") AND prc.unAssignedNotification.recordCount GT 0 >
                          <ul>
						     <!--- If notifications present then show --->
							 <cfloop query="#prc.unAssignedNotification#">
						       <li class="notifBg my-3 p-3 rounded-2 align-items-center text-dark">
							     <p> A new template uploaded - <strong>#themeName#</strong> </p>
								 <a href="#event.buildLink('admin:reviewTemplate.index')#?templateId=#id#" >
								   <button class="btn btn-success mt-3 markAsReadBtn" style="font-size:14px">
								     View template
								   </button>
								 </a>
							   </li>
							 </cfloop>
					      </ul>
						  <!--- No unread left --->
						  <cfelse>
						      <p class="text-dark"> No unread notification .</p>
						</cfif>

                    </div>
                    <div class="modal-footer">
                        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Close</button>

                        <cfif StructKeyExists(prc, "unAssignedNotification") AND prc.unAssignedNotification.recordCount GT 0>
                            <a href="#event.buildLink('admin:unAssignTemplate.index')#" class="btn text-light" style="background-color:##4B3FA0">
                                View all templates
                            </a>
                        <cfelse>
                            <button type="button" class="btn text-light" style="background-color:##4B3FA0" disabled>
                                No new notification to show
                            </button>
                        </cfif>
                    </div>
                  </div>
                </div>
              </div>
		  </cfif>	

            <!--- Admin profile card--->
			<i class="fa-solid fa-circle-user fs-2" data-bs-toggle="modal" data-bs-target="##staticBackdrop"></i>
            
			<!--- admin detail model --->
			<div class="modal fade" id="staticBackdrop" data-bs-backdrop="static" data-bs-keyboard="false" tabindex="-1" aria-labelledby="staticBackdropLabel" aria-hidden="true">
              <div class="modal-dialog">
                <div class="modal-content" style="background-color:##4B3FA0">
				 <!---Modal Header--->
                  <div class="modal-header p-3">
                     <h1 class="modal-title fs-5 fw-semibold text-light" id="staticBackdropLabel">Admin details :</h1>
                  </div>
                  <!--- Modal body--->
                  <div class="modal-body  px-3 text-light">
				    <cfif StructKeyExists(prc,"Admin")>
					    <p> Admin Id :-   #prc.Admin.AdminId#</p>
						<p> Admin Name :- #prc.Admin.AdminName#</p>
						<p> Email :-  #prc.Admin.AdminEmail#</p>
					</cfif> 
				  </div>
                  <!--- Modal footer--->
                  <div class="modal-footer">
                     <button type="button" class="btn btn-light text-dark fw-semibold mx-2 px-2" data-bs-dismiss="modal">Close</button>
				     <!--- Logout button --->
                     <a href="#event.buildLink('admin:loginAdmin.doLogout')#">
					    <button type="button" class="btn btn-light text-dark fw-semibold mx-2 px-2 " data-bs-dismiss="modal"> <i class="fa-solid fa-right-from-bracket "></i> Logout</button>
				      </a>
                  </div> 
                </div>
              </div>
            </div>
		  </aside>
	   </header>
	</section>

    <!---Navbar and Common layout--->
	<section class="container-fluid ">
	  <div class="row">
		<!---Navbar--->
		<nav class="col-lg-2 text-light min-vh-100" style="background-color:##dee2f3 ">
         <!--- dashboard and users --->
		 <div class="mx-1 mt-4 rounded-3" style="background-color:##4B3FA0">
		    <ul style="padding-left:0px">
			    <!--- dashboard--->
		        <li>
				   <a href="#event.buildLink('admin:adminMain/index')#" class="text-light d-flex align-items-center gap-2 px-3 py-3">
			          <i class="fa-solid fa-chart-simple fs-4"></i>
			          <span class=""> Dashboard</span>
				   </a>
			    </li>

				 <!--- Total Users--->
		        <li>
				   <a href="#event.buildLink('admin:totalUsers/index')#" class="text-light d-flex align-items-center gap-2 px-3 py-3">
			          <i class="fa-solid fa-users-viewfinder fs-4"></i>
			          <span class=""> Total Users </span>
				   </a>
			    </li>

				<!--- Active Users --->
				<li>
				   <a href="#event.buildLink('admin:activeUsers/index')#" class="text-light d-flex align-items-center gap-2 px-3 py-3 ">
			          <i class="fa-solid fa-user-clock fs-4"></i>
			          <span class="">  Active Users </span>
				   </a>
			    </li>
			<ul>
		 </div>

         <!---Categories--->
		 <div class="mx-1 mt-4 rounded-3" style="background-color:##4B3FA0">
		    <ul style="padding-left:0px">
			  <!---Create categories--->
				<li>
				   <a href="#event.buildLink('admin:createCategories/index')#" class="text-light d-flex align-items-center gap-2 px-3 py-3 ">
					  <i class="fa-solid fa-circle-plus fs-4"></i>
			          <span class="">Create Categories </span>
				   </a>
			    </li>
				<!--- categories list--->
				<li>
				   <a href="#event.buildLink('admin:templateCategories/index')#" class="text-light d-flex align-items-center gap-2 px-3 py-3 ">
			          <i class="fa-solid fa-layer-group fs-4"></i>
			          <span class=""> Categories </span>
				   </a>
			    </li>
			<ul>
		 </div>

         <!--- templates--->
		  <div class="mx-1 mt-4 rounded-3" style="background-color:##4B3FA0 ">
		    <ul style="padding-left:0px">
			    
                <!--- template list --->
				<li>
				   <a href="#event.buildLink('admin:templateList/index')#" class="text-light d-flex align-items-center gap-2 px-3 py-3 ">
			          <i class="fa-solid fa-list-check fs-4"></i>
			          <span class="">Template List</span>
				   </a>
			    </li>
                <!---Approved template list --->
				<li>
				   <a href="#event.buildLink('admin:approvedTemplates/index')#" class="text-light d-flex align-items-center gap-2 px-3 py-3 ">
			          <i class="fa-solid fa-clipboard-check fs-4"></i>
			          <span class="">Approved  </span>
				   </a>
			    </li>
                <!--- rejected templates list--->
				<li>
				   <a href="#event.buildLink('admin:rejectedTemplates/index')#" class="text-light d-flex align-items-center gap-2 px-3 py-3 ">
			          <i class="fa-solid fa-ban fs-4"></i>
			          <span class=""> Rejected </span>
				   </a>
			    </li>
				<!--- Un-Assigned templates---> 
				<li>
				   <a href="#event.buildLink('admin:unAssignTemplate/index')#" class="text-light d-flex align-items-center gap-2 px-3 py-3 ">
					  <i class="fa-solid fa-circle-exclamation fs-4"></i>
			          <span class=""> Un-Assigned </span>
				   </a>
			    </li>
			<ul>
		  </div>

         <!--- Logout--->
		  <div class="mx-1 mt-4 rounded-3 mb-4" style="background-color:##4B3FA0">
		    <ul style="padding-left:0px">
			    <li>
				   <a href="#event.buildLink('admin:loginAdmin.doLogout')#" class="text-light d-flex align-items-center gap-2 px-3 py-3">
			          <i class="fa-solid fa-right-from-bracket fs-4"></i>
			          <span class=""> Logout</span>
				   </a>
			    </li>
			<ul>
		  </div>
		</nav> 

       <!---Model Pages--->
		<div class="col-lg-10 " style="padding-left: 0px; padding-right: 0px;">
	       <main class="flex-shrink-0">
		      #view()#
	       </main>
		</div>
	  </div>
	</section>

	<!---JavaScript- Bootstrap --->
	<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/js/bootstrap.min.js" integrity="sha384-cuYeSxntonz0PPNlHhBs68uyIAVpIIOZZ5JqeqvYYIcEL727kskC66kF92t6Xl2V" crossorigin="anonymous"></script>
	<!--<script src="https://cdn.datatables.net/1.13.6/js/jquery.dataTables.min.js"></script>-->
	<script src="https://cdn.datatables.net/2.3.3/js/dataTables.js"></script>
	<script src="https://cdn.datatables.net/responsive/3.0.6/js/dataTables.responsive.js"></script>
	<script src="https://cdn.datatables.net/responsive/3.0.6/js/responsive.dataTables.js"></script>
</body>
</html>

<script>
$(document).ready(function(){
    //  Check notification every 15 min and divert to dashboard page
	setInterval(function(){
	   const fetchNotificationUrl = "#event.buildLink('admin:adminMain.index')#";
	   window.location.href = fetchNotificationUrl;
    },900000); //15 min
   
});
</script>

</cfoutput>

