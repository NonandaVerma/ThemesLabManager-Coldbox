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
	<link rel="stylesheet" href="/modules_app/user/includes/css/style.css">

	<!---CSS- Bootstrap  - Alpine.js font awesome, google fonts--->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-rbsA2VBKQhggwzxH7pPCaAqO46MgnOM80zW1RWuH61DGLwZJEdK2Kadq2F9CUG65" crossorigin="anonymous">

	<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/7.0.0/css/all.min.css" integrity="sha512-DxV+EoADOkOygM4IR9yXP8Sb2qwgidEmeqAEmDKIOfPRQZOWbXCzLC6vjbZyy0vPisbH2SyW27+ddLVCN+OMzQ==" crossorigin="anonymous" referrerpolicy="no-referrer" />

    <!--- jQuery cdn --->
    <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.7.1/jquery.min.js"></script>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/jquery-validate/1.19.5/jquery.validate.min.js"></script>
    
	<!--- Jquery dataTable 
    <link rel="stylesheet" href="https://cdn.datatables.net/1.13.6/css/jquery.dataTables.min.css">--->
	<link rel="stylesheet" href="https://cdn.datatables.net/2.3.3/css/dataTables.dataTables.css">
	<link rel="stylesheet" href="https://cdn.datatables.net/responsive/3.0.6/css/responsive.dataTables.css">

	<!--- Chart JS --->
	<script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
	
	<!--- Title --->
	<title>ThemesLab -User</title>

</head>

<body class="d-flex flex-column ">

	<!--- Common layout --->
	<section class="container-fluid ">
	    <div class="row">
		    <!---Navbar--->
		    <nav class="col-lg-2 py-3 text-light min-vh-100" style="background-color:##4B3FA0">
			   
			    <div class="mb-5 d-flex align-items-center gap-3 ">
				    <img src="/modules_app/user/includes/images/logo.png" alt="logo" class="img-fluid bg-light rounded-circle p-1" width="50" height="50">
				    <h4 class="fs-5 fw-bold">ThemesLab-User Panel</h4>
				</div>

				<div class="my-3">
				      <cfset SessionStorage = getInstance("sessionStorage@cbStorages")>
                      <cfset user = SessionStorage.get("user")>
				   <ul>

				      <cfif !isNull(user)>
				         <a href="#event.buildLink('main/index')#">
						    <li class="text-light d-flex align-items-center gap-2 px-2 py-3 menu" >
							     <i class="fa-solid fa-house"></i>
							     <span class="px-1">Back to Home</span>
						    </li>
					      </a>
                      </cfif>

					  <a href="#event.buildLink('user/userMain/index')#">
						<li class="text-light d-flex align-items-center gap-2 px-2 py-3 menu" >
							 <i class="fa-solid fa-grip "></i>
							 <span class="px-1"> Dashboard</span>
						</li>
					  </a>

					  <a href="#event.buildLink('user/createTemplate/index')#">
						<li class="text-light d-flex align-items-center gap-2 px-2 py-3 menu" >
							 <i class="fa-solid fa-palette "></i>
							 <span class="px-1"> Create template</span>
						</li>
					  </a>

					   <a href="#event.buildLink('user/templateList/index')#">
						   <li class="text-light d-flex align-items-center gap-2 px-2 py-3 menu" >
							 <i class="fa-solid fa-list "></i>
							 <span class="px-1"> List templates</span>
						   </li>
					   </a>

					   <a href="#event.buildLink('user/rejectedTemplates/index')#">
						   <li class="text-light d-flex align-items-center gap-2 px-2 py-3 menu" >
							 <i class="fa-solid fa-ban "></i>
							 <span class="px-1"> Rejected </span>
						   </li>
					   </a>

					  <cfif !isNull(user)>
				         <a href="#event.buildLink('logout.index')#">
						  <li class="text-light d-flex align-items-center gap-2 px-2 py-3 menu" >
							 <i class="fa-solid fa-right-from-bracket "></i>
							 <span class="px-1">Logout</span>
						  </li>
					    </a>
                      </cfif>
				
				   </ul>
				</div>
			</nav>

			<!---Top bar--->
			<div class="col-lg-10" style="padding-left: 0px; padding-right: 0px;">
			   <header class="d-flex align-items-center justify-content-end gap-2 p-3 topBar">
				  
                  <!---Notification bell--->
				  <div class="position-relative d-inline-block" data-bs-toggle="modal" data-bs-target="##notificationModal">
                     <i class="fa-solid fa-bell fs-3" id="notificationBell" <cfif !isNull(user)> data-id="#user.USERID#"</cfif>></i>
                     <span class="notifCount">
                         <cfif StructKeyExists(prc, "viewNotifications")>
                             <cfif prc.viewNotifications.recordCount EQ 0>
                                 0
                             <cfelse>
                                 #prc.viewNotifications.recordCount#
                             </cfif>
                         </cfif>
                     </span>
                  </div>

				 <div class="d-flex align-items-center justify-content-end gap-3 px-2 ">
				      <i class="fa-solid fa-circle-user bg-light rounded-circle p-1 fs-2" data-bs-toggle="modal" 
					  data-bs-target="##sessionModal"></i>
				  </div>

			   </header>  
        
			   <cfif StructKeyExists(prc, "viewNotifications")>
			       <!--- Notification modal --->
                   <div class="modal fade" id="notificationModal" tabindex="-1" aria-labelledby="notificationModal" aria-hidden="true">
                      <div class="modal-dialog" <cfif !isNull(user)> data-id="#user.USERID#"</cfif>>
                        <div class="modal-content">
                          <div class="modal-header">
                              <h1 class="modal-title fs-5" id="notificationModal">Notifications</h1>
                              <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                          </div>
                          <div class="modal-body">
						    <cfif prc.viewNotifications.recordCount GT 0 >
                              <ul>
								  <!--- If notifications present then show --->
							      <cfloop query="#prc.viewNotifications#">
						            <li class="notifBg my-3 p-3 rounded-2 align-items-center">
							          <p><strong>#themeName# :- </strong>#notification#</p>
								      <button class="btn btn-success my-1 markAsReadBtn" style="font-size:14px"  data-id="#PkNotif_Id#">
									     Mark as Read
								      </button>
							        </li>
								  </cfloop>
						      </ul>
							  <!--- No unread left --->
							  <cfelse>
						        No unread notification .
							</cfif>
                          </div>
                          <div class="modal-footer">
                            <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Close</button>
							<button type="button" id="allRead" class="btn text-light" style="background-color:##4B3FA0" 
						       <cfif !isNull(user)> data-id="#user.USERID#"</cfif>
							   <cfif prc.viewNotifications.recordCount EQ 0> disabled </cfif>>
								     <cfif prc.viewNotifications.recordCount GT 0> 
									     <a href="#event.buildLink('user:userMain.readAll')#" class="text-light"> 
										   Mark all as read 
										 </a>
										<cfelse>
								          No new notification to show
									 </cfif>  
						    </button>
                          </div>
                        </div>
                      </div>
                    </div>
			   </cfif>  
			   
			   <!--- Session data model --->
                <div class="modal fade" id="sessionModal" data-bs-backdrop="static" data-bs-keyboard="false" tabindex="-1" aria-labelledby="sessionModalLabel" aria-hidden="true">
                  <div class="modal-dialog">
                    <div class="modal-content" style="background-color:##4B3FA0">
                      <div class="modal-header p-3">
                        <h1 class="modal-title fs-5 fw-semibold text-light" id="sessionModalLabel">
						   <i class="fa-solid fa-user"></i>
						   <span class="px-2">User Details</span>
						</h1>
                      </div>
                      <div class="modal-body  px-3 text-light">
						  <cfif !isNull(user)>
					        <p> User Id :-  #user.USERID#</p>
						    <p> User Name :- #user.USERNAME#</p>
						    <p> Email :- #user.EMAIL#</p>
						  </cfif> 
                      </div>
                      <div class="modal-footer">
                        <button type="button" class="btn btn-light text-dark fw-semibold mx-2 px-2" data-bs-dismiss="modal">Close</button>
						<!--- Logout button --->
                        <a href="#event.buildLink('logout.index')#">
						  <button type="button" class="btn btn-light text-dark fw-semibold mx-2 px-2 " data-bs-dismiss="modal"> <i class="fa-solid fa-right-from-bracket "></i> Logout</button>
						</a>
                      </div>
                    </div>
                  </div>
                </div>

			   <!---Model Pages--->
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

	setInterval(function(){
	   const fetchNotificationUrl = "#event.buildLink('user:userMain.index')#";
	   window.location.href = fetchNotificationUrl;
    },900000); //15 min -- notif refresh

   $(".markAsReadBtn").click(function(){
	  let notifId = parseInt($(this).data("id"));
	  const markAsReadUrl = "#event.buildLink('user:userMain.readNotifications')#";
	  window.location.href = markAsReadUrl + "?notifId=" + notifId;
   });
   
});
</script>

</cfoutput>




