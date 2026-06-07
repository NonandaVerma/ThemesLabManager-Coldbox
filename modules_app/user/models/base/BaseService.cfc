component accessors="true" output="true"{
    
    function init() {
        return this;
    }

    // Show categories 
    function showCategories() output="true" returnType="any"{
        showCategoriesQuery = queryExecute("SELECT * from category WHERE status = 1 AND featured = 1 ORDER BY id", []);
        if(showCategoriesQuery.recordCount > 0){
            return showCategoriesQuery ;
        }
        else{
            return "Failed to load Categories" ;
        }
    }

    // Create template and clone template 
    function InsertTemplate( 
        required numeric id , required string themeName , required string description,  required numeric category_id, required string slug,  required string tags, required numeric status, required string folderPath, required string thumbnail, required any userId) 
    { 
         try{
            if(arguments.id == -1){
                insertQuery = queryExecute("INSERT into themes(themeName, description, category_id, slug, tags, status, folderPath, thumbnail, userId) VALUES (:themeName, :description, :category_id, :slug, :tags, :status, :folderPath, :thumbnail, :userId)",
                {
                    themeName: { value=arguments.themeName, cfsqltype="cf_sql_varchar" },
                    description: { value=arguments.description, cfsqltype="cf_sql_longvarchar" },
                    category_id: { value=arguments.category_id, cfsqltype="cf_sql_integer" },
                    slug : { value=arguments.slug, cfsqltype="cf_sql_varchar" },
                    tags :  { value=arguments.tags, cfsqltype="cf_sql_varchar" },
                    status: { value=arguments.status, cfsqltype="cf_sql_integer" },
                    folderPath: { value=arguments.folderPath, cfsqltype="cf_sql_varchar" },
                    thumbnail: { value=arguments.thumbnail, cfsqltype="cf_sql_varchar" },
                    userId: { value=arguments.userId, cfsqltype="cf_sql_integer" }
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

    // Fetch all notifications for the current user
	function fetchNotification(required any userId){
	  allNotificationsQuery = queryExecute("SELECT n.*, t.themeName
         FROM notification n
         LEFT JOIN themes t
         ON n.templateId = t.id
         WHERE n.userId = :userId
         AND n.is_read = 0",
	  {  userId: { value = arguments.userId, cfsqltype = "cf_sql_integer"}});

	  return allNotificationsQuery ;
	}

	// Mark notification as read 
	function mark_As_read(required any notifId){
		queryExecute("UPDATE notification SET is_read = 1 WHERE PkNotif_Id = :notifId",
		{ notifId : { value = arguments.notifId, cfsqltype = 'cf_sql_integer' }});

		return "success" ;
	}

	function mark_All_As_read(){
		queryExecute("UPDATE notification SET is_read = 1");
		return "success" ;
	}

    // View Theme list 
    // function showThemes() output="true" returnType="any"{
    //  try
    //  {
    //     var showThemesQuery = queryExecute("SELECT t.id,
    //     t.themeName, t.slug, t.tags, t.description, t.folderPath, t.thumbnail, t.status, t.category_id, t.version, t.labStatus, c.categoryName FROM themes t
    //      LEFT JOIN category c ON t.category_id = c.id
    //      ORDER BY t.id",[],
    //     { datasource = "themeslabmanager"});
        
    //     return showThemesQuery;
    //   }
    //  catch(any e) 
    //  { 
    //     throw(message =e.message, detail =e.detail, type ="DB.TemplateListQueryError");
    //  }
    // }
}