component output="true" extends="coldbox.system.EventHandler"{

    property name="BaseService" inject="BaseService@admin";
    property name="SessionStorage" inject="SessionStorage@cbStorages";

    function index(event, rc, prc){
      prc.Admin = SessionStorage.get("Admin");
      prc.unAssignedNotification = BaseService.showUnassignedTemplates();
      try{
          var UnassignedTemplates = BaseService.showUnassignedTemplates();
          prc.UnassignedTemplates = UnassignedTemplates ;
      
          if(!isQuery(prc.UnassignedTemplates)) {
            cbMessageBox().error("Failed to retrieve un-assigned templates ");
          }
          event.setView(view="unAssignTemplate/index", layout=" adminMain", module="admin");
      }
      catch(Any e){
        cbMessageBox().error("Failed to retrieve un-assigned templates ");
      }
    }

}
