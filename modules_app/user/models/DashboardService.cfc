component singleton extends="user.models.base.BaseService" output="true" hint="Handles dashboard statistics" {

	DashboardService function init(){
    super.init();
		return this;
	}
    
	// Calculate the dashboard stats - graphs and charts
	remote struct function dashboardStats(required any userId) returnFormat="any" output="false" {
		
		totalTemplates = queryExecute("SELECT * from themes WHERE userId = :userId",
		{ userId = { value = arguments.userId, cfsqltype = "cf_sql_integer" }});

		activeTemplates = queryExecute("SELECT * from themes WHERE userId = :userId AND status = 1 AND labStatus = 1",
		{ userId = { value = arguments.userId, cfsqltype = "cf_sql_integer" }});
		
		// Template categories and total templates under each category made by user
	    templateCategory = queryExecute("SELECT c.categoryName AS category, COUNT(t.id) AS totalTemplates FROM category c
        LEFT JOIN themes t 
        ON c.id = t.category_id
        AND t.userId = :userId   
        GROUP BY c.categoryName
        ORDER BY totalTemplates DESC",
		{userId = { value = arguments.userId, cfsqltype = "cf_sql_integer" }});

		return {
			totalTemplates = totalTemplates.recordCount, 
			activeTemplates = activeTemplates.recordCount,
			templateCategory = templateCategory 
		};
    }
}