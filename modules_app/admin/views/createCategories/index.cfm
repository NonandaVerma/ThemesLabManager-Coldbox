<cfoutput>
  <!--- CB message box --->
  <div id="cbPopup" class="position-fixed top-10 mt-4 fw-semibold" style=" right:-500px; z-index: 9999;">
      #cbMessageBox().renderIt()#
  </div>

  <!--- Create template dashboard --->
  <div class="container-fluid d-flex justify-content-center my-4 ">
    <section class="p-5 rounded-2 text-light w-100" style="background-color:##4B3FA0; max-width: 800px;">
      
      <!-- Heading -->
      <div class="mb-3 pb-3 px-4 d-flex justify-content-center align-items-center gap-3">
        <i class="fa-solid fa-circle-plus text-light fs-2"></i> 
        <h4 class="text-capitalize fw-bold fs-2">Create categories :</h4>
      </div>

      <!-- Card -->
      <div class="card shadow-2-strong card-registration text-dark" style="border-radius: 10px;">
        <div class="card-body p-3 p-md-4">
          
          <!--- Form starts --->
          <form method="post" action="#event.buildLink('admin:createCategories.addCategory')#" id="createCategoryForm">

            <input type="hidden" id="id" name="id" value="-1">

            <!--- Category name --->
            <div class="row">
              <div class="col-md-12 mb-4">
                <div data-mdb-input-init class="form-outline">
                  <label class="form-label fw-semibold" for="categoryName">Category Name*</label>
                  <input type="text" id="categoryName" name="categoryName" class="form-control" placeholder="Enter the name of your template category"/>
                </div>
              </div>
            </div>

            <!--- Status and Featured --->
            <div class="row d-flex gap-3 justify-content-between">

              <!--- Featured --->
              <div class="col-md-5">
                <div class="mb-2">
                  <label class="col-form-label mr-3 fw-semibold">Featured* :</label><br />
                  <input type="radio" class="mx-2 cursor" name="featured" value="1"> Active
                  <input type="radio" class="mx-2 cursor" name="featured" value="0"> Inactive
                  <div id="featuredError"></div>
                </div>
              </div>

              <!--- Status --->
              <div class="col-md-5">
                <div class="mb-2">
                  <label class="col-form-label mr-3 fw-semibold">Status* :</label><br />
                  <input type="radio" class="mx-2 cursor" name="status" value="1"> Active
                  <input type="radio" class="mx-2 cursor" name="status" value="0"> Inactive
                  <div id="statusError"></div>
                </div>
              </div>
            </div>

            <!--- Submit button --->
            <div class="mt-4 pt-2 text-center">
              <button type="submit" class="btn text-light" style="background-color:##4B3FA0">Create categories</button>
            </div>
          </form>

        </div>
      </div>
    </section>
  </div>

<script>
$(document).ready(function(){

  $("##createCategoryForm").validate({
    rules: {
      categoryName: { required: true },
      featured: { required: true },
      status: { required: true }
    },
    messages: {
      categoryName: { required: "Name can't be empty" },
      featured: { required: "Please select Featured option" },
      status: { required: "Please select Status option" }
    },
    errorPlacement: function(error, element) {
      if (element.attr("name") == "featured") {
        error.appendTo("##featuredError");
      } else if (element.attr("name") == "status") {
        error.appendTo("##statusError");
      } else {
        error.insertAfter(element);
      }
    }
  });

  // cb message box
  const $cbPopupMessage = $("##cbPopup");
  if ($cbPopupMessage.length > 0 && $cbPopupMessage.text().trim() !== "") {
    $cbPopupMessage.animate({ right: "0px" }, 800); 
    setTimeout(function () {
      $cbPopupMessage.fadeOut(1000);
    }, 3000);
  }
});
</script>

</cfoutput>
