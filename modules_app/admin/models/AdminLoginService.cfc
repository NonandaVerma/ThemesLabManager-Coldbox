component singleton accessors="true" hint="Handles Admin Login" {

	AdminLoginService function init(){
		return this;
	}

	function adminLogin( required string email, required string password){
       AdminLoginQry = queryExecute("SELECT * from admin WHERE email = :email AND password = :password",
		{
            email = { value = email},
			password = { value = password}
		});

		if(AdminLoginQry.recordCount == 1){
			return AdminLoginQry ;
		}
		else{
			return false ;
		}
	}

}