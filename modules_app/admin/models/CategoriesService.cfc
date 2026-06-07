component singleton extends="admin.models.base.BaseService" output="true" hint="Handles Category CRUD" {

	CategoriesService function init(){
    super.init();
		return this;
	}

    // Checking if category already exists before inserting
	function checkCategory(required string categoryName){
		checkCategoryQuery = queryExecute("SELECT id FROM category WHERE categoryName = :categoryName",
            { categoryName : { value = categoryName, cfsqltype="cf_sql_varchar" } }
        );
		return checkCategoryQuery.recordCount > 0 ;
	}

  // Insert category
  function insertCategory(required struct rc){
        insertCategoryQuery = queryExecute("INSERT into category( categoryName, featured, status) VALUES ( :categoryName, :featured, :status)",
        { categoryName : rc.categoryName,
			    featured : rc.featured,
			    status : rc.status},{ result = "insertResult" });

        if(insertResult.RECORDCOUNT > 0)
        {  
			     return "Category inserted successfully" ;
		    }
		    else{ 
			     return "Error inserting category";
		    }
  }

  // Read categories
  function readCategories(){
        showCategoryList = queryExecute("SELECT * from category",[]);
        return showCategoryList ;
  }

  // delete category
  function deletingCategory(id){
      if(!structKeyExists(arguments, "id")) 
      {
        throw(message="Id is required");
        return ;
      }
      else{
         try
         {
            queryExecute("DELETE FROM category WHERE id = :id",{id ={value = id, cfsqltype = "cf_sql_integer" }},
            { datasource = "themeslabmanager"});

            return "Category deleted successfully" ;
         }
         catch(any e) {
           throw(message=e.message, detail=e.detail);
          }
      }
  }

  // Show data to update 
  function showDataToUpdate(id){
       if(!structKeyExists(arguments, "id")) 
       {
         throw(message="Id is required");
         return ;
       }
       else{
          try
          {
            var showEditQuery =  queryExecute("SELECT * FROM category WHERE id = :id",{id ={value = id, cfsqltype = "cf_sql_integer" }},
             { datasource = "themeslabmanager"});
          
             return showEditQuery ;
          }
         catch(any e) {
            throw(message=e.message, detail=e.detail);
         }
       }
  }

  // Edit category 
  function editCategory(required any id , required string categoryName , required numeric status, required numeric featured ){
    try{
      // writeDump(arguments); abort ;
         updateQuery = queryExecute("UPDATE category SET categoryName = :categoryName, status = :status,  featured = :featured WHERE id = :id",
          {   id: { value = arguments.id, cfsqltype = "cf_sql_integer"},
              categoryName: { value=arguments.categoryName,   cfsqltype="cf_sql_varchar" },
              status: { value=arguments.status, cfsqltype="cf_sql_integer" },
              featured: { value=arguments.featured, cfsqltype="cf_sql_integer" },
          },
          { datasource = "themeslabmanager" });

          return "success";
          // writeDump(arguments); abort ;
    }
    catch(any e){
      writeDump(e) ; abort ;
    }

  }
	
}