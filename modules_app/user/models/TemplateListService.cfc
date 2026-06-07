component singleton extends="user.models.base.BaseService" output="true" {

	TemplateListService function init(){
    super.init();
		return this;
	}

  // View Theme list 
  function showThemes(required any userId) output="true" returnType="any"{
     try
     { 
        var showThemesQuery = queryExecute("SELECT t.id,
        t.themeName, t.slug, t.tags, t.description, t.folderPath, t.thumbnail, t.status, t.category_id, t.version, t.labStatus, c.categoryName FROM themes t
        LEFT JOIN category c ON t.category_id = c.id WHERE t.userId = :userId
        ORDER BY t.id",{ userId = { value = arguments.userId, cfsqltype = "cf_sql_integer" }},
        { datasource = "themeslabmanager"});

        return showThemesQuery;
      }
     catch(any e) 
     { 
        throw(message =e.message, detail =e.detail, type ="DB.TemplateListQueryError");
     }
  }

  // Delete Theme/template 
  function deletingTheme(id){
    if(!structKeyExists(arguments, "id")) 
    {
      throw(message="Id is required");
      return ;
    }
    else{
       try
       {
         queryExecute("DELETE FROM themes WHERE id = :id",{id ={value = id, cfsqltype = "cf_sql_integer" }},
          { datasource = "themeslabmanager"});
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
         var showEditQuery =  queryExecute("SELECT * FROM themes WHERE id = :id",{id ={value = id, cfsqltype = "cf_sql_integer" }},
          { datasource = "themeslabmanager"});
          
          return showEditQuery ;
       }
       catch(any e) {
         throw(message=e.message, detail=e.detail);
        }
    }

  }

  // editing template details
  function editTemplate(required any id , required string themeName , required string description,  required numeric category_id, required string slug,  required string tags, required numeric status, required string thumbnail){
    try{
      // writeDump(arguments); abort ;
         updateQuery = queryExecute("UPDATE themes SET themeName = :themeName, description = :description, category_id = :category_id, slug = :slug, tags = :tags, status = :status,  thumbnail = :thumbnail WHERE id = :id",
          {   id: { value = arguments.id, cfsqltype = "cf_sql_integer"},
              themeName: { value=arguments.themeName,   cfsqltype="cf_sql_varchar" },
              description: { value=arguments.description, cfsqltype="cf_sql_longvarchar" },
              category_id: { value=arguments.category_id, cfsqltype="cf_sql_integer" },
              slug : { value=arguments.slug, cfsqltype="cf_sql_varchar" },
              tags :  { value=arguments.tags, cfsqltype="cf_sql_varchar" },
              status: { value=arguments.status, cfsqltype="cf_sql_integer" },
              thumbnail: { value=arguments.thumbnail, cfsqltype="cf_sql_varchar"}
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




