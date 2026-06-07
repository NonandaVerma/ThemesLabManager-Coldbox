component output="true" extends="coldbox.system.EventHandler"{

  property name="validator" inject="ValidationManager@cbvalidation";
  property name="CreateTemplateService" inject="CreateTemplateService@user" ;
  property name="SessionStorage" inject="sessionStorage@cbStorages";

	function index( event, rc, prc ){
    // Set session and notification in base handler----------------------
    	var user = SessionStorage.get("user");
		  var userId = (structKeyExists(user, "UserId") ? user.UserId : "");
		  prc.viewNotifications = CreateTemplateService.fetchNotification(userId);
    // Set session and notification in base handler-------------------------------

      prc.categoryData = CreateTemplateService.showCategories();
		  event.setView(view="createTemplate/index", layout="userMain", module="user");
	} 
  
  function submitTemplate(event, rc, prc){
    var user = SessionStorage.get("user");
    var userId = (structKeyExists(user, "UserId") ? user.UserId : "");

    try{
        var validatedTemplate = validator.validate(
          target = rc,
          constraints = "createTemplateValidation"
        );

        if(validatedTemplate.hasErrors()){
          cbMessageBox().warn(validatedTemplate.getAllErrors().toList("<br>"));
          relocate('user.createTemplate.index'); 
          return;
        }

        var id = (structKeyExists(rc,"id") && len(rc.id) ) ? rc.id : -1;
        var themeName = rc.themeName; 
        var description = rc.description; 
        var category_id = val(rc.category_id);  
        var slug = rc.slug; 
        var tags = rc.tags; 
        var status = val(rc.status); 

        //  Root Upload Paths ----------------
        var rootUploadFolder = expandPath("/includes/uploads/themes");
        var themeFolder = rootUploadFolder & "/" & slug;

        // check if theme folder exists
        if(!directoryExists(themeFolder)){
           directoryCreate(themeFolder, true, true);
        }

        var extractedPath = "";
        var thumbnailPath = "";

        //  ZIP Upload ----------------
        if(structKeyExists(form,"folderPath") && len(form.folderPath))
        {
          try{
                cffile(
                    action = "upload",
                    filefield = "folderPath",
                    destination = themeFolder,
                    nameConflict = "makeUnique",
                    accept = "application/zip,application/x-zip-compressed",
                    result = "zipResult"
                );

                if(structKeyExists(zipResult, "serverFile")){
                    var zipFileName  = zipResult.serverFile;
                    var zipFullPath  = themeFolder & "/" & zipFileName;
                    cbMessageBox().info("ZIP file uploaded successfully");

                    // Extract ZIP inside theme folder
                    cfzip(
                        action = "unzip",
                        file = zipFullPath,
                        destination = themeFolder,
                        overwrite = "true"
                    );

                    // Delete the ZIP after extraction
                    if(fileExists(zipFullPath)){
                        fileDelete(zipFullPath);
                    }

                    // Path stored in DB
                    extractedPath = "includes/uploads/themes/" & slug;
                } 
                else{
                  cbMessageBox().error("ZIP file upload failed");
                  relocate(event="user.createTemplate.index");
                  return;
                }
          }
          catch ( any e ) {
            writeDump(e); abort;
          }
        } 
        else {
          cbMessageBox().error("No zip file selected");
          relocate(event="user.createTemplate.index");
          return;
        }

        // Thumbnail Upload 
        if(structKeyExists(form ,"thumbnail") AND len(form.thumbnail) ){
            try{
                var thumbnailResult = fileUpload(
                    fileField = "thumbnail",
                    accept = "image/*",
                    destination = themeFolder,
                    nameConflict = "makeUnique"
                );

                if(structKeyExists(thumbnailResult , "serverFile")){
                  thumbnailPath = "includes/uploads/themes/" & slug & "/" & thumbnailResult.serverFile;
                  cbMessageBox().info("Thumbnail uploaded successfully");
                }
            }
            catch ( any e ) {
              writeDump(e); abort;
            }
        }

        //  Save in Db ----------------
        prc.templateAdded = CreateTemplateService.InsertTemplate(
            id = id,
            themeName  = themeName,
            description = description,
            category_id = category_id,
            slug  = slug,
            tags = tags,
            status = status,
            folderPath = extractedPath,
            thumbnail = thumbnailPath,
            userId = userId
        );

        if(prc.templateAdded EQ "success"){
          cbMessageBox().success("Template added successfully!");
          relocate(event="user.createTemplate.index");
        } 
        else{
          cbMessageBox().error("Error adding template");
          relocate(event="user.createTemplate.index");
        }
    }
    catch ( any e ) {
      writeDump(e); abort;
    }
  }
}
// ------------------------------------------------------------------------------------
  // Old template code -- inside user module 
  // function submitTemplate(event, rc, prc){
  //   // Set session in base handler----------------------
  //   var user = SessionStorage.get("user");
	// 	var userId = ( structKeyExists(user, "UserId") ? user.UserId : "" );
  //   // Set session in base handler----------------------
  //   try
  //   {
  //       var validatedTemplate = validator.validate(
	// 			    target = rc,
	// 			    constraints = "createTemplateValidation"
	// 		  );

	// 		if(validatedTemplate.hasErrors())
  //     {
	// 			cbMessageBox().error(validatedTemplate.getAllErrors().toList("<br>"));
	// 	    relocate('user.createTemplate.index'); 
	// 		  return ;
	// 		}

  //     var id = ( structKeyExists(rc,"id") && len(rc.id) ) ? rc.id : -1;
  //     var themeName = rc.themeName ; 
  //     var description = rc.description ; 
  //     var category_id = val(rc.category_id);  
  //     var slug = rc.slug ; 
  //     var tags = rc.tags ; 
  //     var status = val(rc.status) ; 

  //     // Making Relative paths to store in Db -----
  //     var userModuleFolder= "modules_app/user/includes/uploads";
  //     var uploadFolder = expandPath("/#userModuleFolder#/zips");
  //     var extractFolder= expandPath("/#userModuleFolder#/extracted");
  //     var extractedPath = "";
  //     var thumbnailPath = "";

  //     // File upload - zip file :-
  //     var zipFilename = "" ;
  //     // var uploadFolder = expandPath("/modules_app/admin/includes/uploads/zips");
  //     // var extractFolder  = expandPath("/modules_app/admin/includes/uploads/extracted");

  //           if( structKeyExists(form,"folderPath") && len(form.folderPath)){
  //             // upload-zip  
  //             try{
  //                 cffile(
  //                   action = "upload",
  //                   filefield = "folderPath",
  //                   destination = uploadFolder, 
  //                   nameConflict = "makeUnique",
  //                   accept = "application/zip,application/x-zip-compressed",
  //                   result = "zipResult"
  //                 );

  //                 if(structKeyExists(zipResult, "serverFile")) {
  //                   zipFileName = zipResult.serverFile;
  //                   cbMessageBox().info("ZIP file uploaded successfully");
  //                 } 
  //                 else {
  //                   cbMessageBox().error("ZIP file upload failed");
  //                   relocate(event="user.experiences.index");
  //                   return;
  //                 }

  //               // Exttract zip file-  first remove extension -- first delimiter . for extension
  //               var extractedFolderName = listFirst(zipFileName, ".");
  //               cfzip(
  //                   action    = "unzip",
  //                   file      = uploadFolder & "/" & zipFileName,
  //                   destination = extractFolder & "/" & extractedFolderName,
  //                   overwrite = "true"
  //               );
  //               // zip files --> extracted folder path
  //               extractedPath = "user/includes/uploads/extracted/" & extractedFolderName;
  //             }
  //             catch(any e){
  //               writeDump(e) ; abort ;
  //             }
  //          }
  //          else{
  //             cbMessageBox().error("No zip file selected");
  //             relocate(event="user.experiences.index");
  //             return;
  //          }

  //           // Thumbnail Upload ---
  //           var thumbnail = "" ;
	// 		      if(structKeyExists(form ,"thumbnail") AND len(form.thumbnail)){
	// 			    try{

  //               // Dynamically set the extracted folder path for thumbnail
  //               var thumbnailUploadPath = extractFolder & "/" & extractedFolderName;

  //                 // if folder not exists
  //                 if(!directoryExists(thumbnailUploadPath)) {
  //                     directoryCreate(thumbnailUploadPath);
  //                 }

	// 				      var thumbnailResult = fileUpload(
	// 					      fileField = "thumbnail" ,
	// 					      accept = "image/*",
	// 					      destination = thumbnailUploadPath,
	// 					      nameConflict = "makeUnique"
	// 				      );

	// 				      if(structKeyExists(thumbnailResult , "serverFile")){
	// 					      thumbnailPath  = "user/includes/uploads/extracted/" & extractedFolderName & "/" & thumbnailResult.serverFile;
	// 					      cbMessageBox().info("Thumbnail uploaded successfully");
	// 				      }
	// 			    }
	// 			    catch(any e){
	// 				    writedump(e) ; abort ;
	// 			    }
	// 		    }
            
  //           // Save in Db :
  //           prc.templateAdded = CreateTemplateService.InsertTemplate(
  //               id          = id,
  //               themeName   = themeName,
  //               description = description,
  //               category_id = category_id,
  //               slug        = slug,
  //               tags        = tags,
  //               status      = status,
  //               folderPath  = extractedPath,
  //               thumbnail   = thumbnailPath,
  //               userId = userId
  //           );

  //          if(prc.templateAdded EQ "success"){
  //             cbMessageBox().info("Template added successfully!");
  //             relocate(event="user.createTemplate.index");
  //           } 
  //          else {
  //             cbMessageBox().error("Error adding template");
  //             relocate(event="user.createTemplate.index");
  //           }
  //       }
  //       catch(any e){
  //           writedump(e) ; abort ;
  //       }
  // }




	


