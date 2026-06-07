<cfoutput>
<!doctype html>
<html lang="en">
<head>
	<!--- Metatags --->
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">

	<!---Base URL --->
	<base href="#event.getHTMLBaseURL()#" />

	<!--- Linking custom css --->
	<link rel="stylesheet" href="/includes/css/style.css">

	<!---CSS- Bootstrap  - Alpine.js font awesome--->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-rbsA2VBKQhggwzxH7pPCaAqO46MgnOM80zW1RWuH61DGLwZJEdK2Kadq2F9CUG65" crossorigin="anonymous">

	  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/7.0.0/css/all.min.css" integrity="sha512-DxV+EoADOkOygM4IR9yXP8Sb2qwgidEmeqAEmDKIOfPRQZOWbXCzLC6vjbZyy0vPisbH2SyW27+ddLVCN+OMzQ==" crossorigin="anonymous" referrerpolicy="no-referrer" />

    <!--- jQuery cdn --->
    <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.7.1/jquery.min.js"></script>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/jquery-validate/1.19.5/jquery.validate.min.js"></script>

	<!--- Title --->
	<title>ThemesLab-Manager</title>
</head>
<!--- Head ends--->

<body data-spy="scroll" data-target=".navbar" data-offset="50" class="d-flex flex-column">
<!---Top NavBar --->
<header>
<nav class="navbar navbar-expand-lg fixed-top px-4 text-light">
  <div class="container-fluid">
    <!-- Logo -->
    <a href="#event.buildLink('main/index')#" class="navbar-brand fw-bold fs-4 d-flex align-items-center">
      <img src="includes/images/logo.png" alt="logo" height="50" class="me-2 bg-light rounded-circle p-1">
      <span class="fs-3"> ThemesLab-Manager </span>
    </a>
    <!-- Toggler Button (for mobile) -->
    <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="##navbarMenu"
      aria-controls="navbarMenu" aria-expanded="false" aria-label="Toggle navigation">
      <span class="navbar-toggler-icon"></span>
    </button>
    <!-- Menu Options as per session-->
    <div class="collapse navbar-collapse justify-content-end" id="navbarMenu">
      <ul class="navbar-nav mb-2 mb-lg-0 ">
        
        <!--- Menu options --->

        <!--- Setting session variables --->
        <cfset SessionStorage = getInstance( "sessionStorage@cbStorages")>
        <cfset user = SessionStorage.get("user")>

          <li class="nav-item px-2">
              <a class="nav-link fw-semibold" href="#event.buildLink('main/index')#">
                 <i class="fa-solid fa-house"></i>
                 <span> Home </span>
              </a>
          </li>

          <li class="nav-item px-2">
              <a class="nav-link fw-semibold" href="#event.buildLink('templates/index')#">
                 <i class="fa-solid fa-wand-magic-sparkles"></i>
                 <span> Templates </span>
              </a>
          </li>
  
        <cfif isNull(user)>
             <li class="nav-item px-2">
                <a class="nav-link fw-semibold" href="#event.buildLink('register/index')#">
                   <i class="fa-solid fa-user"></i>
                  <span> Register </span>
                </a>
             </li>

             <li class="nav-item px-2">
               <a class="nav-link fw-semibold " href="#event.buildLink('login/index')#">
                 <i class="fa-solid fa-lock"></i>
                 <span> Login </span>
               </a>
             </li>      
             
          <cfelse>
             <li class="nav-item px-2">
               <a class="nav-link fw-semibold" href="#event.buildLink('user:userMain.index')#">
                 <i class="fa-solid fa-grip"></i>
                 <span> Dashboard </span>
               </a>
             </li>

             <li class="nav-item px-2">
               <a href="#event.buildLink('logout.index')#" class="nav-link fw-semibold">
                 <i class="fa-solid fa-right-from-bracket"></i> 
                 <span> Logout </span>
               </a>
             </li>
        </cfif>
      </ul>
    </div>
  </div>
</nav>
</header>

<!--Main View Container And Views-->
	<main class="flex-shrink-0">
		#view()#
	</main>

<!--Footer-->
<footer class="container-fluid ">
  <div class="row mx-2 p-3">

    <!-- Logo div -->
    <aside class="col-lg-5 col-md-4 col-12 pt-3">
       <div>
          <a href="#event.buildLink('main/index')#" class="text-light" style="text-decoration:none">
           <img src="includes/images/logo.png" alt="logo" class="img-fluid bg-light rounded-circle p-1" style="max-height: 60px;">
           <h4 class="fs-3 fw-bold mt-3">ThemesLab<br/>Manager</h4>
         </a>
       </div>

       <div class="mt-5 d-flex align-items-center">
          <h6 class="pe-3 pt-1">Follow Us :</h6>
          <ul class="d-flex gap-3 list-unstyled justify-content-start" style="margin-bottom: 0px;">
            <li class="fs-5"><i class="fab fa-youtube"></i></li>
            <li class="fs-5"><i class="fab fa-facebook-f"></i></li>
            <li class="fs-5"><i class="fab fa-twitter"></i></li>
          </ul>
        </div>


    </aside>

    <!-- Menu , Contact, Follow side -->
    <aside class="col-lg-7 col-md-4 col-12 pt-3 mt-4 mt-lg-0">
      <div class="row">

        <!-- Quick Links -->
        <div class="col-md-4 col-12 mb-4">
          <h3 class="fs-4 fw-bold mb-3 text-uppercase">Quick Links</h3>
          <ul class="list-unstyled">
            <li class="fw-semibold py-1">HOME</li>
            <li class="fw-semibold py-1">UI TEMPLATES</li>
            <li class="fw-semibold py-1">AI DESIGN</li>
            <li class="fw-semibold py-1">ABOUT</li>
            <li class="fw-semibold py-1">FAQ</li>
            <li class="fw-semibold py-1">HELP CENTRE</li>
          </ul>
        </div>

        <!-- Contact -->
        <div class="col-md-5 col-12 mb-4">
          <h3 class="fs-4 fw-bold mb-3 text-uppercase">Contact Us</h3>
          <ul class="list-unstyled">
            <li class="fw-semibold py-1"><i class="fa-solid fa-envelope"></i> loremipsum@email.com</li>
            <li class="fw-semibold py-1"><i class="fa-solid fa-phone"></i> +91-01234-345</li>
            <li class="fw-semibold py-1"><i class="fa-solid fa-location-arrow"></i> lorem 123 street, ipsum center</li>
          </ul>
        </div>

      </div>
    </aside>
  </div>
</footer>

<!--Links-->
<!---JavaScript- Bootstrap - Popper - Alpine.js --->
  <script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.11.6/dist/umd/popper.min.js" integrity="sha384-oBqDVmMz9ATKxIep9tiCxS/Z9fNfEXiDAYTujMAeBAsjFuCZSmKbSSUnQlmh/jp3" crossorigin="anonymous"></script>

	<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/js/bootstrap.min.js" integrity="sha384-cuYeSxntonz0PPNlHhBs68uyIAVpIIOZZ5JqeqvYYIcEL727kskC66kF92t6Xl2V" crossorigin="anonymous"></script>

</body>
</html>
</cfoutput>
