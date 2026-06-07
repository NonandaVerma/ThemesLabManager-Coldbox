<cfoutput>
    <!---cb message box--->
    <div id="cbpop" class="position-fixed top-30 mt-4 fw-semibold" style="right:-500px; z-index: 9999;">
        #cbMessageBox().renderIt()#
    </div>

    <section class="mx-4 my-4 p-4 rounded-2 text-light" style=" background-color:##4B3FA0 ">
        <div class="mb-5 py-3 d-flex justfiy-content-center align-items-center gap-3" style="padding-left:0px">
              <div class="bg-light rounded-circle p-2">
                  <i class="fa-solid fa-layer-group dashboardCardIcons fs-2"></i> 
              </div>
              <h4 class="text-capitalize fw-bold fs-2">Category List :</h4>
        </div>
        <!--- dyanamic template list table--->
        <table class="table table-bordered table-hover table-secondary text-dark align-middle" style="font-size: 13px;" id="categoryTable">
           <thead class="table-dark">
               <tr>
                   <th>Id</th>
                   <th>Name</th>
                   <th>Status</th>
                   <th>Featured</th>
                   <th>Action</th>
               </tr>
           </thead>
           <tbody>
               <cfif StructKeyExists(prc,"showCategories") AND prc.showCategories.recordCount GT 0>
                  <cfloop query="#prc.showCategories#">
                    <tr scope="row" id="row-#id#">
                        <td>#id#</td>
                        <td>#categoryName#</td>
                        <td>
                            <cfif #status# EQ 1>
                                Active
                            <cfelse>
                                Inactive
                            </cfif>
                        </td>
                        <td>
                           <cfif #featured# EQ 1>
                               Featured
                            <cfelse>
                               Not-featured
                            </cfif>
                        </td>

                        <!--- Edit & Delete Icons --->
                        <td class="">
                            <a class="text-dark" href="#event.buildLink('admin:templateCategories.toUpdateCategory')#?editId=#id#">
                                <i class="fa-solid fa-pen editIcon" style="font-size:14px;"
                                data-bs-toggle="modal" data-bs-target="##editModal" data-id="#id#"></i>
                            </a>
                            <i class="fa-solid text-dark fa-trash px-1 deleteIcon"
                            style="font-size:14px;" data-bs-toggle="modal"
                            data-bs-target="##deleteModal" data-id="#id#"></i>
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
    <cfif StructKeyExists(prc, "showEditData")>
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
                    <h5 class="modal-title" id="exampleModalLabel">Edit Category</h5>
                    <button type="button" class="btn-close mx-3" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>

                <!---Edit form --->
                <div class="modal-body col-12 col-lg-12 col-xl-12 text-dark">
                  <div class="p-1">
                    <!--- Form starts --->
                    <form method="post" action="#event.buildLink('admin:templateCategories.updateCategory')#" id="editCategoryForm">

                        <input type="hidden" id="id" name="id" value="#prc.showEditData.id#"/>

                        <!--- Category name --->
                        <div class="row">
                          <div class="col-md-12 mb-4">
                            <div data-mdb-input-init class="form-outline">
                              <label class="form-label fw-semibold" for="categoryName">Category Name*</label>
                              <input type="text" id="categoryName" name="categoryName" class="form-control" placeholder="Enter the name of your template category" value="#prc.showEditData.categoryName#"/>
                            </div>
                          </div>
                        </div>

                        <!--- Status and Featured --->
                        <div class="row d-flex gap-3 justify-content-between">

                          <!--- Featured --->
                          <div class="col-md-5">
                            <div class="mb-2">
                              <label class="col-form-label mr-3 fw-semibold">Featured* :</label><br />
                              <cfif prc.showEditData.featured EQ 1>
                                 <input type="radio" class="mx-2 cursor" id="active" name="featured" value="1" checked > Active
                                 <input type="radio" class="mx-2 cursor" id="inactive" name="featured" value="0" > Inactive
                               <cfelse>
                                  <input type="radio" class="mx-2 cursor" id="active" name="featured" value="1" > Active
                                  <input type="radio" class="mx-2 cursor" id="inactive" name="featured" value="0" checked > Inactive
                               </cfif>
                            </div>
                          </div>

                          <!--- Status --->
                          <div class="col-md-5">
                            <div class="mb-2">
                              <label class="col-form-label mr-3 fw-semibold">Status* :</label><br />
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

                        <!--- Submit button --->
                        <div class="modal-footer mt-4 pt-2" style="padding-bottom: 0px;">
                          <button type="button" class="mx-1 btn btn-secondary" data-bs-dismiss="modal">Close</button>
                          <button type="submit" id="editModalBtn" class="btn text-light" style="background-color:##4B3FA0">Edit categories</button>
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
    new DataTable('##categoryTable', { 
       responsive: true,
       paging: true,
       searching: true,
       ordering: true,
       pageLength: 7,
        language: {
          emptyTable: "No categories created yet" 
        }
    });

    // validate edit category form
    $("##editCategoryForm").validate({
      rules: {
        categoryName: { required: true }
      },
      messages: {
        categoryName: { required: "Name can't be empty" }
      }
    });

    // Deleting contact record----------------
    $(document).on("click", ".deleteIcon", function () {
        let id = $(this).data("id");
        $("##ModalDeleteBtn").data("id", id);
    });

    $('##ModalDeleteBtn').click(function () {
        const deleteURL = "#event.buildLink('admin:templateCategories.deleteCategory')#";
        let id = parseInt($(this).data("id"));
        window.location.href = deleteURL + "?delId=" + id;
    });
  });
</script>

</cfoutput>

