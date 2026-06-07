component singleton extends="admin.models.base.BaseService" accessors="true" hint="Handles template list" {

	TemplateListService function init(){
      super.init();
		return this;
	}

	function showThemes() returnType="any"{
     try
     {
        var showThemesQuery = queryExecute("SELECT t.id,
        t.themeName, t.slug, t.tags, t.description, t.folderPath, t.thumbnail, t.status, t.version, t.labStatus, t.created_at, t.category_id, c.categoryName, t.userId, r.name AS userName FROM themes t
        LEFT JOIN category c ON t.category_id = c.id
        LEFT JOIN register r ON t.userId = r.id
        ORDER BY t.id");
        // writeDump(showThemesQuery);abort;
        return showThemesQuery;
      }
     catch(any e) 
     { 
        throw(message =e.message, detail = e.detail, type ="DB.TemplateListQueryError");
     }
  }

}