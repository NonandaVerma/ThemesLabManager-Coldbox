component extends="coldbox.system.EventHandler"{
	property name="CategoriesService" inject="CategoriesService@admin" ;
	property name="validator" inject="ValidationManager@cbvalidation";
  property name="SessionStorage" inject="SessionStorage@cbStorages";

	function index( event, rc, prc ){
    prc.Admin = SessionStorage.get("Admin");
		prc.unAssignedNotification = CategoriesService.showUnassignedTemplates();
	  try{
         prc.showCategories = CategoriesService.readCategories();
         if(!isQuery(prc.showCategories)) {
            cbMessageBox().error("Failed to retrieve categories");
         }
         // Specific for Edit modal to already set data in prc
         if(flash.exists("dataToUpdate"))
         {
           prc.showEditData = flash.get("dataToUpdate");
         }

        event.setView(view="templateCategories/index", layout="adminMain", module="admin");
      }
      catch(Any e){
        cbMessageBox().error("Failed to retrieve categories");
      }
	}

	function deleteCategory(event, rc, prc){
	  try{
        if(!structKeyExists(rc, "delId")) {
           cbMessageBox().error("#e.message#");
        }

        prc.deletedCategory = CategoriesService.deletingCategory(rc.delId);
        cbMessageBox().info("#prc.deletedCategory#");
        relocate("admin:templateCategories.index");
      } 
      catch(any e){
        cbMessageBox().error("Error deleting category: #e.message#");
        relocate("admin:templateCategories.index");
      }
	}

    // Show data to update in edit modal
	function toUpdateCategory(event, rc, prc){
	  try{
        if(!structKeyExists(rc, "editId")) {
             cbMessageBox().error("#e.message#");
           }
         
           var dataToUpdate = CategoriesService.showDataToUpdate(rc.editId);
           // Sending in flash so that it persits and then later assigning to prc to extract on index
           flash.put("dataToUpdate", dataToUpdate);
           relocate("admin:templateCategories.index");
       } 
       catch(any e){
          cbMessageBox().error("Error editing category: #e.message#");
          relocate("admin:templateCategories.index");
       }
	}

    // Update category
	function updateCategory(event, rc, prc){
		try{
          var validatedCategory=validator.validate(
				  target = rc,
				  constraints = "EditCategoryValidation"
			    );

        if(validatedCategory.hasErrors()){
				  cbMessageBox().error(validatedCategory.getAllErrors().toList("<br>"));
		      relocate("admin:templateCategories.index"); 
			    return ;
			  }

            var id = rc.id ;
            var categoryName = rc.categoryName ;
            var status = val(rc.status);
			      var featured = val(rc.featured);

            // send to db
            prc.CategoryEdited = CategoriesService.editCategory(
                id          = id,
                categoryName   = categoryName,
                status      = status,
                featured   = featured
            );

           if(prc.CategoryEdited EQ "success" ){
              cbMessageBox().info("Category updated successfully!");
              relocate("admin:templateCategories.index"); 
            } 
           else {
              cbMessageBox().error("Error updating Category");
              relocate("admin:templateCategories.index"); 
            }
      }
      catch(any e){
         writeDump(e) ; abort ;
      }
	}
}
