component extends="coldbox.system.EventHandler"{
	property name="DashboardService" inject="DashboardService@admin" ;
	property name="SessionStorage" inject="SessionStorage@cbStorages";

	function index( event, rc, prc ){
		prc.Admin = SessionStorage.get("Admin");
		prc.qryDashBoardData = DashboardService.dashboardStats();
		prc.unAssignedNotification = DashboardService.showUnassignedTemplates();
		event.setView(view="adminMain/index", layout="adminMain", module="admin");
	}
}
