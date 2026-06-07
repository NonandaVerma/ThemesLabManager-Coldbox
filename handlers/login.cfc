component {

	property name="validator" inject="ValidationManager@cbvalidation";
	property name="LoginService" inject="LoginService";
	property name="SessionStorage" inject="SessionStorage@cbStorages";

	function index( event, rc, prc ){
		event.setView("login/index");
	}

	function loginUser( event, rc, prc ){
	  var validatedLogin = validator.validate(
		target = rc,
		constraints = "loginFormValidation"
	  );
			
	  if(validatedLogin.hasErrors()){
		cbMessageBox().warn(validatedLogin.getAllErrors().toList("<br>"));
		relocate('login/index'); 
	  }
	  else{
		  try{
			  var loggedInUser = LoginService.userLogin(rc.email, rc.password );

			  if(IsQuery(loggedInUser) && loggedInUser.recordCount > 0 ){
					
				SessionStorage.set( "user", {
					UserId : loggedInUser.id,
					UserName :  loggedInUser.name,
					Email : loggedInUser.email 
				});

			    cbMessageBox().success("Login Successful !!");
			    relocate('user:userMain.index'); 
		      }
		      else{
			    cbMessageBox().error("Email Or password incorrect !! Try again");
			    relocate("login/index");
		      }    
		  }
		  catch(any e){
			cbMessageBox().error("#e.message#");
		    relocate('register/index'); 
		  }
	    } 
	}

}

