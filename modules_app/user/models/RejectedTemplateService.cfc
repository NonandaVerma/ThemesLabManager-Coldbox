component singleton extends="user.models.base.BaseService" output="true" {

	RejectedTemplateService function init(){
    super.init();
		return this;
	}

   // Show rejected themes list of user
    function showRejectedThemes(required any userId) output="true" returnType="any"{
        rejectedThemesQuery = queryExecute("SELECT t.id, t.themeName, t.slug, t.tags, t.description, t.folderPath,
        t.thumbnail, t.status, t.category_id, t.version, t.labStatus, c.categoryName
        FROM themes t
        LEFT JOIN category c 
        ON t.category_id = c.id
        WHERE t.userId = :userId
        AND t.labStatus = 2
        ORDER BY t.id",
        { userId = { value = arguments.userId, cfsqltype = "cf_sql_integer" }});

        return rejectedThemesQuery ;
    }

    // Show version and Name of rejected template to create its new version
    function toCreateNewVersion(id){
      if(!structKeyExists(arguments, "id")) 
      {
        throw(message="Id is required");
        return ;
      }
      else
      {
        try{
           var showEditQuery =  queryExecute("SELECT * FROM themes WHERE id = :id",{id ={value = id, cfsqltype = "cf_sql_integer" }},
           { datasource = "themeslabmanager"});
          
           return showEditQuery ;
        }
        catch(any e){
           throw(message=e.message, detail=e.detail);
        }
      }

    }

    // Create new version of same template
    function insertNewVersion( required numeric id , required string themeName , required string description,  required numeric category_id, required string slug,  required string tags, required numeric status, required string folderPath, required string thumbnail, required any userId, required any version){ 
    try{
            if(arguments.id == -1){
                insertQuery = queryExecute("INSERT into themes(themeName, description, category_id, slug, tags, status, folderPath, thumbnail, userId, version) VALUES (:themeName, :description, :category_id, :slug, :tags, :status, :folderPath, :thumbnail, :userId, :version)",
                {
                    themeName: { value=arguments.themeName, cfsqltype="cf_sql_varchar" },
                    description: { value=arguments.description, cfsqltype="cf_sql_longvarchar" },
                    category_id: { value=arguments.category_id, cfsqltype="cf_sql_integer" },
                    slug : { value=arguments.slug, cfsqltype="cf_sql_varchar" },
                    tags :  { value=arguments.tags, cfsqltype="cf_sql_varchar" },
                    status: { value=arguments.status, cfsqltype="cf_sql_integer" },
                    folderPath: { value=arguments.folderPath, cfsqltype="cf_sql_varchar" },
                    thumbnail: { value=arguments.thumbnail, cfsqltype="cf_sql_varchar" },
                    userId: { value=arguments.userId, cfsqltype="cf_sql_integer" },
                    version: { value=arguments.version, cfsqltype="cf_sql_integer" }
                });

                return "success";
            }
            else{
                return "Invalid Id"; 
            }
        }
        catch(any e){
            writeDump(e)  ; abort ;
        }
    }
  
}




