component output="true" extends="handlers.BaseHandler"{

  property name="validator" inject="ValidationManager@cbvalidation";
  property name="ReviewTemplateDetailsService" inject="ReviewTemplateDetailsService@admin";

   // Read template details
  function index(event, rc, prc){
     prc.unAssignedNotification = ReviewTemplateDetailsService.showUnassignedTemplates();
    try{
       
        if(!structKeyExists(rc, "templateId") || !len(trim(rc.templateId)) ) {
           cbMessageBox().error("Template Id doesnt exists");
        }
         
        prc.templateData = ReviewTemplateDetailsService.showTemplateData(rc.templateId);
        if(!isQuery(prc.templateData)) {
            cbMessageBox().error("Failed to retrieve template data");
        }
        event.setView(view="reviewTemplate/index", layout="adminMain", module="admin");
    } 
    catch(any e){
        writedump(e); abort;
    }  
  }

   // Check Status
   function assignStatus(event,rc,prc){
      var templateId = rc.templateId;

      var validatedNotification = validator.validate(
		   target = rc,
		   constraints = "notificationValidate"
	   );
			
	  if(validatedNotification.hasErrors()){
		 cbMessageBox().error(validatedNotification.getAllErrors().toList("<br>"));

       relocate(
            event    = "admin.reviewTemplate.index?templateId=#templateId#",
            persist  =  cbMessageBox().getFlashKey(),
            urlParams = { templateId = rc.templateId }
        );
	  }
     else{
        try{
            var PkNotif_Id = rc.PkNotif_Id;
            var notification = rc.notification;
            var labStatus = val(rc.labStatus);
            var templateId = val(rc.templateId);
            var userId = val(rc.userId) ;
            var status = "";

            if(structKeyExists(rc, "PkNotif_Id") && rc.PkNotif_Id != -1)
		      {
              cbMessageBox().error("Invalid request. Can't Assign Status");
              relocate(
                 event    = "admin.reviewTemplate.index?templateId=#templateId#",
                 persist  =  cbMessageBox().getFlashKey(),
                 urlParams = { templateId = rc.templateId }
               );
            }

           // Assign status- active , inactive as per lab Status   
            if(labStatus == 1){
               status = 1 ;
            }
            else if( labStatus == 2){
               status = 0 ;
            }

			  var notificationStatus = ReviewTemplateDetailsService.insertNotif( PkNotif_Id, notification, labStatus, templateId, userId , status );

           
           cbMessageBox().info("#notificationStatus#");
            // event.setView(view="templateList/index", layout="adminMain", module="admin");
           relocate("admin:templateList.index");

		  }
		  catch(any e){
			 cbMessageBox().error("#e.message#");
		    relocate(
            event    = "admin.reviewTemplate.index?templateId=#templateId#",
            persist  =  cbMessageBox().getFlashKey(),
            urlParams = { templateId = rc.templateId }
          );
		  }

     }
   }

  // Preview template -- from root base-handler   

}