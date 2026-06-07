component singleton extends="admin.models.base.BaseService" output="true" hint="Handles dashboard statistics" {

	DashboardService function init(){
    super.init();
		return this;
	}
    
	// Calculate the dashboard stats - graphs and charts
	remote struct function dashboardStats() returnFormat="any" output="false" {
		
		totalTemplates = queryExecute("SELECT * from themes",[]);

		activeTemplates = queryExecute("SELECT * from themes WHERE status = 1 AND labStatus = 1",[]);  

        inActiveTemplates = queryExecute("SELECT * from themes WHERE status = 0 AND labStatus = 2 ",[]);

        unAssignedtemplates = queryExecute("SELECT * from themes WHERE labStatus = 0",[]);

        totalCategories = queryExecute("SELECT * from category",[]);

        activeCategories = queryExecute("SELECT * from category WHERE status = 1 AND featured = 1",[]);

        totalUsers = queryExecute("SELECT * from register",[]);

        activeUsers = queryExecute("SELECT DISTINCT userId AS activeUsers FROM themes",[]);

		// Template categories and total templates under each category 
		templateCategory  = queryExecute("SELECT c.categoryName AS category, COUNT(t.id) AS totalTemplates FROM category c 
		LEFT JOIN themes t ON c.id = t.category_id
		GROUP BY c.categoryName
		ORDER BY totalTemplates DESC",[]);

		return {
			totalTemplates = isQuery(totalTemplates) ? totalTemplates.recordCount : 0, 
			activeTemplates = isQuery(activeTemplates) ? activeTemplates.recordCount : 0,
            inActiveTemplates = isQuery(inActiveTemplates) ? inActiveTemplates.recordCount : 0,
            unAssignedtemplates = isQuery(unAssignedtemplates) ? unAssignedtemplates.recordCount : 0,
            totalCategories = isQuery(totalCategories) ? totalCategories.recordCount : 0,
            activeCategories = isQuery(activeCategories) ? activeCategories.recordCount : 0,
            totalUsers = isQuery(totalUsers) ? totalUsers.recordCount : 0,
            activeUsers = isQuery(activeUsers) ? activeUsers.recordCount : 0,
			templateCategory = templateCategory 
		};
    }

	// Un-assigned template notification query - in Base service 

	
}