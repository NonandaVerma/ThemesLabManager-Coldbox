<cfoutput>
    <!---Cb message box --->
    <div id="cbPopup" class="position-fixed top-30 mt-5 fw-semibold" style="right:-500px; z-index: 9999;">
       #cbMessageBox().renderIt()#
     </div>

   <!--- Login form --->
   <section class="my-5 py-3 container ">
     <div class="row mt-5 d-flex justify-content-between text-dark text-light">
      
       <aside class="p-3 col-lg-6 rounded-4 text-light" style="background-color:##4B3FA0"> 
          <div class="my-5">
              <p class="text-center  fs-3 text-uppercase fw-bold"> Log in </p>
               <p class="text-center">One login away from crafting something extraordinary.</p>
          </div>

          <form class="mx-5 my-3" method="post" id="loginForm" action="#event.buildLink('login.loginUser')#">
          
                  <div class="d-flex flex-row align-items-start mb-4">
                    <i class="fas fa-envelope fa-lg  mt-3 me-3 fa-fw "></i>
                    <div data-mdb-input-init class="form-outline flex-fill mb-0">
                       <label class="form-label" for="email"> Email*</label><br/>
                      <input type="email" id="email" name="email" class="form-control" value="#prc.email ?: ''#" placeholder="Enter your email"/>
                    </div>
                  </div>

                  <div class="d-flex flex-row align-items-start mb-4">
                    <i class="fas fa-lock fa-lg  mt-3 me-3 fa-fw "></i>
                    <div data-mdb-input-init class="form-outline flex-fill mb-0">
                      <label class="form-label" for="password">Password*</label><br/>
                      <input type="password" id="password" name="password" class="form-control" placeholder="Enter your password"/>
                    </div>
                  </div>

                  <button type="submit" data-mdb-button-init data-mdb-ripple-init class="btn btn-light mx-5 px-4">Login</button>
                </form>
         </aside>

        <aside class="d-flex align-items-center p-3 col-lg-6"> 
            <img src="includes/images/login.jpg" alt="image" class="img-fluid">
        </aside>
    </div>
   </section>

</cfoutput>

<script>
$(document).ready(function(){

  $("#loginForm").validate({
      rules: {
        email: {
          required: true,
        },
        password: {
          required: true,
        }
      },
      messages: {
        email: {
            required: "Email can't be empty"
        },
        password: {
            required: "Password can't be empty",
        }
      }
  });
  
  // Cb message box ---
  const $cbPopupMessage = $("#cbPopup");
   if ($cbPopupMessage.length > 0 && $cbPopupMessage.text().trim() !== "") {
  
    $cbPopupMessage.animate({ right: "0px" }, 1000); 
    setTimeout(function () {
      $cbPopupMessage.fadeOut(1300);
    }, 3000);
  }

});

</script>