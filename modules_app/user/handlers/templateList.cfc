component output="true" extends="handlers.BaseHandler"{

   property name="validator" inject="ValidationManager@cbvalidation";
   property name="TemplateListService" inject="TemplateListService@user";
   property name="SessionStorage" inject="sessionStorage@cbStorages";

   this.prehandler_only 	= "";
	this.prehandler_except 	= "";
	this.posthandler_only 	= "";
	this.posthandler_except = "";
	this.aroundHandler_only = "";
	this.aroundHandler_except = "";
	this.allowedMethods = {};

   // Index function (fetch Template list)---
   function index(event, rc, prc){
      var user = SessionStorage.get("user");
		var userId = ( structKeyExists(user, "UserId") ? user.UserId : "" );
      prc.viewNotifications = TemplateListService.fetchNotification(userId);
    
      try{
         prc.themesData = TemplateListService.showThemes(userId);
         if(!isQuery(prc.themesData)) {
            cbMessageBox().error("Failed to retrieve themes data");
         }
         // Specific for Edit modal to already set data in prc
         if(flash.exists("dataToUpdate") AND flash.exists("categories"))
         {
           prc.showEditData = flash.get("dataToUpdate");
           prc.categories = flash.get("categories");
         }

         // Specific for Clone modal to already set data in prc
         if(flash.exists("dataToClone") AND flash.exists("categories"))
         {
           prc.showClonedData = flash.get("dataToClone");
           prc.categories = flash.get("categories");
         }

         event.setView(view="templateList/index", layout="userMain", module="user");
      }
      catch(Any e){
        cbMessageBox().error("Failed to retrieve themes data");
      }
   }

   // Delete theme-- 
   function deleteTheme(event, rc, prc){
     try{
        if(!structKeyExists(rc, "delId")) {
           cbMessageBox().error("#e.message#");
         }

         prc.deletedTemplate = TemplateListService.deletingTheme(rc.delId);
         cbMessageBox().success("Theme deleted successfully");
         relocate(event="user.templateList.index");
      } 
      catch(any e){
        cbMessageBox().error("Error deleting theme: #e.message#");
        relocate(event="user.templateList.index");
      }
   }
   
   // Show data in edit modal
   function toUpdate(event, rc, prc){
      try{
        if(!structKeyExists(rc, "editId")) {
           cbMessageBox().error("#e.message#");
         }
         
         var dataToUpdate = TemplateListService.showDataToUpdate(rc.editId);
         var categories = TemplateListService.showCategories();
         // Sending in flash so that it persits and then later assigning to prc to extract on index
         flash.put("dataToUpdate", dataToUpdate);
         flash.put("categories",categories);
        
         relocate(event="user.templateList.index");
      } 
      catch(any e){
        cbMessageBox().error("Error editing theme: #e.message#");
        relocate(event="user.templateList.index");
      }
   }
   
   // Update template
   function UpdateTemplate(event, rc, prc) {
    try {
        var validatedTemplate = validator.validate(
            target = rc,
            constraints = "editTemplateValidation"
        );

        if(validatedTemplate.hasErrors()) {
            cbMessageBox().warn(validatedTemplate.getAllErrors().toList("<br>"));
            relocate('user.templateList.index'); 
            return;
        }

        var id = rc.id;
        var themeName = rc.themeName;
        var description = rc.description;
        var category_id = val(rc.category_id);
        var slug = rc.slug;
        var tags = rc.tags;
        var status = val(rc.status);

        // Base path where all themes are stored
        var baseFolder   = expandPath("/includes/uploads/themes");
        var themeFolder  = baseFolder & "/" & slug;

        // keep old image if no new uploaded
        var thumbnailPath = rc.oldImage;

        if(structKeyExists(form, "editThumbnail") AND len(form.editThumbnail)){
            try {
                // Upload thumbnail into the theme folder
                var thumbnailResult = fileUpload(
                    fileField = "editThumbnail",
                    accept = "image/*",
                    destination = themeFolder,
                    nameConflict= "makeUnique"
                );

                if(structKeyExists(thumbnailResult, "serverFile")){
                    // Store relative path (same style as insert/upload code)
                    thumbnailPath = "includes/uploads/themes/#slug#/#thumbnailResult.serverFile#";
                    cbMessageBox().success("Thumbnail uploaded successfully");
                }
            }
            catch(any e){
               writeDump(e); abort;
            }
        }

        // Save updated data in DB
        prc.templateEdited = TemplateListService.editTemplate(
            id = id,
            themeName = themeName,
            description = description,
            category_id = category_id,
            slug = slug,
            tags = tags,
            status = status,
            thumbnail= thumbnailPath
        );

        if(prc.templateEdited EQ "success"){
            cbMessageBox().success("Template updated successfully!");
            relocate(event="user.templateList.index");
        } 
        else{
            cbMessageBox().error("Error updating template");
            relocate(event="user.templateList.index");
        }
    }
    catch(any e) {
      writeDump(e); abort;
    }
   }
   
   // To view data in clone modal
   function toClone(event, rc, prc){
      try{
        if(!structKeyExists(rc, "cloneId")) {
           cbMessageBox().error("#e.message#");
         }
         
         var dataToClone = TemplateListService.showDataToUpdate(rc.cloneId);
         var categories = TemplateListService.showCategories();
         // Sending in flash so that it persits and then later assigning to prc to extract on index
         flash.put("dataToClone", dataToClone);
         flash.put("categories",categories);
        
         relocate(event="user.templateList.index");
      } 
      catch(any e){
        cbMessageBox().error("Error editing theme: #e.message#");
        relocate(event="user.templateList.index");
      }
   }

   function cloneTemplate(event, rc, prc){
      var user = SessionStorage.get("user");
		var userId = (structKeyExists(user, "UserId") ? user.UserId : "");

      var validatedCloneTemplate = validator.validate(
          target = rc,
          constraints = "cloneTemplateValidation"
      );

      if(validatedCloneTemplate.hasErrors()){
         cbMessageBox().warn(validatedCloneTemplate.getAllErrors().toList("<br>"));
         relocate('user.templateList.index'); 
         return;
      }

      try{  
            var id = ( structKeyExists(rc,"id") && len(rc.id) ) ? rc.id : -1;
            var themeName = rc.themeName; 
            var description = rc.description; 
            var category_id = val(rc.category_id);  
            var slug = rc.slug; 
            var tags = rc.tags; 
            var status = val(rc.status); 
            var thumbnailPath = "";
   
            var sourcePath = expandPath("/#rc.folderPath#");  // get template from folder-path

           //  New folder path ---
            var rootUploadFolder = expandPath("/includes/uploads/themes");
            var newFolder = rootUploadFolder & "/" & slug;

            if(directoryExists(newFolder)){
               cbMessageBox().warn("Slug already exists! Please choose a different one.");
               relocate(event="user.templateList.index");
               return;
            }

            // Copy the folder --- CFML function to copy the whole directory 
            directoryCopy(sourcePath, newFolder, true);

            // Reuse old thumbnail or upload new
            if(StructKeyExists(form ,"editThumbnail") AND len(form.editThumbnail)){
               var thumbnailResult = fileUpload(
                    fileField   = "editThumbnail",
                    accept      = "image/*",
                    destination = newFolder,
                    nameConflict = "makeUnique"
               );
               thumbnailPath = "includes/uploads/themes/" & slug & "/" & thumbnailResult.serverFile ;
            } 
            else{
           
               var oldThumb = rc.oldImage;
               if(len(oldThumb)){
                  var fileName = listLast(oldThumb, "/");
                  thumbnailPath = "includes/uploads/themes/" & slug & "/" & fileName;
                  // copy the old thumbnail into new folder
                  cffile(
                     action = "copy",
                     source  = expandPath("/#oldThumb#"),
                     destination = newFolder & "/" & fileName
                  );
               }
            }

            //  insert into DB as new---
            prc.templateCloned = TemplateListService.InsertTemplate(
               id          = id,
               themeName   = themeName,
               description = description,
               category_id = category_id,
               slug        = slug,
               tags        = tags,
               status      = status,
               folderPath  = "includes/uploads/themes/" & slug,
               thumbnail   = thumbnailPath,
               userId      = userId
            );

            if(prc.templateCloned EQ "success"){
               cbMessageBox().success("Template cloned successfully!");
            } else {
               cbMessageBox().error("Error cloning template");
            }

            relocate(event="user.templateList.index");
      }
      catch(any e){
         writedump(e); abort ;
      }
   }

   // Preview template function -- from root base handler
 
}

// Preview template --old as per user folder
   // function previewTheme(event,rc, prc){
   //    try
   //    {
   //       var themeName = rc.theme ?: "";
   //       var folderPath = rc.path ?: "";
   //       // writeDump(folderPath); abort ; --> admin/includes/uploads/extracted/Borderlands-cloned-main
      
   //       // If wrong path or theme doesn't exists
   //       if(!len(folderPath) OR !findNoCase("user/includes/uploads/extracted/", folderPath)){
   //          cbMessageBox().error("Invalid theme path");
   //          relocate(event="user.templateList.index");
   //          return;
   //       }

   //       var extractedFolderPath = expandPath("/#folderPath#");
   //       // writeDump(extractedFolderPath); abort ;

   //       // If index directly present then show direct preview
   //       var indexPath = extractedFolderPath & "/index.html";

   //       // Go one-step inside extracted folder to access index file --
   //       if(!fileExists(indexPath)){
   //          var folderList = directoryList(extractedFolderPath, false, "path");

   //          for(var subFolder in folderList){
   //             var firstFolder = subFolder & "/index.html";
   //             if(fileExists(firstFolder)){
   //                indexPath = firstFolder ;
   //                folderPath = replace(firstFolder, expandPath("/"), "");
   //                break; 
   //             }
   //          }

   //          if(!fileExists(indexPath)){
   //             cbMessageBox().error("Failed to preview theme- Index file not found");
   //             relocate(event="user.templateList.index");
   //             return;
   //          }
   //       }
   //       var previewUrl = "/" & folderPath;
   //       relocate(url=previewUrl);
   //    }
   //    catch(any e){
   //       cbMessageBox().error(e.message);
   //       relocate(event="user.templateList.index");
   //    }
   // }

