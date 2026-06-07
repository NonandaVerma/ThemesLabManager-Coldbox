<cfoutput>

  <!--- Cb message box--->
   <div id="cbPopup" class="position-fixed top-0 mt-5 fw-semibold p-3" style="right:0px; z-index: 9999;">
      <p class="fs-3 p-3"> #cbMessageBox().renderIt()#</p>
   </div>

 <!-- Intro Section -->
<section class="container-fluid my-5 py-5 banner d-flex flex-column justify-content-center align-items-center">
  <div class="row align-items-center justify-content-between mx-5">
    
    <!-- Text Content -->
    <aside class="col-lg-6 col-md-12 text-center text-lg-start mb-4 mb-lg-0">
      <h1 class="fw-bold text-uppercase bannerHeading">
        Create pixel perfect templates in minutes
      </h1>
      <p class="py-3">
        Lorem ipsum, dolor sit amet consectetur adipisicing elit. Dolor, necessitatibus assumenda earum tempore voluptatum et natus cupiditate vel illum recusandae fuga vitae nihil itaque officia facere non odit saepe aspernatur est illo commodi, quas praesentium quibusdam! Itaque esse autem incidunt.
      </p>
      
      <a href="#event.buildLink('templates/index')#">
        <button class="btn text-light px-4 py-2 expTemplatesBtn">
           Explore all templates
        </button>
      </a>
    </aside>
    
    <!-- Image Content -->
    <aside class="col-lg-6 col-md-12 d-flex justify-content-center">
      <img src="includes/images/bannerCover.png" alt="cover" class="img-fluid p-3 bg-light rounded-circle">
    </aside>
    
  </div>
</section>


<!-- Section with carousel -->
<section class="d-flex flex-column align-items-center container-fluid   py-5">
  <h1 class="fs-2 fs-md-1 text-center fw-bold px-3" style="color:##4f4a68">
    1,500+ fully customizable templates
  </h1>
  <p class="fs-5 fs-md-4 py-3 px-3 px-md-5 text-center text-secondary">
    Our library is packed with over 1,500 UI templates for mobile, web, and websites. <br />
    Choose from a massive selection of components and styles to quickly build beautiful, functional interfaces.
  </p>

  <!-- Carousel -->
  <div class="my-3 w-100 px-3 px-md-5">
    <div id="carouselExampleSlidesOnly" class="carousel slide" data-bs-ride="carousel">
      <div class="carousel-inner rounded shadow-sm">
        <div class="carousel-item active">
          <img src="includes/images/slider1.webp" class="d-block w-100 img-fluid"
            alt="image" style="max-height:400px; object-fit:cover;">
        </div>
        <div class="carousel-item">
          <img src="includes/images/slider2.webp" class="d-block w-100 img-fluid"
            alt="image" style="max-height:400px; object-fit:cover;">
        </div>
        <div class="carousel-item">
          <img src="includes/images/slider3.webp" class="d-block w-100 img-fluid"
            alt="image" style="max-height:400px; object-fit:cover;">
        </div>
        <div class="carousel-item">
          <img src="includes/images/slider4.webp" class="d-block w-100 img-fluid"
            alt="image" style="max-height:400px; object-fit:cover;">
        </div>
        <div class="carousel-item">
          <img src="includes/images/slider5.webp" class="d-block w-100 img-fluid"
            alt="image" style="max-height:400px; object-fit:cover;">
        </div>
      </div>
    </div>
  </div>

    <a href="#event.buildLink('register/index')#">
     <button class="btn text-light px-4 px-md-5 py-2 my-3 text-uppercase rounded-pill" style="background-color:##4B3FA0">
        Start creating now
      </button>
    </a>
</section>

<!-- Hero section -->
<section style="min-height: 70vh; background-image: url(https://images.unsplash.com/photo-1551434678-e076c223a692?ixlib=rb-1.2.1&ixid=eyJhcHBfaWQiOjEyMDd9&auto=format&fit=crop&w=2850&q=80); background-size: cover; background-position: center;" class="position-relative w-100">
  <div class="position-absolute text-white d-flex flex-column align-items-start justify-content-center"
    style="top: 0; right: 0; bottom: 0; left: 0; background-color: rgba(0,0,0,.7);">
    <div class="container">
      <div class="col-lg-6 col-md-8 col-12">
        <span style="color: ##bbb;" class="text-uppercase small">Design. Customize. Launch.</span>
        <h1 class="mb-3 mt-2 fw-bold fs-3 fs-md-2 fs-lg-1">
          From wireframe to polished UI -design themes faster than ever.
        </h1>
        <p style="color: ##bbb;" class="fs-6 fs-md-5">
          Lorem ipsum dolor sit, amet consectetur adipisicing elit. Voluptatem eos ea, cum quae facilis optio impedit
          tempora aliquam at eveniet?
        </p>
      </div>
    </div>
  </div>
</section>

<!-- Customize Section -->
<section class="customBg my-5 py-5 position-relative overflow-hidden">
  <div class="container text-center position-relative z-3 ">
    <h3 class="fw-bold fs-1 py-3">Customize theme with ease</h3>
    <p class="fs-5 text-secondary py-2 px-3">
      ThemesLab Manager offers four convenient ways to create themes: from URLs, images, text, 
      or directly from our templates. Elevate your design with our curated library of customizable themes. 
      Craft sophisticated user interfaces that perfectly align with your vision and requirements.
    </p>
    <a href="#event.buildLink('templates/index')#">
      <button class="btn text-light px-4 py-2 mb-3" style="background-color:##4B3FA0;">
        Explore all templates
      </button>
    </a>
  </div>

  <!-- Decorative Background Images 
  <img src="includes/images/ic.png" 
       alt="decorative" 
       class="bg-img position-absolute translate-middle-y" style="top:20% ; left:4%">

  <img src="includes/images/ic2.png" 
       alt="decorative" 
       class="bg-img position-absolute  translate-middle-y" style="top:79%; right:3%">-->
</section>

<!-- FAQ Section -->
<section class="my-3 p-3">
  <h3 class="fs-3 fs-md-2 text-center fw-semibold px-2" style="color:##4f4a68">
    Frequently Asked Questions about UI templates
  </h3>

  <div class="container p-3 my-4">
    <div class="accordion" id="accordionExample">

      <div class="accordion-item">
        <h2 class="accordion-header">
          <button class="accordion-button" type="button" data-bs-toggle="collapse" data-bs-target="##collapseOne"
            aria-expanded="true" aria-controls="collapseOne" style="color:##4B3FA0">
            What types of UI templates does ThemesLab-Manager offer?
          </button>
        </h2>
        <div id="collapseOne" class="accordion-collapse collapse show" data-bs-parent="##accordionExample">
          <div class="accordion-body" style="color:##4B3FA0">
            ThemesLab-Manager provides a wide range of UI templates suitable for any platform or purpose, featuring design
            templates, themes, smart components, UI presets, and icons.
          </div>
        </div>
      </div>

      <div class="accordion-item">
        <h2 class="accordion-header">
          <button class="accordion-button collapsed" type="button" data-bs-toggle="collapse"
            data-bs-target="##collapseTwo" aria-expanded="false" aria-controls="collapseTwo">
            How customizable are ThemesLab-Manager's UI templates?
          </button>
        </h2>
        <div id="collapseTwo" class="accordion-collapse collapse" data-bs-parent="##accordionExample">
          <div class="accordion-body">
            Our UI templates are fully customizable. You can easily tweak all the elements.
          </div>
        </div>
      </div>

      <div class="accordion-item">
        <h2 class="accordion-header">
          <button class="accordion-button collapsed" type="button" data-bs-toggle="collapse"
            data-bs-target="##collapseThree" aria-expanded="false" aria-controls="collapseThree">
            Can I preview how my UI design will look on different devices?
          </button>
        </h2>
        <div id="collapseThree" class="accordion-collapse collapse" data-bs-parent="##accordionExample">
          <div class="accordion-body">
            With our prototype mode, you can check your UI design on different devices and screen sizes.
          </div>
        </div>
      </div>

    </div>
  </div>
</section>

</cfoutput>

<script>
$(document).ready(function(){
  // cbmessage box
  const $popup = $("#cbPopup");
  if ($popup.length > 0 && $popup.text().trim() !== "") {
    $popup.animate({ right: "0px" }, 800); 
    setTimeout(function () {
      $popup.fadeOut(800);
    }, 3000);
  };

});


</script>