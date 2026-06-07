component output="true" extends="coldbox.system.EventHandler"{

    property name="BaseService" inject="BaseService@admin";
    property name="SessionStorage" inject="SessionStorage@cbStorages";

    function index(event, rc, prc){
      prc.Admin = SessionStorage.get("Admin");
      prc.unAssignedNotification = BaseService.showUnassignedTemplates();
     
      try{
          var ApprovedTemplates = BaseService.showApprovedTemplates();
          prc.ApprovedTemplates =  ApprovedTemplates ;
      
          if(!isQuery(prc.ApprovedTemplates)) {
            cbMessageBox().error("Failed to retrieve approved templates ");
          }
          event.setView(view="approvedTemplates/index", layout=" adminMain", module="admin");
      }
      catch(Any e){
        cbMessageBox().error("Failed to retrieve approved templates ");
      }
    }

}
