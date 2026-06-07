component output="true" extends="handlers.BaseHandler"{

   property name="validator" inject="ValidationManager@cbvalidation";
   property name="RejectedTemplateService" inject="RejectedTemplateService@user";
   property name="SessionStorage" inject="sessionStorage@cbStorages";

  this.prehandler_only 	= "";
	this.prehandler_except 	= "";
	this.posthandler_only 	= "";
	this.posthandler_except = "";
	this.aroundHandler_only = "";
	this.aroundHandler_except = "";
	this.allowedMethods = {};

   // Index function (Read theme list)---
   function index(event, rc, prc){
      var user = SessionStorage.get("user");
	    var userId = ( structKeyExists(user, "UserId") ? user.UserId : "" );
      prc.viewNotifications = RejectedTemplateService.fetchNotification(userId);
    
      try{
         prc.rejectedThemesData = RejectedTemplateService.showRejectedThemes(userId);
         prc.categories = RejectedTemplateService.showCategories();
         if(!isQuery(prc.rejectedThemesData)) {
            cbMessageBox().error("Failed to retrieve rejected themes");
         }
        // Specific for new version modal to already set data in prc
         if(flash.exists("versionToCreate") AND flash.exists("categories"))
         {
           prc.showVersion = flash.get("versionToCreate");
           prc.categories = flash.get("categories");
         }

         event.setView(view="rejectedTemplates/index", layout="userMain", module="user");
      }
      catch(Any e){
        cbMessageBox().error("Failed to retrieve themes data");
      }
   }


   // Show version and name of the rejected template
   function toCreateVersion(event, rc, prc)
   {
    try{
        if(!structKeyExists(rc, "templateId")) {
           cbMessageBox().error("#e.message#");
        }
         
        var versionToCreate = RejectedTemplateService.toCreateNewVersion(rc.templateId);
        var categories = RejectedTemplateService.showCategories();
        // Sending in flash so that it persits and then later assigning to prc to extract on index
        flash.put("versionToCreate", versionToCreate);
        flash.put("categories",categories);
        
        relocate(event="user.rejectedTemplates.index");
      } 
      catch(any e){
        cbMessageBox().error("Error creating version : #e.message#");
        relocate(event="user.rejectedTemplates.index");
      }
   }

  // Create new version of template 
  function createNewVersion( event, rc, prc){
    var user = SessionStorage.get("user");
    var userId = (structKeyExists(user, "UserId") ? user.UserId : "");

    var validatedVersion = validator.validate(
        target = rc,
        constraints = "createNewVersion"
    );
    if(validatedVersion.hasErrors()){
        cbMessageBox().warn(validatedVersion.getAllErrors().toList("<br>"));
        relocate('user.rejectedTemplates.index'); 
        return;
    }

    try{
        var id = ( structKeyExists(rc,"id") && len(rc.id) ) ? rc.id : -1;
        var themeName = rc.themeName; 
        var description = rc.description; 
        var category_id = val(rc.category_id);  
        var baseSlug = rc.slug; 
        var tags = rc.tags; 
        var status = val(rc.status); 
        var currentVersion = val(rc.version) ;
        var version = currentVersion + 1.0 ;
        var slug = baseSlug & "-v" & version ;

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
                  relocate(event="user.rejectedTemplates.index");
                  return;
                }
          }
          catch ( any e ) {
            writeDump(e); abort;
          }
        } 
        else {
          cbMessageBox().error("No zip file selected");
          relocate(event="user.rejectedTemplates.index");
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
        prc.templateAdded = RejectedTemplateService.insertNewVersion(
            id = id,
            themeName  = themeName,
            description = description,
            category_id = category_id,
            slug  = slug,
            tags = tags,
            status = status,
            folderPath = extractedPath,
            thumbnail = thumbnailPath,
            userId = userId,
            version = version
        );

        if(prc.templateAdded EQ "success"){
          cbMessageBox().success("New Version created successfully!");
          relocate(event="user.rejectedTemplates.index");
        } 
        else{
          cbMessageBox().error("Error adding new version");
          relocate(event="user.rejectedTemplates.index");
        } 
    }
    catch(any e){
        writedump(e) ; abort ;
    }
   
  }  
    
}

    

    


