<cfoutput> 

    <!---Cb message box --->
    <div id="cbPopup" class="position-fixed top-30 mt-5 fw-semibold" style="right:-500px; z-index: 9999;">
       #cbMessageBox().renderIt()#
    </div>

   <section class="d-flex justify-content-center align-items-center">
      <div class="text-light p-4 rounded-3 m-5" style="background-color:##4B3FA0">
        <!---Logo --->
        <div class="d-flex justify-content-center align-items-center gap-4">
          <img src="/modules_app/admin/includes/images/logo.png" alt="logo" width="100" height="100">
          <h1 class="fw-bold">ThemesLabManager <br/> -LabAdmin</h1>
        </div>

        <!--- Form Section--->
        <div class="bg-white text-dark mx-3 mt-5 p-3 rounded-3">

            <form class="" method="post" id="loginForm" action="#event.buildLink('admin:loginAdmin.doLogin')#">
          
                <div data-mdb-input-init class="form-outline flex-fill mb-4">
                  <i class="fas fa-envelope fa-lg mt-3 fa-fw purple"></i>
                  <label class="form-label" for="email" class="purple"> Email*</label><br/>
                  <input type="email" id="email" name="email" class="form-control" placeholder="Enter your email"/>
                </div>
             
                <div data-mdb-input-init class="form-outline flex-fill mb-4">
                    <i class="fas fa-lock fa-lg  mt-3  fa-fw purple"></i>
                    <label class="form-label" for="password" class="purple">Password*</label><br/>
                    <input type="password" id="password" name="password" class="form-control" placeholder="Enter your password"/>
                </div>
            
              <button type="submit" style="background-color:##4B3FA0" data-mdb-button-init data-mdb-ripple-init class="btn text-light  px-4">Login</button>
            </form>
        </div>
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
  
//   Cb message box ---
   const $cbPopupMessage = $("#cbPopup");
   if ($cbPopupMessage.length > 0 && $cbPopupMessage.text().trim() !== "") {
  
    $cbPopupMessage.animate({ right: "0px" }, 1000); 
    setTimeout(function () {
      $cbPopupMessage.fadeOut(1300);
    }, 3000);
  }

});

</script>