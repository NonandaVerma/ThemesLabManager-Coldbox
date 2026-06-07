component {

	property name="SessionStorage" inject="SessionStorage@cbStorages";

	function index( event, rc, prc ){  
		SessionStorage.delete("user");
		cbMessageBox().success("User logged out successfully !");
		relocate('main/index');
	}



}