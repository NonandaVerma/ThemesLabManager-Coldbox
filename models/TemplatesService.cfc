component singleton accessors="true"{

	TemplatesService function init(){
		return this;
	}
    function featuredTemplates(){
        templatesQry = queryExecute("SELECT * from themes where labStatus = 1",[]);
        return templatesQry ;
    }


}