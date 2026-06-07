component output="true" extends="coldbox.system.EventHandler"{

    property name="TemplateListService" inject="TemplateListService@admin";
    property name="SessionStorage" inject="SessionStorage@cbStorages";
//    property name="validator" inject="ValidationManager@cbvalidation";
 
   // Index function (Read theme list)---
   function index(event, rc, prc){
      prc.Admin = SessionStorage.get("Admin");
      prc.unAssignedNotification = TemplateListService.showUnassignedTemplates();
      try{
          var qrythemesData = TemplateListService.showThemes();
          prc.qrythemesData=qrythemesData

          if(!isQuery(prc.qrythemesData)) {
            cbMessageBox().error("Failed to retrieve themes data");
          }
          event.setView(view="templateList/index", layout=" adminMain", module="admin");
      }
      catch(Any e){
        cbMessageBox().error("Failed to retrieve themes data");
      }
   }
}
