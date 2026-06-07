component extends="coldbox.system.EventHandler"{
	property name="BaseService" inject="BaseService@admin" ;
	property name="SessionStorage" inject="SessionStorage@cbStorages";

	function index( event, rc, prc ){
		prc.Admin = SessionStorage.get("Admin");
		prc.unAssignedNotification = BaseService.showUnassignedTemplates();
		prc.totalUsersList = BaseService.showAllUsers();
		event.setView(view="totalUsers/index", layout="adminMain", module="admin");
	}
}
