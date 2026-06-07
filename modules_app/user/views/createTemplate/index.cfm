<cfoutput>
  <!--- CB message box--->
  <div id="cbPopup" class="position-fixed top-10 mt-4 fw-semibold" style=" right:-500px; z-index: 9999;">
      #cbMessageBox().renderIt()#
  </div>

    <!---  Create template dashboard --->
    <section class="m-3 p-3 rounded-2 text-light" style=" background-color:##4B3FA0 ">
        <div class="px-3 py-4">
            <h1 class="text-capitalize fw-bold"> 
                <i class="fa-solid fa-palette"></i>
                <span class="px-2">Create or Upload template :</span>
            </h1>
        </div>

        <div class="mt-2 mb-4 mx-2">
            <div class="col-12 col-lg-12 col-xl-12 text-dark">
                <div class="card shadow-2-strong card-registration" style="border-radius: 10px;">
                    <div class="card-body p-3 p-md-4">
                        <!--- Form starts --->
                        <form method="post" action="#event.buildLink('user:createTemplate.submitTemplate')#"
                            id="createTemplateForm" enctype="multipart/form-data">

                            <input type="hidden" id="id" name="id" value=-1>

                            <!--- Theme name and Description--->
                            <div class="row d-flex gap-3 justify-content-between">
                                <div class="col-md-6 mb-4">
                                    <div data-mdb-input-init class="form-outline">
                                        <label class="form-label fw-semibold" for="themeName">Theme Name*</label>
                                        <input type="text" id="themeName" name="themeName" class="form-control" placeholder="Enter your theme name"/>
                                    </div>
                                </div>

                                <div class="col-md-5 mb-4 d-flex align-items-center">
                                    <div data-mdb-input-init class="form-outline  w-100">
                                        <label class="form-label fw-semibold" for="description">Description*</label>
                                        <textarea class="form-control" id="description" name="description" placeholder="Enter your theme description"></textarea>
                                    </div>
                                </div>
                            </div>

                            <!--- Category and Slug--->
                            <div class="row d-flex gap-3 justify-content-between">
                                <div class="col-md-6 mb-4">
                                    <label for="category_id" class="col-form-label fw-semibold">Category* :</label>
                                    <select class="select form-control" id="category_id" name="category_id">
                                      <cfif StructKeyExists(prc, "categoryData")>
                                          <option value="" class="text-secondary" disabled selected>Select a category </option>
                                          <cfloop query="#prc.categoryData#">
                                              <option value="#prc.categoryData.id#">#prc.categoryData.categoryName#</option>
                                          </cfloop>
                                         <cfelse>
                                          <option value="" class="text-secondary" disabled selected>-- Failed to load categories --</option>
                                      </cfif>
                                    </select>
                                </div>

                                <div class="col-md-5 mb-4">
                                    <div data-mdb-input-init class="form-outline">
                                        <label class="form-label fw-semibold" for="slug">Slug*</label>
                                        <input type="text" id="slug" name="slug" class="form-control"  placeholder="Enter slug in this format : theme-name" />
                                    </div>
                                </div>
                            </div>

                            <!---Tags and Status--->
                            <div class="row d-flex gap-3 justify-content-between">

                                <div class="col-md-5 mb-4">
                                    <div data-mdb-input-init class="form-outline">
                                        <label class="form-label fw-semibold" for="tags">Tags* : <small class="fw-normal ">Only comma-separated values with no spaces</small></label>
                                        <input type="text" id="tags" name="tags" class="form-control" placeholder="Enter tags like : tagsName,tagName2,tagName3"/>
                                    </div>
                                </div>

                                <div class="col-md-5 ">
                                    <div class="mb-2">
                                        <label for="status" class="col-form-label mr-3 fw-semibold">Status* :</label>
                                        <br />
                                        <input type="radio" class="mx-2 cursor" id="active" name="status" value="1">
                                        Active
                                        <input type="radio" class="mx-2 cursor" id="inactive" name="status" value="0">
                                        Inactive

                                        <div id="statusError"></div>
                                    </div>
                                </div>


                            </div>

                            <!--- Folder and thumbnail upload --->
                            <div class="row d-flex gap-3 justify-content-between">
                                <div class="col-md-5">
                                    <div>
                                      <label for="thumbnail" class="col-form-label fw-semibold">Thumbnail* :</label>
                                       <input type="file" class="form-control" id="thumbnail" name="thumbnail" accept="image/*">
                                     </div>

                                    <!---Image preview dynamic--->
                                    <div class="mt-3">
                                        <img src="" id="imagePreview" class="img-fluid d-none" alt="Preview" width="300" height="300">
                                    </div>
                                </div>
                                <div class="col-md-5">
                                    <label for="folderPath" class="col-form-label fw-semibold">Upload template* :</label>
                                    <input type="file" class="form-control" id="folderPath" name="folderPath"     accept=".zip" >
                                </div>
                            </div>

                            <!--- Submit button --->
                            <div class="mt-4 pt-2">
                                <button type="submit" class="btn text-light" style="background-color:##4B3FA0"> Create
                                    Now </button>
                            </div>
                        </form>
                    </div>
                </div>
            </div>
        </div>
    </section>

<script>
$(document).ready(function(){

    // Slug validation 
    $.validator.addMethod("slugFormat", function (value, element) {
        return this.optional(element) || /^[a-z0-9]+(?:-[a-z0-9]+)*$/.test(value);
    }, "Slug must be lowercase letters, numbers, and hyphens only. Example: the-wake-game");

    // Validate form 
    $("##createTemplateForm").validate({
       rules: {
         themeName: { required: true },
         description : { required: true },
         category_id : { required: true },
         slug : { required: true, slugFormat: true },
         tags : { required: true },
         status: { required: true },
         thumbnail: { required: true },
         folderPath: { required: true }
       },
       messages: {
         themeName: { required: "Theme Name can't be empty" },
         description: { required: "Description can't be empty" },
         category_id: { required: "Please choose a category" },
         slug: { required: "Please create a slug for your theme",  slugFormat: "Invalid slug! Example: the-wake-game" },
         tags: { required: "Please create atleast one tag for your theme" },
         status: { required: "Please select Status option" },
         thumbnail: { required: "Please select thumbnail" },
         folderPath: { required: "Please select file to upload"}
       },
       errorPlacement: function(error, element){
          if (element.attr("name") == "status") {
            error.appendTo("##statusError");
          }
          else{
            error.insertAfter(element);
          }
       }
    });

    // Dyanamic image loading in img src
    $("##thumbnail").on('change',function(e){
        const file = e.target.files[0];

        if(file && file.type.startsWith('image/')){
            const reader = new FileReader();
            reader.onload = function(e){
              $("##imagePreview")
                .attr('src', e.target.result)
                .removeClass("d-none");
            };
            reader.readAsDataURL(file);
        }
        else {
          alert('Please select a valid image file.');
          $('##imagePreview')
            .attr("src", "")
            .addClass("d-none");
      }
    });

    //  cb message box
    const $cbPopupMessage = $("##cbPopup");
    if ($cbPopupMessage.length > 0 && $cbPopupMessage.text().trim() !== "") {

      $cbPopupMessage.animate({ right: "0px" }, 1000); 
      setTimeout(function () {
        $cbPopupMessage.fadeOut(3000);
      }, 5000);
    };

});
</script>

</cfoutput>

