<cfoutput>
    <!---cb message box--->
    <div id="cbpop" class="position-fixed top-30 mt-4 fw-semibold" style="right:-500px; z-index: 9999;">
        #cbMessageBox().renderIt()#
    </div>

    <h2 class="text-capitalize fw-bold mx-4 mt-5 mb-3" style="color:##4B3FA0"> Templates :</h2>
    
    <section class="m-3 p-3 rounded-2 text-light" style="background-color:##E1E4F0 ">
        <!--- dyanamic template list table--->
        <table class="table table-light text-dark align-middle" style="font-size: 13px;" id="themesTable">
           <thead class="">
               <tr>
                   <th>Id</th>
                   <th>Name</th>
                   <th>Category</th>
                   <th>Lab Status</th>
                   <th> Preview</th>
                   <th> Clone </th>
                   <th>Action</th>
                   <th>Description</th>
                   <th>Slug</th>
                   <th>Tags</th>
                   <th>Version</th>
                   <th>Status</th>
               </tr>
           </thead>
           <tbody>
               <cfif StructKeyExists(prc,"themesData") AND prc.themesData.recordCount GT 0>
                  <cfloop query="#prc.themesData#">
                    <tr scope="row" id="row-#id#">
                        <td>#id#</td>
                        <td>#themeName#</td>
                        <td>#categoryName#</td>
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
                        <!--- View --->
                        <td>
                            <a class="text-dark " target="_blank"
                                href="#event.buildLink('BaseHandler.previewTheme')#?theme=#themeName#&path=#folderPath#">
                                <i class="fa-solid fa-eye " data-id="#id#"></i>
                            </a>
                        </td>
                         <!--- Clone template --->
                        <td>
                            <a class="text-dark text-center"
                                href="#event.buildLink('user:templateList.toClone')#?cloneId=#id#">
                                <i class="fa-solid fa-clone text-center" data-id="#id#" data-bs-toggle="modal" data-bs-target="##cloneTemplateModal"></i>
                            </a>
                        </td>
                        <!--- Edit & Delete Icons --->
                        <td class="">
                            <a class="text-dark" href="#event.buildLink('user:templateList.toUpdate')#?editId=#id#">
                                <i class="fa-solid fa-pen editIcon" data-bs-toggle="modal" data-bs-target="##editModal" data-id="#id#"></i>
                            </a>
                            <i class="fa-solid fa-trash px-1 deleteIcon" data-bs-toggle="modal"
                             data-bs-target="##deleteModal" data-id="#id#"></i>
                        </td>
                        <td>#description#</td>
                        <td>#slug#</td>
                        <td>#tags#</td>
                        <td>v#version#</td>
                        <td>
                            <cfif #status# EQ 1>
                                <span class="status-active">Active</span>
                              <cfelse>
                                <span class="status-inactive">Inactive</span>
                            </cfif>
                        </td>
                    </tr>
                  </cfloop>
                </cfif>
           </tbody>
        </table> 
    </section>
    
    <!---Delete modal --->
    <div class="modal fade" id="deleteModal" tabindex="-1" aria-labelledby="exampleModalLabel" aria-hidden="true">
        <div class="modal-dialog ">
            <div class="modal-content">
                <div class="modal-header">
                    <h1 class="modal-title fs-5 ">Delete</h1>
                    <button type="button" class="btn-close mx-3" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <div class="modal-body p-3">
                    Are you sure you want to delete this record ?
                </div>
                <div class="modal-footer ">
                    <button type="button" class="btn btn-secondary mx-2 my-1 px-3 py-1"
                        data-bs-dismiss="modal">Close</button>
                    <button type="button" id="ModalDeleteBtn" class="btn text-light mx-2 my-1 px-3 py-1"
                        style="background-color:##4B3FA0" data-bs-dismiss="modal"> Delete record</button>
                </div>
            </div>
        </div>
    </div>
    
    <!--- Edit modal --->
    <cfif StructKeyExists(prc, "showEditData") AND StructKeyExists(prc, "categories")>
        <script>
           $(document).ready(function(){
              let id = #prc.showEditData.id#
              $("##editModal").modal('show');
              $("##editModalBtn").data("id", id);
            });
        </script>

        <div class="modal fade" id="editModal" tabindex="-1" aria-labelledby="exampleModalLabel" aria-hidden="true">
            <div class="modal-dialog modal-lg ">
             <div class="modal-content" >
                <div class="modal-header">
                    <h5 class="modal-title" id="exampleModalLabel">Edit template</h5>
                    <button type="button" class="btn-close mx-3" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>

                <!---Edit form --->
                <div class="modal-body col-12 col-lg-12 col-xl-12 text-dark">
                     <div class="p-1">
                        <!--- Form starts --->
                        <form method="post" action="#event.buildLink('user:templateList.UpdateTemplate')#"
                            id="editTemplateForm" enctype="multipart/form-data">

                            <input type="hidden" id="id" name="id" value="#prc.showEditData.id#"/>

                            <!--- Theme name and Description--->
                            <div class="row d-flex gap-3 justify-content-between">
                                <div class="col-md-6 mb-4">
                                    <div data-mdb-input-init class="form-outline">
                                        <label class="form-label fw-semibold" for="themeName">Theme Name</label>
                                        <input type="text" id="themeName" name="themeName" class="form-control" value="#prc.showEditData.themeName#"/>
                                    </div>
                                </div>

                                <div class="col-md-5 mb-4 d-flex align-items-center">
                                    <div data-mdb-input-init class="form-outline  w-100">
                                        <label class="form-label fw-semibold" for="description">Description</label>
                                        <textarea class="form-control" id="description" name="description">#prc.showEditData.description#</textarea>
                                    </div>
                                </div>
                            </div>

                            <!--- Category and Slug--->
                            <div class="row d-flex gap-3 justify-content-between">
                                <div class="col-md-6 mb-4">
                                    <label for="category_id" class="col-form-label fw-semibold">Category:</label>
                                    <select class="select form-control" id="category_id" name="category_id">
                                        
                                        <cfif StructKeyExists(prc, "categories")>
                                            <cfloop query="prc.categories">
                                                <option value="#prc.categories.id#"
                                                    <cfif prc.categories.id EQ prc.showEditData.category_id>selected</cfif>>
                                                      #prc.categories.categoryName#
                                                </option>
                                            </cfloop>
                                        </cfif>
                                    </select>
                                </div>

                                <div class="col-md-5 mb-4">
                                    <div data-mdb-input-init class="form-outline">
                                        <label class="form-label fw-semibold" for="slug">Slug</label>
                                        <input type="text" id="slug" name="slug" class="form-control" value="#prc.showEditData.slug#" readonly/>
                                    </div>
                                </div>
                            </div>

                             <!--- Lab Status--->
                            <div class="row d-flex gap-3 justify-content-between">
                              <div class="col-md-6 mb-4">
                                  <div data-mdb-input-init class="form-outline">
                                    <label class="form-label fw-semibold" for="labStatus">Lab Status:</label>
                                    <span class="fw-bold" id="labStatus">
                                       <cfif prc.showEditData.labStatus EQ 0>
                                            Un-Assigned
                                         <cfelseif prc.showEditData.labStatus EQ 2>
                                            Rejected
                                         <cfelse>
                                            Approved
                                       </cfif>
                                    </small>
                                  </div>
                              </div>
                            </div>

                            <!---Tags and Status --->
                            <div class="row d-flex gap-3 justify-content-between">

                              <div class="col-md-6 mb-4">
                                  <div data-mdb-input-init class="form-outline">
                                    <label class="form-label fw-semibold" for="tags">Tags:</label>
                                    <small class="fw-normal ">Only comma-separated values with no spaces allowed</small>
                                    <input type="text" id="tags" name="tags" class="form-control" value="#prc.showEditData.tags#"/>
                                  </div>
                              </div>

                              <!--- If template approved then disable status edit --->
                              <cfif prc.showEditData.labStatus EQ 1>
                                   <cfset msg= "Your template is active and approved">
                                   <script>
                                     $(document).ready(function() {
                                       $("input[name='status']").on("click", function(e) {
                                         e.preventDefault();
                                       }).addClass("locked-status");
                                     });
                                   </script>
                                 <cfelseif prc.showEditData.labStatus EQ 2>
                                    <cfset msg= "Your template is rejected">
                                    <script>
                                       $(document).ready(function() {
                                         $("input[name='status']").on("click", function(e) {
                                           e.preventDefault();
                                         }).addClass("locked-status");
                                       });
                                   </script>
                                 <cfelse>
                                   <cfset msg= "">
                              </cfif>

                              <!--- status div --->
                              <div class="col-md-5 ">
                                <div class="mb-2">
                                  <label for="status" class="col-form-label mr-3 fw-semibold">Status :
                                      <span> #msg#</span>
                                  </label>
                                  <br/>
                                  <cfif prc.showEditData.status EQ 1>
                                      <input type="radio" class="mx-2 cursor" id="active" name="status" value="1" checked > Active
                                      <input type="radio" class="mx-2 cursor" id="inactive" name="status" value="0" > Inactive
                                    <cfelse>
                                      <input type="radio" class="mx-2 cursor" id="active" name="status" value="1" > Active
                                      <input type="radio" class="mx-2 cursor" id="inactive" name="status" value="0" checked > Inactive
                                  </cfif>
                                </div>
                              </div>

                            </div>

                            <!---thumbnail update --->
                            <div class="row d-flex gap-3 justify-content-between">
                                <div class="col-md-5">
                                  <label for="editThumbnail" class="col-form-label"> Thumbnail:
                                      <small id="existingImageName" class="form-text text-muted mt-1">#prc.showEditData.thumbnail#</small> 
                                  </label>
                                  <input type="file" class="form-control p-2" id="editThumbnail" name="editThumbnail" accept="image/*">
                                  <input type="hidden" id="oldImage" name="oldImage" value="#prc.showEditData.thumbnail#">
                                </div>
                                <!---Image preview dynamic--->
                                <div class="col-md-5">
                                  <img src="/#prc.showEditData.thumbnail#" id="editThumbnailPreview"  class="img-fluid" alt="Preview" width="300" height="300">
                                </div>
                            </div>

                            <!--- Submit button --->
                            <div class="modal-footer mt-4 pt-2">
                                <button type="button" class="mx-1 btn btn-secondary" data-bs-dismiss="modal">Close</button>
                                <button type="submit" id="editModalBtn" class="btn text-light" style="background-color:##4B3FA0">Edit experiences</button>
                            </div>
                        </form>
                     </div>
                </div>
             </div>
            </div>
        </div>
    </cfif>

<!--- Clone template Modal --->
<cfif StructKeyExists(prc, "showClonedData") AND StructKeyExists(prc, "categories")>
    <script>
        $(document).ready(function(){
            let id = #prc.showClonedData.id#
            $("##cloneTemplateModal").modal('show');
            $("##cloneTemplateModalBtn").data("id", id);
        });
    </script>

    <div class="modal fade" id="cloneTemplateModal" data-bs-backdrop="static" data-bs-keyboard="false" tabindex="-1" aria-labelledby="staticBackdropLabel" aria-hidden="true">
       <div class="modal-dialog modal-lg">
            <div class="modal-content text-light" id="cloneModal">
                <div class="modal-header">
                    <h5 class="modal-title" id="exampleModalLabel">  
                      <i class="fa-solid fa-clone"></i>
                      <span class="px-2">Clone template</span> 
                    </h5>
                    <button type="button" class="btn-close mx-3" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>

                <!---Clone form --->
                <div class="modal-body col-12 col-lg-12 col-xl-12 text-light">
                     <div class="p-1">
                        <!--- Form starts --->
                        <form method="post" action="#event.buildLink('user:templateList.cloneTemplate')#"
                            id="CloneTemplateForm" enctype="multipart/form-data">

                            <input type="hidden" id="id" name="id" value= -1 />

                            <!--- Theme name and Description--->
                            <div class="row d-flex gap-3 justify-content-between">
                                <div class="col-md-6 mb-4">
                                    <div data-mdb-input-init class="form-outline">
                                        <label class="form-label fw-semibold" for="themeName">Theme Name</label>
                                        <input type="text" id="themeName" name="themeName" class="form-control" value="#prc.showClonedData.themeName#"/>
                                    </div>
                                </div>

                                <div class="col-md-5 mb-4 d-flex align-items-center">
                                    <div data-mdb-input-init class="form-outline  w-100">
                                        <label class="form-label fw-semibold" for="description">Description</label>
                                        <textarea class="form-control" id="description" name="description">#prc.showClonedData.description#</textarea>
                                    </div>
                                </div>
                            </div>

                            <!--- Category and Slug--->
                            <div class="row d-flex gap-3 justify-content-between">
                                <div class="col-md-6 mb-4">
                                    <label for="category_id" class="col-form-label fw-semibold">Category:</label>
                                    <select class="select form-control" id="category_id" name="category_id">

                                       <cfif StructKeyExists(prc, "categories")>
                                            <cfloop query="prc.categories">
                                                <option value="#prc.categories.id#"
                                                    <cfif prc.categories.id EQ prc.showClonedData.category_id>selected</cfif>>
                                                      #prc.categories.categoryName#
                                                </option>
                                            </cfloop>
                                        </cfif>
                                    </select>
                                </div>

                                <div class="col-md-5 mb-4">
                                    <div data-mdb-input-init class="form-outline">
                                        <label class="form-label fw-semibold" for="slug">Slug</label>
                                        <input type="text" id="slug" name="slug" class="form-control" value="#prc.showClonedData.slug#"/>
                                    </div>
                                </div>
                            </div>

                            <!---Tags and Status --->
                            <div class="row d-flex gap-3 justify-content-between">

                              <div class="col-md-6 mb-4">
                                  <div data-mdb-input-init class="form-outline">
                                    <label class="form-label fw-semibold" for="tags">Tags:</label>
                                    <small class="fw-normal ">Only comma-separated values with no spaces allowed</small>
                                    <input type="text" id="tags" name="tags" class="form-control" value="#prc.showClonedData.tags#"/>
                                  </div>
                              </div>

                              <!--- status div --->
                              <div class="col-md-5 ">
                                <div class="mb-2">
                                  <label for="status" class="col-form-label mr-3 fw-semibold">Status : </label>
                                  <br/>
                                  <cfif prc.showClonedData.status EQ 1>
                                      <input type="radio" class="mx-2 cursor" id="active" name="status" value="1" checked > Active
                                      <input type="radio" class="mx-2 cursor" id="inactive" name="status" value="0" > Inactive
                                    <cfelse>
                                      <input type="radio" class="mx-2 cursor" id="active" name="status" value="1" > Active
                                      <input type="radio" class="mx-2 cursor" id="inactive" name="status" value="0" checked > Inactive
                                  </cfif>
                                </div>
                              </div>

                            </div>

                            <!---thumbnail update --->
                            <div class="row d-flex gap-3 justify-content-between">
                                <div class="col-md-5">
                                  <label for="editThumbnail" class="col-form-label"> Thumbnail:
                                      <small id="existingImageName" class="form-text text-light mt-1">#prc.showClonedData.thumbnail#</small> 
                                  </label>
                                  <input type="file" class="form-control p-2" id="editThumbnail" name="editThumbnail" accept="image/*">
                                  <input type="hidden" id="oldImage" name="oldImage" value="#prc.showClonedData.thumbnail#">
                                </div>
                                <!---Image preview dynamic--->
                                <div class="col-md-5">
                                  <img src="/#prc.showClonedData.thumbnail#" id="editThumbnailPreview"  class="img-fluid" alt="Preview" width="300" height="300">
                                </div>
                            </div>

                            <!--- Folder upload --->
                            <div class="row d-flex gap-3 justify-content-between">
                                <div class="col-md-5">
                                  <label for="folderPath" class="col-form-label"> Upload as new:
                                      <small id="existingFolderName" class="form-text text-light mt-1">#prc.showClonedData.folderPath#</small> 
                                  </label>
                                  <input type="hidden" id="folderPath" name="folderPath" value="#prc.showClonedData.folderPath#">
                                </div>
                            </div>

                            <!--- Submit button --->
                            <div class="modal-footer mt-4 pt-2">
                                <button type="button" class="mx-1 btn btn-secondary" data-bs-dismiss="modal">Close</button>
                                <button type="submit" id="cloneTemplateModalBtn" class="btn btn-light text-dark fw-semibold">Create Clone</button>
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
          emptyTable: "No templates created yet" 
       }
    });

    // Deleting contact record----------------
    $(document).on("click", ".deleteIcon", function () {
        let id = $(this).data("id");
        $("##ModalDeleteBtn").data("id", id);
    });

    $('##ModalDeleteBtn').click(function () {
        const deleteURL = "#event.buildLink('user:templateList.deleteTheme')#";
        let id = parseInt($(this).data("id"));
        window.location.href = deleteURL + "?delId=" + id;
    });

    // Image preview change 
    $("##editThumbnail").on("change", function(){
        const file = this.files[0];
        if(file){
            const reader = new FileReader();
            reader.onload = function(e){
                $("##editThumbnailPreview").attr("src", e.target.result);
                $("##existingImageName").text(file.name);
            };
            reader.readAsDataURL(file);
        }
    });

  });
</script>

</cfoutput>