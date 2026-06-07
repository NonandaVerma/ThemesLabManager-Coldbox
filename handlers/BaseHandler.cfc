component extends="coldbox.system.EventHandler"{

	this.prehandler_only 	= "";
	this.prehandler_except 	= "";
	this.posthandler_only 	= "";
	this.posthandler_except = "";
	this.aroundHandler_only = "";
	this.aroundHandler_except = "";
	this.allowedMethods = {};

	function previewTheme(event, rc, prc){
		try {
			var themeName  = rc.theme ?: "";
			var folderPath = rc.path   ?: "";

			// Example expected: includes/uploads/themes/slug
			if(!len(folderPath) OR !findNoCase("includes/uploads/themes/", folderPath)){
				cbMessageBox().error("Invalid theme path");
				relocate(event="user.templateList.index");
				return;
			}

			var extractedFolderPath = expandPath("/#folderPath#");

			// Look for index.html in the main theme folder
			var indexPath = extractedFolderPath & "/index.html";

			// If index.html not found, check one level deeper
			if(!fileExists(indexPath)) {
				var folderList = directoryList(extractedFolderPath, false, "path");

				for( var subFolder in folderList ) {
					var firstFolder = subFolder & "/index.html";
					if(fileExists(firstFolder)){
						indexPath = firstFolder;
						folderPath = replace(firstFolder, expandPath("/"), "");
						break;
					}
				}

				if(!fileExists(indexPath)) {
					cbMessageBox().error("Failed to preview theme - index.html not found");
					relocate(event="user.templateList.index");
					return;
				}
			}

			// Build public URL
			var previewUrl = "/" & folderPath;
			relocate(url=previewUrl);
		}
		catch(any e) {
			cbMessageBox().error("Error previewing theme: " & e.message);
			relocate(event="user.templateList.index");
		}
	}   
}

