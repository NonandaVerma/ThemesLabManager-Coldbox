component extends="coldbox.system.EventHandler"{
	property name="BaseService" inject="BaseService@admin" ;
	property name="SessionStorage" inject="SessionStorage@cbStorages";

	function index( event, rc, prc ){
		prc.Admin = SessionStorage.get("Admin");
		prc.unAssignedNotification = BaseService.showUnassignedTemplates();
		prc.activeUsersList =  BaseService.showActiveUsers();
		event.setView(view="activeUsers/index", layout="adminMain", module="admin");
	}
}
