component extends="coldbox.system.EventHandler"{

	property name="DashboardService" inject="DashboardService@user" ;
	property name="SessionStorage" inject="sessionStorage@cbStorages";

	function index( event, rc, prc ){
		var user = SessionStorage.get("user");
		var userId = ( structKeyExists(user, "UserId") ? user.UserId : "" );

		prc.qryDashBoardData = DashboardService.dashboardStats(userId);
		prc.viewNotifications = DashboardService.fetchNotification(userId);

		// Check if flash data exists and set it in PRC
        if(flash.exists("allNotifications")) {
           prc.viewNotifications = flash.get("allNotifications");
        }
		event.setView(view="userMain/index", layout="userMain", module="user");
	}
  
    // Read a single notification
	function readNotifications(event, rc, prc){
		if(!structKeyExists(rc, "notifId")){
		   cbMessageBox().error("Error fetching notifications !");
		   relocate("user:userMain.index");
	    }
	   else{
		  try{
			   var isReadStatus = DashboardService.mark_As_read(rc.notifId);
			   if(isReadStatus == "success"){
				  cbMessageBox().success("Notification read successfully !");
				  relocate("user:userMain.index");
			   }
			   else{
				  cbMessageBox().error("Error reading notification !");
				  relocate("user:userMain.index");
			   }
		   }
		  catch(any e){
			  cbMessageBox().error("Error reading notification !");
			  relocate("user:userMain.index");
		  }
	   }

	}

    // Read all notifications
	function readAll(event, rc, prc){
		try{
			   var allReadStatus = DashboardService.mark_All_As_read();
			   if(allReadStatus == "success"){
				  cbMessageBox().info("No unread notification !");
				  relocate("user:userMain.index");
			   }
			   else{
				  cbMessageBox().error("Error reading all notifications !");
				  relocate("user:userMain.index");
			   }
		   }
		catch(any e){
			cbMessageBox().error("Error reading all notifications !");
			relocate("user:userMain.index");
		}
	}
}
