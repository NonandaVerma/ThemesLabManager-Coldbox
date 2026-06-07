<cfoutput>
  <!--- CB message box if Email already exists--->
  <div id="cbPopup" class="position-fixed top-20 mt-4 fw-semibold" style="right:-500px; z-index: 9999;">
      #cbMessageBox().renderIt()#
  </div>

  <section class="container my-5 py-5 ">
    <div class="row mt-5 d-flex justify-content-between text-dark  text-light">
       <aside class="d-flex align-items-center p-3 col-lg-6"> 
          <img src="includes/images/register.png" alt="image" class="img-fluid">
       </aside>
       <aside class="p-3 col-lg-6 rounded-4 text-light" style="background-color:##4B3FA0"> 
          <div class="my-5">
              <p class="text-center fs-5 fw-bold">Create. Customize. Inspire.</p>
              <p class="text-center"> Register for free and start building templates today!</p>
          </div>

          <form class="mx-5 my-3" method="post" id="registrationForm" action="#event.buildLink('register.registerUser')#">
            <input type="hidden" id="id" name="id" value=-1>

                  <div class="d-flex flex-row align-items-start mb-4">
                    <i class="fas fa-user fa-lg mt-3 me-3 fa-fw "></i>
                    <div data-mdb-input-init class="form-outline flex-fill mb-0">
                      <label class="form-label" for="name">Name*</label> <br/>
                      <input type="text" id="name" name="name" class="form-control" placeholder="Enter you name"/>
                    </div>
                  </div>

                  <div class="d-flex flex-row align-items-start mb-4">
                    <i class="fas fa-envelope fa-lg  mt-3 me-3 fa-fw "></i>
                    <div data-mdb-input-init class="form-outline flex-fill mb-0">
                      <label class="form-label" for="email"> Email*</label><br/>
                      <input type="email" id="email" name="email" class="form-control"  placeholder="Enter you email address"/>
                    </div>
                  </div>

                  <div class="d-flex flex-row align-items-start mb-4">
                    <i class="fas fa-lock fa-lg  mt-3 me-3 fa-fw "></i>
                    <div data-mdb-input-init class="form-outline flex-fill mb-0">
                      <label class="form-label" for="password">Password*</label><br/>
                      <input type="password" id="password" name="password" class="form-control" placeholder="Enter password"/>
                    </div>
                  </div>

                  <div class="d-flex flex-row align-items-start mb-4">
                    <i class="fas fa-key fa-lg  mt-3 me-3 fa-fw "></i>
                    <div data-mdb-input-init class="form-outline flex-fill mb-0">
                      <label class="form-label" for="confirmPass">Confirm Password*</label><br/>
                      <input type="password" id="confirmPass" name="confirmPass" class="form-control" placeholder="Re-enter your password"/>
                    </div>
                  </div>

                  <button type="submit" data-mdb-button-init data-mdb-ripple-init class="btn btn-light mt-2 mx-5 px-4">Sign Up</button>
                </form>
       </aside>
    </div>
  </section>

</cfoutput>

<script>
$(document).ready(function(){
  
  // cb message box
  const $popup = $("#cbPopup");
  if ($popup.length > 0 && $popup.text().trim() !== "") {
    $popup.animate({ right: "0px" }, 800); 
    setTimeout(function () {
      $popup.fadeOut(1300);
    }, 3000);
  };

  $.validator.addMethod("lettersonly", function (value, element) {
    return this.optional(element) || /^[a-zA-Z\s]+$/.test(value);
  }, "Only letters and spaces are allowed.");

  $("#registrationForm").validate({
    rules: {
            name: {
                required: true,
                lettersonly: true
            },
            email: {
                required: true,
            },
            password: {
                required: true,
                minlength: 3,
                maxlength: 10
            },
            confirmPass: {
                required: true,
                equalTo: "#password"
            }
        },
        messages: {
            name: {
                required: "Name can't be empty",
                lettersonly: "No special characters or symbol allowed"
            },
            email: {
                required: "Email can't be empty"
            },
            password: {
                required: "Password can't be empty",
                minlength: "Password must be atleast 3 characters long",
                maxlength: "Password shouldn't exceed 10 characters length"
            },
            confirmPass: {
                required: "Please confirm your password",
                equalTo: "Passwords do not match"
            }
          }
  });

});


</script>
