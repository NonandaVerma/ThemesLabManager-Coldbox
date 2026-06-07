component {

    property name="TemplatesService" inject="TemplatesService";

	function index( event, rc, prc ){
      try{
            prc.templatesList = TemplatesService.featuredTemplates();
            if(!isQuery(prc.templatesList)) {
              cbMessageBox().error("Failed to retrieve themes");
            }
		        event.setView("templates/index");
        }
        catch(any e){
            writeDump(e) ; abort ;
        }
	}
}

