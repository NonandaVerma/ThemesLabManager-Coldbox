component extends="coldbox.system.EventHandler"{

	property name="validator" inject="ValidationManager@cbvalidation";
	property name="AdminLoginService" inject="AdminLoginService@admin";
	property name="SessionStorage" inject="SessionStorage@cbStorages";

	function index( event, rc, prc ){
		event.setView(view="loginAdmin/index", layout="loginAdmin", module="admin");
	}

    function doLogin( event, rc, prc){
		// do var scoping
        var validatedLogin = validator.validate(
		  target = rc,
		  constraints = "AdminLoginValidation"
	    );
        if(validatedLogin.hasErrors()){
		  cbMessageBox().error(validatedLogin.getAllErrors().toList("<br>"));
		  relocate('admin:loginAdmin'); 
	    }
		else{
			try{
				var qryloggedInAdmin= AdminLoginService.adminLogin(rc.email, rc.password );

				if(IsQuery(qryloggedInAdmin) && qryloggedInAdmin.recordCount > 0){

				  SessionStorage.set("Admin", {
					   AdminId : qryloggedInAdmin.PkId,
					   AdminName :  qryloggedInAdmin.name,
					   AdminEmail : qryloggedInAdmin.email 
				   });

                    cbMessageBox().info("Login Successful !!");
			        relocate('admin:adminMain.index'); 
				}
				else{
					cbMessageBox().error("Email Or password incorrect !! Try again later");
			        relocate('admin:loginAdmin.index');
				}
			}
			catch(any e){
				writedump(e); abort ;
			}
		}
    }

	function doLogout( event, rc, prc ){  
		SessionStorage.delete("Admin");
		cbMessageBox().info("Admin logged out successfully !");
		relocate('admin:loginAdmin.index');
	}
}
 