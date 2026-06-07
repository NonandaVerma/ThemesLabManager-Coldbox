<cfoutput>
    <!---cb message box--->
    <div id="cbpop" class="position-fixed top-30 mt-4 fw-semibold" style="right:-500px; z-index: 9999;">
        #cbMessageBox().renderIt()#
    </div>

     <h2 class="text-capitalize fw-bold mx-4 mt-5 mb-3" style="color:##4B3FA0"><i class="fa-solid fa-ban"></i> Rejected templates:</h2>

    <section class="m-3 p-3 rounded-2 text-light" style="background-color:##E1E4F0 ">
        <!--- dyanamic template list table--->
        <table class="table table-light text-dark align-middle" style="font-size: 13px;" id="themesTable">
           <thead class="">
               <tr>
                   <th>Id</th>
                   <th>Name</th>
                   <th>Version</th>
                   <th>Lab Status</th>
                   <th>Create New Version</th>
               </tr>
           </thead>
           <tbody>
               <cfif StructKeyExists(prc,"rejectedThemesData") AND prc.rejectedThemesData.recordCount GT 0>
                  <cfloop query="#prc.rejectedThemesData#">
                    <tr scope="row" id="row-#id#">
                        <td>#id#</td>
                        <td>#themeName#</td>
                        <td>v#version#</td>
                        <td>
                          <cfif #labStatus# EQ 0>
                              <span class="lab-status lab-unassigned">Unassigned</span>
                          <cfelseif #labStatus# EQ 1>
                              <span class="lab-status lab-approved">Approved</span>
                          <cfelseif #labStatus# EQ 2>
                              <span class="lab-status lab-rejected">Rejected</span>
                          <cfelse>
                              <span class="lab-status lab-review">Under-review</span>
                          </cfif>
                        </td>
                        <td>
                         <a class="text-dark" href="#event.buildLink('user:rejectedTemplates.toCreateVersion')#?templateId=#id#">
                           <i class="fa-solid fa-file-circle-plus newIcon fs-4" data-bs-toggle="modal" data-bs-target="##newVersionModal" data-id="#id#" data-version="#version#"></i>
                          </a>
                        </td>
                    </tr>
                  </cfloop>
                </cfif>
           </tbody>
        </table> 
    </section>

    <!--- new version modal --->
    <cfif StructKeyExists(prc, "showVersion") AND StructKeyExists(prc, "categories")>

        <script>
           $(document).ready(function(){
              let id = #prc.showVersion.id#
              $("##newVersionModal").modal('show');
              $("##newVersionBtn").data("id", id);
            });
        </script>

        <div class="modal fade" id="newVersionModal" tabindex="-1" aria-labelledby="exampleModalLabel" aria-hidden="true">
            <div class="modal-dialog modal-lg">
             <div class="modal-content" >
                <div class="modal-header">
                    <h5 class="modal-title" id="exampleModalLabel">Create new version of #prc.showVersion.themeName#</h5>
                    <button type="button" class="btn-close mx-3" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>

                <!---new version form --->
                <div class="modal-body col-12 col-lg-12 col-xl-12 text-dark">
                     <div class="p-1">
                        <!--- Form starts --->
                        <form method="post" action="#event.buildLink('user:rejectedTemplates.createNewVersion')#"
                            id="newVersionForm" enctype="multipart/form-data">

                            <input type="hidden" id="id" name="id" value=-1 />
                            <input type="hidden" id="version" name="version" value="#prc.showVersion.version#"/>

                            <!--- Theme name and Description--->
                            <div class="row d-flex gap-3 justify-content-between">
                                <div class="col-md-6 mb-4">
                                    <div data-mdb-input-init class="form-outline">
                                        <label class="form-label fw-semibold" for="themeName">Theme Name*</label>
                                        <input type="text" id="themeName" name="themeName" class="form-control" placeholder="Enter your theme name" value="#prc.showVersion.themeName#"/> 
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
                                    <label for="category_id" class="col-form-label fw-semibold">Category:</label>
                                    <select class="select form-control" id="category_id" name="category_id">
                                      <cfif StructKeyExists(prc, "categories")>
                                          <option value="" class="text-secondary" disabled selected>Select a category </option>
                                          <cfloop query="#prc.categories#">
                                              <option value="#prc.categories.id#">#prc.categories.categoryName#</option>
                                          </cfloop>
                                         <cfelse>
                                          <option value="" class="text-secondary" disabled selected>-- Failed to load categories --</option>
                                      </cfif>
                                    </select>
                                </div>

                                <div class="col-md-5 mb-4">
                                    <div data-mdb-input-init class="form-outline">
                                       <label class="form-label fw-semibold" for="slug">Slug*</label>
                                        <input type="text" id="slug" name="slug" class="form-control" placeholder="Enter slug in this format : theme-name" />
                                    </div>
                                </div>
                            </div>

                            <!---Tags and Status --->
                            <div class="row d-flex gap-3 justify-content-between">

                              <div class="col-md-6 mb-4">
                                  <div data-mdb-input-init class="form-outline">
                                    <label class="form-label fw-semibold" for="tags">Tags* : 
                                      <small class="fw-normal ">Only comma-separated values with no spaces</small>
                                    </label>
                                    <input type="text" id="tags" name="tags" class="form-control" placeholder="Enter tags like : tagsName,tagName2,tagName3"/>
                                  </div>
                              </div>

                              <!--- status div --->
                              <div class="col-md-5 ">
                                <div class="mb-2">
                                   <label for="status" class="col-form-label mr-3 fw-semibold">Status* :</label>
                                   <br />
                                   <input type="radio" class="mx-2 cursor" id="active" name="status" value="1">Active
                                   <input type="radio" class="mx-2 cursor" id="inactive" name="status" value="0"> Inactive
                                   <div id="statusError"></div>
                                </div>
                              </div>

                            </div>

                            <!---Folder and thumbnail upload --->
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
                            <div class="modal-footer mt-4 pt-2">
                                <button type="button" class="mx-1 btn btn-secondary" data-bs-dismiss="modal">Close</button>
                                <button type="submit" id="newVersionBtn" class="btn text-light" style="background-color:##4B3FA0">Create new version</button>
                            </div>
                        </form>
                     </div>
                </div>
             </div>
            </div>
        </div>
    </cfif>

<script>
 $(document).ready(function () {
   
    const $popup = $("##cbpop");
    if ($popup.length > 0 && $popup.text().trim() !== "") {
  
      $popup.animate({ right: "0px" }, 1500); 
      setTimeout(function () {
        $popup.fadeOut(3000);
      }, 5000);
    };

    // Initialising datatable
    new DataTable('##themesTable', { 
       responsive: true,
       paging: true,
       searching: true,
       ordering: true,
       pageLength: 5,
       language: {
          emptyTable: "No rejected templates" 
       }
    });

    // Slug validation 
    $.validator.addMethod("slugFormat", function (value, element) {
        return this.optional(element) || /^[a-z0-9]+(?:-[a-z0-9]+)*$/.test(value);
    }, "Slug must be lowercase letters, numbers, and hyphens only. Example: the-wake-game");

    // Validate form 
    $("##newVersionForm").validate({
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

    $(".newIcon").on('click',function(){
      const id = $(this).data("id"); 
      console.log(id);
    })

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

    
    // Deleting contact record----------------
    // $(document).on("click", ".deleteIcon", function () {
    //     let id = $(this).data("id");
    //     $("##ModalDeleteBtn").data("id", id);
    // });

    // $('##ModalDeleteBtn').click(function () {
    //     const deleteURL = "#event.buildLink('user:templateList.deleteTheme')#";
    //     let id = parseInt($(this).data("id"));
    //     window.location.href = deleteURL + "?delId=" + id;
    // });

    // Image preview change 
    // $("##editThumbnail").on("change", function(){
    //     const file = this.files[0];
    //     if(file){
    //         const reader = new FileReader();
    //         reader.onload = function(e){
    //             $("##editThumbnailPreview").attr("src", e.target.result);
    //             $("##existingImageName").text(file.name);
    //         };
    //         reader.readAsDataURL(file);
    //     }
    // });

  });
</script>

</cfoutput>