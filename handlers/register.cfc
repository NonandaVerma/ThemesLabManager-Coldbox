component {

	property name="validator" inject="ValidationManager@cbvalidation";
	property name="RegisterService" inject="RegisterService";

	function index( event, rc, prc ){
		event.setView("register/index");
	}

	function registerUser(event, rc ,prc){
	    var validatedUser = validator.validate(
			target = rc,
			constraints = "userRegisteration"
		);
		if(validatedUser.hasErrors()){
			cbMessageBox().warn(validatedUser.getAllErrors().toList("<br>"));
		    relocate('register/index'); 
		}
		if(structKeyExists(rc, "id") && rc.id != -1)
		{
          cbMessageBox().error("Invalid request. You are not allowed to register with a predefined ID.");
          relocate('register/index');
        }

		try
		{
			// Check if email already exists -- from register service
			if(RegisterService.checkEmail(rc.email)){
				cbMessageBox().info("The email already exists !! Try with a new email ");
				relocate('register/index');
			}
			else{
				var registeredUser = RegisterService.registertingUser(rc);
				cbMessageBox().success("Welcome, #rc.name#! Your account was created successfully.");
				prc.email = rc.email ; 
                event.setView("login/index");
			}
		}
		catch(any e)
		{   
			cbMessageBox().error("#e.message#");
		    relocate('main/index'); 
		}
	}
}

