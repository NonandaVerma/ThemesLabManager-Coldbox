component output="true" extends="coldbox.system.EventHandler"{

    property name="BaseService" inject="BaseService@admin";
    property name="SessionStorage" inject="SessionStorage@cbStorages";

    function index(event, rc, prc){
      prc.Admin = SessionStorage.get("Admin");
      prc.unAssignedNotification = BaseService.showUnassignedTemplates();
      try{
          var RejectedTemplatesList = BaseService.showRejectedTemplates();
          prc.RejectedTemplatesList = RejectedTemplatesList ;
      
          if(!isQuery(prc.RejectedTemplatesList)) {
            cbMessageBox().error("Failed to retrieve rejected templates ");
          }
          event.setView(view="rejectedTemplates/index", layout=" adminMain", module="admin");

      }
      catch(Any e){
        cbMessageBox().error("Failed to retrieve rejected templates ");
      }
    }

}