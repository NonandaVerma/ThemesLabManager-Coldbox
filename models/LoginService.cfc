component singleton accessors="true"{

	LoginService function init(){
		return this;
	}

	function userLogin( required string email, required string password){
        userLoginQuery = queryExecute("SELECT * from register WHERE email = :email AND password = :password",
		{
            email = { value = email},
			password = { value = password}
		});

		if(userLoginQuery.recordCount == 1){
			return userLoginQuery ;
		}
		else{
			return false ;
		}
	}

}