<!DOCTYPE html>
<html>
<head>
	<meta charset="utf-8">
	<meta name="viewport" content="width=device-width, initial-scale=1">
	<title>Zikki Education</title>
    <link rel="stylesheet" type="text/css" href="css/style.css">
	<link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/4.0.0/css/bootstrap.min.css" integrity="sha384-Gn5384xqQ1aoWXA+058RXPxPg6fy4IWvTNh0E263XmFcJlSAwiGgFAW/dAiS6JXm" crossorigin="anonymous">
    <script src='https://kit.fontawesome.com/a076d05399.js' crossorigin='anonymous'></script>
  <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.5.1/jquery.min.js"></script>
  <script src="https://cdnjs.cloudflare.com/ajax/libs/popper.js/1.12.9/umd/popper.min.js" integrity="sha384-ApNbgh9B+Y1QKtv3Rn7W3mgPxhU9K/ScQsAP7hUibX39j7fakFPskvXusvfa0b4Q" crossorigin="anonymous"></script>
  <script src="https://maxcdn.bootstrapcdn.com/bootstrap/4.0.0/js/bootstrap.min.js" integrity="sha384-JZR6Spejh4U02d8jOt6vLEHfe/JQGiRRSQQxSfFWpi1MquVdAyjUar5+76PVCmYl" crossorigin="anonymous"></script>
	<style>
	.btn_courses{
	font-size:14px;
	padding:8px;
	margin-left:65%;
	background-color:#17a2b8;
	color:#fff;
	border:none;
	border-radius:15px 5px 15px 5px;
	font-weight:700;
	cursor: pointer;
	}
	 #linespacingfooter a{
              line-height: 1.6em;
              letter-spacing: 1px;
              color:#fff;
         }
     .courses_four h6{
      margin-left:27%;
    }
    
     @media screen and (max-width: 600px) {
    .courses_four h6{
    margin-left:27%;
    }
    #textwidget{
    margin-top:-22%;
    }
}
	</style>
</head>
<body>

<nav class="navbar navbar-expand-lg navbar-light sticky-top customnav" style="font-size:15px;background-color: #fff;" >
  <a class="navbar-brand" href="#">
    &emsp;&emsp;<!-- <img src=".\images\sapl logo.png" height="40" > -->
    <h3>Zikki Education</h3>
    </a>
  <button class="navbar-toggler" type="button" data-toggle="collapse" data-target="#navbarSupportedContent" aria-controls="navbarSupportedContent" aria-expanded="false" aria-label="Toggle navigation">
    <span class="navbar-toggler-icon"></span>
  </button>

  <div class="collapse navbar-collapse customdrop" id="navbarSupportedContent">
    <ul class="navbar-nav ml-auto">
      <li class="nav-item">
        <a class="nav-link" href="index.jsp">
          <b>Home</b><span class="sr-only"></span></a>
      </li>

       <li class="nav-item">
        <a class="nav-link" href="services.jsp">
          <b>Services</b><span class="sr-only"></span></a>
      </li>

      <li class="nav-item">
        <a class="nav-link" id="active" href="domains.jsp">
          Domains<span class="sr-only"></span></a>
      </li>
      

      <li class="nav-item">
         <a class="nav-link" href="about.jsp">
          <b>About Us </b><span class="sr-only"></span></a>
      </li>

       <li class="nav-item">
        <a class="nav-link" href="contact.jsp">
         <b>Contact Us</b><span class="sr-only">(current)</span></a>
      </li>

      <li class="nav-item">
        <a class="nav-link" href="login.jsp">
          <b>Login</b><span class="sr-only"></span></a>
      </li>
     
      <li class="nav-item">
        <a class="nav-link" id="logout-btn" href="login.jsp">
          <b>Logout </b></a>
      </li>
     </ul>

  </div>
</nav>
<!--- navbar stop   #35E098--->

<!-- logout popup code start -->
   
  <!-- banner code start -->  

<div class="fullwidth-section">
    <div class="card" id="me">
      <img src="images\domains\banner1.webp" width="100%">
      <div class="card-img-overlay" id="se">
        <h3 id="colby"></h3>
         
      </div>
    </div>
</div>
<!-- banner start --->


<!--- Domains container starts 17a2b8 ---->
   <section class="ourdomains_section">
      <div class="container">
        <h3 class="our_domains1" style="color:darkblue">Our Domains</h3>
            <div class="row">
    <!-- Java Service Card -->
            <div class="col-md-5 service-card">
                <center>
                <div class="">
                  <div class="service-icon">
                    <img src="images/home/java_1.png" height="200" width="200">
                  </div>
                  <div class="service-title">Fullstack</div>
                  <div class="service-description">Enterprise-grade backend and web solutions.</div>
                   <a href="java_course.jsp">
                  <button class="btn_courses">Click Here</button>
                  </a>
                </div>
              </center>
           </div>
              <div class="col-md-1"></div>
     <!-- cyber security Service Card -->          
              <div class="col-md-5 service-card">
               <a href="cyber-security_course.jsp" style="text-decoration: none;">
                <center>
                <div class="">
                  <div class="service-icon">
                    <img src="images/home/cyber_security.png" height="200" width="200">
                  </div>
                      <div class="service-title">Cyber Security</div>
                  <div class="service-description">Responsive and user-friendly web designs.</div>
                  <a href="cyber-security_course.jsp">
                  <button class="btn_courses">Click Here</button>
                  </a>
                </div>
              </center>
              </a>
              </div>
              <div class="col-md-1"></div>
     <!-- data analysis Service Card -->
              <div class="col-md-5 service-card">
               <a href="data-analysis_course.jsp" style="text-decoration: none;">
                <center>
                <div class="">
                  <div class="service-icon">
                    <img src="images/home/data_analysis.webp" height="200" width="200">
                  </div>
                      <div class="service-title">Data Analysis</div>
                  <div class="service-description">Safeguard your data and systems with us.</div>
                  <a href="data-analysis_course.jsp">
                  <button class="btn_courses">Click Here</button>
                  </a>
                </div>
              </center>
              </a>
              </div>
              <div class="col-md-1"></div>
     <!-- sql Service Card -->          
              <div class="col-md-5 service-card">
               <a href="sql_course.jsp" style="text-decoration: none;">
                <center>
                <div class="">
                  <div class="service-icon">
                    <img src="images/home/sql.png" height="200" width="200">
                  </div>
                  <div class="service-title">SQL</div>
                      <div class="service-description">Enterprise-grade backend and web solutions.</div>
                      <a href="sql_course.jsp">
                  <button class="btn_courses">Click Here</button>
                  </a>
                </div>
              </center>
              </a>
              </div>
              <div class="col-md-1"></div>
              
              <div class="col-md-5 service-card">
                <center>
                <div class="">
                  <div class="service-icon">
                    <img src="images/home/aws.png" height="200" width="200">
                  </div>
                  <div class="service-title">AWS</div>
                  <div class="service-description">Enterprise-grade backend and web solutions.</div>
                   <a href="java_course.jsp">
                  <button class="btn_courses">Click Here</button>
                  </a>
                </div>
              </center>
           </div>
              <div class="col-md-1"></div>
     <!-- cyber security Service Card -->          
              <div class="col-md-5 service-card">
               <a href="cyber-security_course.jsp" style="text-decoration: none;">
                <center>
                <div class="">
                  <div class="service-icon">
                    <img src="images/home/testing.png" height="200" width="200">
                  </div>
                      <div class="service-title">Testing</div>
                  <div class="service-description">Responsive and user-friendly web designs.</div>
                  <a href="cyber-security_course.jsp">
                  <button class="btn_courses">Click Here</button>
                  </a>
                </div>
              </center>
              </a>
              </div>
              <div class="col-md-1"></div>
     <!-- data analysis Service Card -->
              <div class="col-md-5 service-card">
               <a href="data-analysis_course.jsp" style="text-decoration: none;">
                <center>
                <div class="">
                  <div class="service-icon">
                    <img src="images/home/tableau.png" height="200" width="200">
                  </div>
                      <div class="service-title">Tableau</div>
                  <div class="service-description">Safeguard your data and systems with us.</div>
                  <a href="data-analysis_course.jsp">
                  <button class="btn_courses">Click Here</button>
                  </a>
                </div>
              </center>
              </a>
              </div>
              <div class="col-md-1"></div>
     <!-- sql Service Card -->          
              <div class="col-md-5 service-card">
               <a href="sql_course.jsp" style="text-decoration: none;">
                <center>
                <div class="">
                  <div class="service-icon">
                    <img src="images/home/python.png" height="200" width="200">
                  </div>
                  <div class="service-title">Python</div>
                      <div class="service-description">Enterprise-grade backend and web solutions.</div>
                      <a href="sql_course.jsp">
                  <button class="btn_courses">Click Here</button>
                  </a>
                </div>
              </center>
              </a>
              </div>
              <div class="col-md-1"></div>
              
              

            </div>
          </div>
      </section>

<!--- Domains container end ---->

<!--- footer start ---->
<section>
<footer style="padding:1px;">
<br>
<div class="container-fluid" id="foo">
    <div class="row" >
    
    <div class="col-md-2">
    <br><br>
     <h2 style="font-size:22px;">Srovick Team Management  Pvt Ltd</h2>
    </div>
        <div class="col-lg-2">
                  <br>
            <h4 class="colbyf"><b>Quick Links</b></h4>
                  <div class="textwidget">
	                <ul>
	                    <h6 id="linespacingfooter"><a href="index.jsp" style="color:#fff;font-size:14px;">Home</a></h6>
	                    <h6 id="linespacingfooter"><a href="services.jsp" style="color:#fff;font-size:14px">Services</a></h6>
	                    <h6 id="linespacingfooter"><a href="about.jsp" style="color:#fff;font-size:14px">About Us</a></h6>
	                    <h6 id="linespacingfooter"><a href="contact.jsp" style="color:#fff;font-size:14px">Contact Us</a></h6>
	                </ul>
                  </div>
        </div>
        <div class="col-lg-1">
            <br>
            <h4 class="colbyf"><b>Domains</b></h4>
            <div class="textwidget">
                 <ul>
                    <h6 id="linespacingfooter"><a href="#" style="color:#fff;font-size:14px">Sql</a></h6>
                    <h6 id="linespacingfooter"><a href="#" style="color:#fff;font-size:14px">Aws</a></h6>
                    <h6 id="linespacingfooter"><a href="#" style="color:#fff;font-size:14px">Fullstack</a></h6>
                    <h6 id="linespacingfooter"><a href="#" style="color:#fff;font-size:14px">Data Analysis</a></h6>
                </ul>
            </div>

        </div>
        
        <div class="col-lg-2">
            <br>
            <div class="textwidget" id="textwidget">
                 <ul class="courses_four" style="margin-top:15%;margin-left:-37%">
                    <h6 id="linespacingfooter"><a href="#" style="color:#fff;font-size:14px">Cyber Security</a></h6>
                    <h6 id="linespacingfooter"><a href="#" style="color:#fff;font-size:14px">Testing</a></h6>
                    <h6 id="linespacingfooter"><a href="#" style="color:#fff;font-size:14px">Tableau</a></h6>
                    <h6 id="linespacingfooter"><a href="#" style="color:#fff;font-size:14px">Python</a></h6>
                </ul>
            </div>

        </div>

        <div class="col-lg-2">
            <br>
            <h4 class="colbyf"><b>Legal & Policies</b></h4>
           <div class="textwidget">
                <ul>
                    <h6 id="linespacingfooter"><a href="pdf/terms.pdf" style="color:#fff;font-size:14px;">Terms&Conditions</a></h6>
                    <h6 id="linespacingfooter"><a href="pdf/privacy.pdf" style="color:#fff;font-size:14px">Privacy Policy</a></h6>
                    <h6 id="linespacingfooter"><a href="pdf/refunds.pdf" style="color:#fff;font-size:14px">Refund Policy</a></h6>
                    <h6 id="linespacingfooter"><a href="pdf/shipping.pdf" style="color:#fff;font-size:14px">Shipping Policy</a></h6>
                </ul>
            </div>
           
        </div>

        <div class="col-lg-3">
            <br>
            <h4 class="colbyf"><b>Contact Info</b></h4>
            <div class='column dt-sc-one-fourth ' id="foo">
              <ul>
                <h6 id="linespacingfooter"></h6>
                <h6 id="linespacingfooter"></h6>
                <h6 id="linespacingfooter"></h6>
                <h6 id="linespacingfooter"> Hyderabad,Telanaga,India.</h6>
                <h6 id="linespacingfooter"><a href="mailto:srovickteammanagementpvtltd@gmail.com">srovickteammanagementpvtltd@gmail.com</a></h6>
                <h6 id="linespacingfooter"><a href="tel:+914031503172"> Phone: +91-4031503172, +91 9281421615</a></h6>
              </ul>
          </div>
            
             </div>
              </div><br>

    <center><h6 style="font-size: 12px;padding:5px">Copyright © 2024-2025 Zikki Education</h6> </center>
    </div>
</footer> 
</section>
<!--- footer end ---->
</body>
</html>


<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">