<cfoutput>

    <!---Cb message box --->
    <div id="cbPopup" class="position-fixed top-30 mt-5 fw-semibold" style="right:-500px; z-index: 9999;">
       #cbMessageBox().renderIt()#
    </div>

<!-- Intro Section -->
<section class="container-fluid my-5 py-5 tempbanner d-flex flex-column justify-content-center align-items-center">
  <div class="row align-items-center justify-content-between mx-5">
    <!-- Text Content -->
    <aside class="col-lg-6 col-md-12 text-center text-lg-start mb-4 mb-lg-0">
      <h1 class="fw-bold text-uppercase bannerHeading">
        ThemesLab Design Templates
      </h1>
      <p class="py-4">
       Speed up your product design process with over 1,500 design templates from Visily. No matter what industry you're in or screen size you're working with, we've got you covered!
      </p>
    </aside>
    
    <!-- Image Content -->
    <aside class="col-lg-6 col-md-12 d-flex justify-content-center">
      <img src="includes/images/wireframe.png" alt="cover" class="img-fluid p-3 bg-light rounded-circle">
    </aside>
  </div>
</section>

<!--- Templates section --->
<section class="my-5 container-fluid">
   <h1 class="text-center text-uppercase fw-bold py-5">featured Templates from Creator's like you</h1>
   
    <div class="row g-4 px-5 mb-5">
       <cfif StructKeyExists(prc, "templatesList")>
           <cfloop query="#prc.templatesList#">
              <!-- Card Item -->
              <div class="col-lg-4 col-md-6 col-sm-12 my-4">
                <div class="template-card position-relative overflow-hidden rounded-3 shadow-sm">
        
                  <!-- Thumbnail -->
                  <img src="#thumbnail#" alt="template" class="img-fluid rounded-3">

                  <!-- Overlay with Buttons -->
                   <div class="overlay d-flex flex-column justify-content-center align-items-center gap-3">
                    <p class="px-5 text-light text-center">#description#</p>
                    <a target="_blank" href="#event.buildLink('BaseHandler.previewTheme')#?theme=#themeName#&path=#folderPath#">
                      <button class="btn btn-light fw-semibold px-4 py-2">Preview</button>
                    </a>
                    
                  </div>
                </div>

                <!-- Template Name -->
                <div class="text-left py-3">
                  <p class="mb-0 fw-semibold fs-3">#themeName#</p>
                </div>
              </div>
           </cfloop>

         <cfelse>
            <!-- Card Item 1 -->
              <div class="col-lg-4 col-md-6 col-sm-12 my-4">
                <div class="template-card position-relative overflow-hidden rounded-3 shadow-sm">
        
                  <!-- Thumbnail -->
                  <img src="includes/images/health.png" alt="template" class="img-fluid rounded-3">

                  <!-- Overlay with Buttons -->
                   <div class="overlay d-flex flex-column justify-content-center align-items-center gap-3">
                    <p class="px-5 text-light text-center">
                      A clean and professional Health Website Template designed for hospitals, clinics, doctors, and healthcare services. It includes sections for services, doctor profiles, appointment booking, patient testimonials, health blogs, and contact forms. With a user-friendly and mobile-responsive design, it helps build trust and provides patients with easy access to medical information and support.
                    </p>
                  </div>
                </div>

                <!-- Template Name -->
                <div class="text-left py-3">
                  <p class="mb-0 fw-semibold fs-3">Health Tracker</p>
                </div>
              </div>  

              <!-- Card Item 2-->
              <div class="col-lg-4 col-md-6 col-sm-12 my-4">
                <div class="template-card position-relative overflow-hidden rounded-3 shadow-sm">
        
                  <!-- Thumbnail -->
                  <img src="includes/images/Real-Estate.png" alt="template" class="img-fluid rounded-3">

                  <!-- Overlay with Buttons -->
                   <div class="overlay d-flex flex-column justify-content-center align-items-center gap-3">
                    <p class="px-5 text-light text-center">
                      A modern and responsive Real Estate Website Template designed to showcase property listings, highlight featured homes, and connect buyers with agents. It includes sections for property details, image galleries, search and filter options, agent profiles, contact forms, and interactive maps.
                    </p>
                  </div>
                </div>

                <!-- Template Name -->
                <div class="text-left py-3">
                  <p class="mb-0 fw-semibold fs-3">Real Estate</p>
                </div>
              </div> 

              <!-- Card Item 3-->
              <div class="col-lg-4 col-md-6 col-sm-12 my-4">
                <div class="template-card position-relative overflow-hidden rounded-3 shadow-sm">
        
                  <!-- Thumbnail -->
                  <img src="includes/images/foodDelivery.png" alt="template" class="img-fluid rounded-3">

                  <!-- Overlay with Buttons -->
                   <div class="overlay d-flex flex-column justify-content-center align-items-center gap-3">
                    <p class="px-5 text-light text-center">
                      A sleek and responsive Food Delivery Website Template built to showcase restaurants, menus, and online ordering. It features sections for browsing dishes, adding items to the cart, tracking orders, customer reviews, and secure checkout.
                    </p>
                  </div>
                </div>

                <!-- Template Name -->
                <div class="text-left py-3">
                  <p class="mb-0 fw-semibold fs-3">Food Delivery</p>
                </div>
              </div> 
       </cfif>
    </div>
 
</section>
</cfoutput>

<script>
$(document).ready(function(){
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