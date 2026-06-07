component accessors = "true"{

    // Interceptor configuration
    function configure(){
        interceptorSettings = {};
    }

    function preProcess(event, interceptData){

        // interception using handler and not defining routes-- to apply
        var SessionStorage = wirebox.getInstance("SessionStorage@cbStorages");
        
        // routes that doesn't require session
        var allowList = [
            "Main.index",
            "register.index",
            "register.registerUser",
            "templates.index",
            "login.index",
            "login.loginUser",
            "logout.index",
            "admin:loginAdmin.index",
            "admin:loginAdmin.doLogin",
            "admin:loginAdmin.doLogout",
            "BaseHandler.previewTheme"
        ];

        var thisEvent = event.getCurrentEvent();
        var loggedInUser = SessionStorage.get("user");
        var loggedInAdmin = SessionStorage.get("Admin");

        // If event is not in list then user is not logged in --- so relocate to login
        if(!listFindNoCase(allowList.toList(),thisEvent)){
            if( findNoCase("admin:", thisEvent) ){
                // If admin is NOT logged in → send to admin login
                if(!isDefined("loggedInAdmin") ){
                    relocate("admin:loginAdmin.index");
                    return false;
                }
            }
            else{
                 // If user is NOT logged in → send to login
                if(!isDefined("loggedInUser")){
                    relocate("login.index");
                    return false;
                }
            }
        }

        // If user is already logged in and try to access login/register pages 
        if(isDefined("loggedInUser") && listFindNoCase(["login.index","register.index","register.registerUser"].toList(), thisEvent)){
            cbMessageBox().error("Only single user is permitted to access dashboard at a time");
            relocate("user:userMain.index");
            return false;
        }
    }
}

// component accessors="true" {

//     function configure(){
//         interceptorSettings = {};
//     }

//     function preProcess(event, interceptData){
//         var SessionStorage = wirebox.getInstance("SessionStorage@cbStorages");
        
//         // Routes that doesnt require sessions - public routes
//         var allowList = [
//             "Main.index",
//             "register.index",
//             "register.registerUser",
//             "login.index",
//             "login.loginUser",
//             "logout.index",
//             "admin:loginAdmin.index",
//             "admin:loginAdmin.doLogin",
//             "admin:loginAdmin.doLogout"
//         ];

//         var thisEvent = event.getCurrentEvent();
//         var loggedInUser = SessionStorage.get("user");
//         var loggedInAdmin = SessionStorage.get("Admin");

//         // Allow public routes
//         if(listFindNoCase( allowList.toList(), thisEvent)){
//             return;
//         }

//         // Admin section access
//         if(findNoCase("admin:", thisEvent) ) {
//             // If a user is logged in --> block 
//             if(isDefined("loggedInUser")){
//                 cbMessageBox().error("Users cannot access the admin panel !");
//                 relocate("user:userMain.index");
//                 return false;
//             }
//             // If admin not logged in --> send to admin login
//             if(!isDefined("loggedInAdmin")){
//                 relocate("admin:loginAdmin.index");
//                 return false;
//             }
//         }
//         // User section access--
//         else {
//             // If admin is logged in --> block them
//             if(isDefined("loggedInAdmin")){
//                 cbMessageBox().error("Admins cannot access the user panel!");
//                 relocate("admin:adminMain.index");
//                 return false;
//             }
//             // If user not logged in --> send to user login
//             if ( !isDefined("loggedInUser")) {
//                 relocate("login.index");
//                 return false;
//             }
//         }

//         // 4. Prevent logged-in users from hitting login/register
//         if(isDefined("loggedInUser") && listFindNoCase(["login.index","register.index","register.registerUser"].toList(), thisEvent )) {
//             cbMessageBox().error("Only single user is permitted to access dashboard at a time");
//             relocate("user:userMain.index");
//             return false;
//         }
//     }
// }
