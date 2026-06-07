component singleton accessors="true"{

	RegisterService function init(){
		return this;
	}

	// Checking if email already exists before registering
	function checkEmail(required string email){
		checkEmailQuery = queryExecute(" SELECT id FROM register WHERE email = :email",
            { email : { value = email, cfsqltype="cf_sql_varchar" } }
        );
		return checkEmailQuery.recordCount > 0 ;
	}

	// User Registeration
	function registertingUser(required struct rc){
		insertRegisterQuery = queryExecute("INSERT into register( name, email, password) VALUES ( :name, :email, :password)",
		{   name : rc.name,
			email : rc.email,
			password : rc.password
		});

		if(insertRegisterQuery.recordCount > 0){  
			return "User registered successfully" ;
		}
		else{ 
			return "Error Registering user for #rc.email#";
		}
	}
}