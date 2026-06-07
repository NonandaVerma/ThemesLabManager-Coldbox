component extends="coldbox.system.EventHandler"{

	property name="CategoriesService" inject="CategoriesService@admin" ;
    property name="validator" inject="ValidationManager@cbvalidation";
	property name="SessionStorage" inject="SessionStorage@cbStorages";

	function index( event, rc, prc ){
		prc.Admin = SessionStorage.get("Admin");
		prc.unAssignedNotification = CategoriesService.showUnassignedTemplates();
		event.setView(view="createCategories/index", layout="adminMain", module="admin");
	}

    // Create or add category
    function addCategory(event, rc, prc){
        var validatedCategory = validator.validate(
			target = rc,
			constraints = "createCategoryValidation"
		);
		if(validatedCategory.hasErrors()){   
            cbMessageBox().error(validatedCategory.getAllErrors().toList("<br>"));
		    relocate('admin:createCategories.index'); 
			return ;
		}

        if(structKeyExists(rc, "id") && rc.id != -1){
            cbMessageBox().error("Invalid request. You are not allowed to create categories with a predefined ID.");
            relocate('admin:createCategories.index'); 
        }

        try{
            // Check if category already exists -- 
			if(CategoriesService.checkCategory(rc.categoryName)){
				cbMessageBox().error("The category already exists !!");
				relocate('admin:createCategories.index');
			}
			else{
				prc.CategoryMessage = CategoriesService.insertCategory(rc);
				cbMessageBox().info("#prc.CategoryMessage#");
                relocate('admin:createCategories.index');
			}
        }
        catch(any e){
           cbMessageBox().error("#e.message#");
		   relocate('admin:createCategories.index'); 
        }
    }

}


