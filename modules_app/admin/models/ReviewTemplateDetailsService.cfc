component singleton extends="admin.models.base.BaseService" accessors="true" hint="Handles Template Details" {

	ReviewTemplateDetailsService function init(){
        super.init();
		return this;
	}

    // Show data to update 
    function showTemplateData(id){
        
       if(!structKeyExists(arguments, "id")) 
       {
         throw(message="Id is required");
         return ;
       }
       else{
           try
           {
               var templateData = queryExecute("SELECT t.*, c.categoryName, r.name AS userName, r.email as userEmail FROM themes t
                    LEFT JOIN category c ON t.category_id = c.id
                    LEFT JOIN register r ON t.userId = r.id
                    WHERE t.id = :id",
                    { id = { value = id, cfsqltype = "cf_sql_integer"}},
                    { datasource = "themeslabmanager"}
                );
               return templateData ;
           }
           catch(any e) {
               throw(message=e.message, detail=e.detail);
           }
        }
    }

    function insertNotif( required any PkNotif_Id, required any notification, required number labStatus, required number templateId, required number userId, required any status ){

        // writedump(arguments); abort;

        queryExecute("INSERT into notification( notification, templateId, userId ) VALUES ( :notification, :templateId, :userId)",
		{   notification : arguments.notification,
			templateId : arguments.templateId,
            userId : arguments.userId
		});

        updateQuery = queryExecute("UPDATE themes SET labStatus = :labStatus, status = :status WHERE id = :templateId",
        {   
            templateId : { value = arguments.templateId, cfsqltype = "cf_sql_integer" },
            labStatus  : { value = arguments.labStatus,  cfsqltype = "cf_sql_integer" },
            status : { value = arguments.status,  cfsqltype = "cf_sql_integer" }
        });
        
        return "Notification sent successfully and lab status updated!" ;
       
    }

 
}