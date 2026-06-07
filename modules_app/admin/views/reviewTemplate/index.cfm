<cfoutput>
    <!---cb message box--->
    <div id="cbpop" class="position-fixed top-30 mt-4 fw-semibold" style="right:-500px; z-index: 9999;">
        #cbMessageBox().renderIt()#
    </div>

<section class="m-4 py-2 rounded-2 text-light" style="background-color: ##DEE2F3;">
  <div class="py-3 px-4">
    <h4 class="text-capitalize fw-semibold text-dark">
      Template :- #prc.templateData.themeName#
    </h4>
  </div>

 
  <div class="mt-3 mb-5 mx-4 rounded-3">      
    <div class="col-12 col-lg-12 col-xl-12 text-dark">

    <!--- Form starts --->
    <form method="post" action="#event.buildLink('admin:reviewTemplate.assignStatus')#?templateId=#prc.templateData.id#" id="reviewTemplateForm" enctype="multipart/form-data">

     <input type="hidden" id="PkNotif_Id " name="PkNotif_Id" value=-1>
     
      <div class="card-body p-3 p-md-4 rounded-3 text-light" style="background-color:##4B3FA0">
          <!--- Theme name and Description--->
          <div class="row d-flex gap-3 justify-content-between">
              <div class="col-md-6 mb-4">
                  <div data-mdb-input-init class="form-outline">
                      <label class="form-label fw-semibold" for="themeName">Theme Name</label>
                      <input type="text" id="themeName" name="themeName" class="form-control" value="#prc.templateData.themeName#"/>
                  </div>
              </div>

              <div class="col-md-5 mb-4 d-flex align-items-center">
                  <div data-mdb-input-init class="form-outline  w-100">
                      <label class="form-label fw-semibold" for="description">Description</label>
                      <textarea class="form-control" id="description" name="description">#prc.templateData.description#</textarea>
                  </div>
              </div>
          </div>

          <!--- Category and Slug--->
          <div class="row d-flex gap-3 justify-content-between">
              <div class="col-md-6 mb-4">
                   <label for="category" class="col-form-label fw-semibold">Category:</label>
                  <input type="text" id="category" class="form-control" name="category" value="#prc.templateData.categoryName#">
              </div>

              <div class="col-md-5 mb-4">
                  <div data-mdb-input-init class="form-outline">
                      <label class="form-label fw-semibold" for="slug">Slug</label>
                      <input type="text" id="slug" name="slug" class="form-control" value="#prc.templateData.slug#"/>
                  </div>
              </div>
          </div>

          <!--- Version and Status--->
          <div class="row d-flex gap-3 justify-content-between">
              <div class="col-md-6 mb-4">
                  <label for="version" class="col-form-label fw-semibold">Version:</label>
                  <input type="text" id="version" class="form-control" name="version" value="#prc.templateData.version#">
              </div>

              <div class="col-md-5 ">
                  <div class="mb-2">
                      <label  class="col-form-label mr-3 fw-semibold">Status :</label>
                      <div class="bg-light text-dark p-3 rounded-3">
                          <cfif prc.templateData.status EQ 1>
                          <input type="radio" class="mx-2 cursor" id="active" name="status" value="1" checked>Active
                          <input type="radio" class="mx-2 cursor" id="inactive" name="status" value="0"> Inactive
                          <cfelse>
                          <input type="radio" class="mx-2 cursor" id="active" name="status" value="1">Active
                          <input type="radio" class="mx-2 cursor" id="inactive" name="status" value="0" checked> Inactive
                          </cfif>
                      </div>
                  </div>
              </div>
          </div>

          <!---Tags and Live preview--->
          <div class="row d-flex gap-3 justify-content-between">
              <div class="col-md-6 mb-4">
                  <div data-mdb-input-init class="form-outline">
                      <label class="form-label fw-semibold" for="tags">Tags : </label>
                      <textarea type="text" id="tags" name="tags" class="form-control">#prc.templateData.tags#</textarea>
                  </div>
              </div>

              <div class="col-md-5 d-flex align-items-center gap-3">
                  <label  class="col-form-label mr-3 fw-semibold">Live Preview :</label>
                  <a class="text-light" target="_blank" href="#event.buildLink('BaseHandler.previewTheme')#?theme=#prc.templateData.themeName#&path=#prc.templateData.folderPath#">
                          <i class="fa-solid fa-eye fs-1"></i>
                  </a>
              </div>
          </div>

          <!--- Folder and thumbnail upload and user details--->
          <div class="row d-flex gap-3 justify-content-between">
              <div class="col-md-5">
                  <!---Image preview dynamic--->
                  <div class="mt-3">
                      <label for="thumbnail" class="col-form-label fw-semibold">Thumbnail:</label><br/>
                      <img src="#prc.templateData.thumbnail#" class="img-fluid" alt="Preview" width="300" height="300">
                  </div>
              </div>
              <div class="col-md-5">
                  <div>
                      <label for="userName" class="col-form-label fw-bold py-3 fs-3">Template by : </label>
                      <input type="hidden" id="userId" name="userId" value="#prc.templateData.userId#">
                      <div class="rounded-3 ">
                        <p class="mb-1"><span class="fw-semibold text-light">User Name:</p>
                        <input type="text" id="userName" name="userName" class="form-control" value="#prc.templateData.userName#">
                      </div>
                  </div>

                   <div class="mt-3">
                      <label class="form-label fw-semibold" for="userEmail">User Email :</label>
                      <input type="text" id="userEmail" name="userEmail" class="form-control" value="#prc.templateData.userEmail#">
                  </div>

                  <div class="mt-3">
                      <label class="form-label fw-semibold" for="created_at">Created at :</label>
                      <input type="text" id="created_at" name="created_at" class="form-control" value="#dateFormat(#prc.templateData.created_at#, "dd-mm-yy")#">
                  </div>
              </div>
          </div> 
      </div>

      <!--- Submit button --->
      <div class="row d-flex justify-content-between mt-3 mb-4 mx-2 bg-light p-4">
         <button type="button" class="col-3 btn text-light fs-5 rounded-2 py-3 fw-semibold btn-success" id="approveTemplate" data-bs-toggle="modal" data-bs-target="##exampleModal" data-bs-whatever="@mdo" >Approve template</button>

         <button type="button" class="col-3 btn text-light fs-5 rounded-2 py-3 fw-semibold btn-danger" id="rejectTemplate" data-bs-toggle="modal" data-bs-target="##exampleModal" data-bs-whatever="@mdo">Reject template</button>
      </div>

      <!---Correction modal--->
       <div class="modal fade" id="exampleModal" tabindex="-1" aria-labelledby="exampleModalLabel" aria-hidden="true">
          <div class="modal-dialog">
            <div class="modal-content">
              <div class="modal-header">
                <h1 class="modal-title fs-5" id="exampleModalLabel">Template Approval</h1>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
              </div>
              <div class="modal-body">
                  <div class="mb-3">
                    <label for="notification" class="col-form-label">Message:</label>
                    <textarea class="form-control" name="notification" id="notification" placeholder="Enter the reason behind rejection"></textarea>
                    <input type="hidden" id="labStatus" name="labStatus" value="">
                  </div>
              </div>
              <div class="modal-footer">
                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Close</button>
                <button type="submit" class="btn btn-primary" id="submit">Send message</button>
              </div>
            </div>
          </div>
      </div>
      
    </form>
      
    </div>
  </div>

</section>
</cfoutput>

<script>
$(document).ready(function(){

    //  When validation failed
    const $popup = $("#cbpop");
    if ($popup.length > 0 && $popup.text().trim() !== "") {
  
      $popup.animate({ right: "0px" }, 1500); 
      setTimeout(function () {
        $popup.fadeOut(3000);
      }, 5000);
    };

  // Custom color on radio btn
  $("input[type='radio']").css({
        "accent-color": "#4B3FA0",
        "opacity": "1"
   });

  // Disable all inputs and textareas and radios so not editable
  $("input, #description, #tags").prop("readonly", true);
  $("input[type='radio']").on("click", function(e) {
        e.preventDefault(); 
   });

   var approveBtn = $("#approveTemplate");
   var rejectBtn = $("#rejectTemplate");
   var notificationBox = $("#notification");

   approveBtn.on("click",function(){
      notificationBox.val("Your template has been approved");
      notificationBox.prop("readonly",true);
      $("#labStatus").val(1);

   });

  rejectBtn.on("click",function(){
      notificationBox.val("");
      notificationBox.prop("readonly",false);
      $("#labStatus").val(2);
   });

   $("#reviewTemplateForm").validate({
      rules: {
        notification: {
          required: true,
        }
      },
      messages: {
        notification: {
            required: "Please enter a rejection reason"
        }
      }
  });

});
</script>
