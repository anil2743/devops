<%@ page import="java.sql.*" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="jakarta.servlet.http.HttpSession" %>
<%@ page import="jakarta.servlet.http.HttpServletRequest" %>

<%
    HttpSession sessionObj = request.getSession(false);
    if (sessionObj == null || sessionObj.getAttribute("userId") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>





<!DOCTYPE html>
<html>
<head>
	<meta charset="utf-8">
	<meta name="viewport" content="width=device-width, initial-scale=1">
	<title>Zikkii Education</title>
	<link rel = "icon" href = ".\images\logo.png">
    <link rel="stylesheet" type="text/css" href="css/style.css">
	<link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/4.0.0/css/bootstrap.min.css" integrity="sha384-Gn5384xqQ1aoWXA+058RXPxPg6fy4IWvTNh0E263XmFcJlSAwiGgFAW/dAiS6JXm" crossorigin="anonymous">
	<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
	<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">
	<script src='https://kit.fontawesome.com/a076d05399.js' crossorigin='anonymous'></script>
	<script src="https://ajax.googleapis.com/ajax/libs/jquery/3.5.1/jquery.min.js"></script>
	<script src="https://cdnjs.cloudflare.com/ajax/libs/popper.js/1.12.9/umd/popper.min.js" integrity="sha384-ApNbgh9B+Y1QKtv3Rn7W3mgPxhU9K/ScQsAP7hUibX39j7fakFPskvXusvfa0b4Q" crossorigin="anonymous"></script>
	<script src="https://maxcdn.bootstrapcdn.com/bootstrap/4.0.0/js/bootstrap.min.js" integrity="sha384-JZR6Spejh4U02d8jOt6vLEHfe/JQGiRRSQQxSfFWpi1MquVdAyjUar5+76PVCmYl" crossorigin="anonymous"></script>
	
	 <style>
	
	 header{
      height: 100vh;
      background-image: url('images/banners/banner55.jpeg');
      background-size: cover;
    }
     .services_div3{
          margin-top: 3%;
          text-align: center
    }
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
    
        .service-box {
            border: 1px solid #ddd;
            padding: 20px;
            text-align: center;
            border-radius: 10px;
            box-shadow: 2px 2px 10px rgba(0,0,0,0.1);
            margin-bottom: 20px;
        }
   
    @media screen and (max-width: 600px) {
    .ourjourney_img {
        max-width: 100%;  /* Ensures the image doesn't exceed the screen width */
        height: auto;     /* Maintain aspect ratio */
    }
    .samplenav_h{
      color:#fff;
      margin-top: -150%;
      margin-left: 8%;
      font-size: 50px;
    }
    .samplenav_p{
    color:#fff;
      margin-left: 8%;
      font-weight:600;
    }
    .our_domains {
    text-align: center;
    font-size: 28px;
    font-weight: bold;
    margin-bottom: 20px;
    margin-top:440px;
   }
    .our_services{
    margin-top:1%;
    }
    .courses_four h6{
    margin-left:27%;
    }
    #textwidget{
    margin-top:-22%;
    }
}

/*************************************referral code###################################################################*/
     /* Styling for the share button and options */
     .share-button {
            background-color: #17a2b8;
            color: white;
            padding: 10px 20px;
            border-radius: 5px;
            cursor: pointer;
            text-align: center;
        }

        .share-options {
            display: none;
            position: absolute;
            background-color: #fff;
            border: 1px solid #ccc;
            padding: 10px;
            border-radius: 5px;
            box-shadow: 0px 4px 8px rgba(0, 0, 0, 0.1);
            top: 50%;
            left:10%
            right: 10px;
            z-index: 1000;
        }

        .share-options .btn_share {
            background-color: #f1f1f1;
            border: none;
            padding: 10px;
            margin: 5px;
            border-radius: 5px;
            cursor: pointer;
        }
        #btn_share{
         background-color: #f1f1f1;
        }

        .share-options .btn_share:hover {
            background-color: #ddd;
        }
        
       /* Default styling for larger screens */
.zikkii-logo {
    height: 16em;
    width: 18em;
    margin-top: 180px;
}

/* Media query for mobile view (screens up to 600px) */
@media screen and (max-width: 600px) {
    .logo-container {
        margin-bottom: 0; /* Remove negative margin for mobile */
    }
    .zikkii-logo {
        height: 10em; /* Reduce height for mobile */
        width: 10em; /* Reduce width for mobile */
        margin-top: 250px; /* Adjust top margin for better spacing */
        margin-bottom:-90px;
    }
}

        
	 </style>
	 
	 	
</head>
<body>

  <nav class="navbar navbar-expand-lg navbar-light sticky-top customnav" style="font-size:20px;background-color: #fff;">
<a class="navbar-brand" href="#">

    &emsp;&emsp;<!-- <img src=".\images\sapl logo.png" height="40" > -->

    <h3>Zikkii Education</h3>

    </a>
  <button class="navbar-toggler" type="button" data-toggle="collapse" data-target="#navbarSupportedContent" aria-controls="navbarSupportedContent" aria-expanded="false" aria-label="Toggle navigation">
    <span class="navbar-toggler-icon"></span>
  </button>


  <div class="collapse navbar-collapse customdrop" id="navbarSupportedContent">
    <ul class="navbar-nav ml-auto">
      <li class="nav-item">
        <a class="nav-link" id="active" href="index.jsp">
          <b>Home</b><span class="sr-only"></span></a>
      </li>

       <li class="nav-item">
        <a class="nav-link" href="services.jsp">
          <b>Services</b><span class="sr-only"></span></a>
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
        <a class="nav-link" href="LearnTrack.jsp"  style ="font-weight:bold">
         Learn Track<span class="sr-only">(current)</span></a>
      </li>
      <li class="nav-item">
        <a class="nav-link" id="logout-btn" href="logout.jsp">
          <b>Logout </b></a>
      </li>
     </ul>

  </div>
</nav>
<!--- navbar stop   #35E098--->
			
			<header></header>
			
			<h1 class="samplenav_h">Zikkii Education</h1><br>
			 <p class="samplenav_p">
				Our platform offers a variety of courses designed<br> to meet diverse learning needs, from basics to<br> advanced topics.
				 With expert instructors and<br> interactive tools, we make learning practical,<br> engaging, and enjoyable<br></p>

<!--- nav bar start --->

<!--- Domains container starts ---->
<section>
    <div class="container mt-4">
<div class="logo-container" style="text-align: center; margin-bottom: -400px;">
    <a class="navbar-brand" href="#">
        <img src="<%=request.getContextPath()%>/images/logos/Zikkii_logo.png" alt="Zikkii Education Logo" class="zikkii-logo">
    </a>
</div>
        <h2 class="text-center our_domains mb-4">Our Domains</h2>
        <div class="row">
            <!-- Existing Domains -->
            <div class="col-lg-4 col-md-6 col-6">
                <a href="fullstack.jsp" style="text-decoration: none;">
                    <div class="service-box">
                        <div class="">
                            <div class="service-icon">
                                <img src="images/domains/java1.png">
                            </div>
                            <div class="service-title">Fullstack</div>
                            <div class="service-description"></div>
                        </div>
                    </div>
                </a>
            </div>
            <!-- Rest of the domains remain unchanged -->
            <div class="col-lg-4 col-md-6 col-6">
                <a href="sql.jsp" style="text-decoration: none;">
                    <div class="service-box">
                        <div class="">
                            <div class="service-icon">
                                <img src="images/domains/sql-server.png">
                            </div>
                            <div class="service-title">SQL</div>
                            <div class="service-description"></div>
                        </div>
                    </div>
                </a>
            </div>
            <div class="col-lg-4 col-md-6 col-6">
                <a href="aws.jsp" style="text-decoration: none;">
                    <div class="service-box">
                        <div class="">
                            <div class="service-icon">
                                <img src="images/home/aws.png" height="128" width="128">
                            </div>
                            <div class="service-title">AWS</div>
                            <div class="service-description"></div>
                        </div>
                    </div>
                </a>
            </div>
            <div class="col-lg-4 col-md-6 col-6">
                <a href="testing.jsp" style="text-decoration: none;">
                    <div class="service-box">
                        <div class="">
                            <div class="service-icon">
                                <img src="images/domains/testing.png">
                            </div>
                            <div class="service-title">Testing</div>
                            <div class="service-description"></div>
                        </div>
                    </div>
                </a>
            </div>
            <div class="col-lg-4 col-md-6 col-6">
                <a href="cyber.jsp" style="text-decoration: none;">
                    <div class="service-box">
                        <div class="">
                            <div class="service-icon">
                                <img src="images/domains/cyber-security.png">
                            </div>
                            <div class="service-title">Cyber Security</div>
                            <div class="service-description"></div>
                        </div>
                    </div>
                </a>
            </div>
            <div class="col-lg-4 col-md-6 col-6">
                <a href="data_analysis.jsp" style="text-decoration: none;">
                    <div class="service-box">
                        <div class="">
                            <div class="service-icon">
                                <img src="images/domains/data-analysis.png">
                            </div>
                            <div class="service-title">Data Analysis</div>
                            <div class="service-description"></div>
                        </div>
                    </div>
                </a>
            </div>
            <div class="col-lg-4 col-md-6 col-6">
                <a href="tableau.jsp" style="text-decoration: none;">
                    <div class="service-box">
                        <div class="">
                            <div class="service-icon">
                                <img src="images/home/tableau.png" height="128" width="128">
                            </div>
                            <div class="service-title">Tableau</div>
                            <div class="service-description"></div>
                        </div>
                    </div>
                </a>
            </div>
            
            <div class="col-lg-4 col-md-6 col-6">
                <a href="devops.jsp" style="text-decoration: none;">
                    <div class="service-box">
                        <div class="">
                            <div class="service-icon">
                                <img src="images/domains/devops.png"  height="128" width="128" >
                            </div>
                            <div class="service-title">DevOps</div>
                            <div class="service-description"></div>
                        </div>
                    </div>
                </a>
            </div>
            
            
            <div class="col-lg-4 col-md-6 col-6">
                <a href="python.jsp" style="text-decoration: none;">
                    <div class="service-box">
                        <div class="">
                            <div class="service-icon">
                                <img src="images/domains/python.png">
                            </div>
                            <div class="service-title">Python</div>
                            <div class="service-description"></div>
                        </div>
                    </div>
                </a>
            </div>
            
            <!-- New Domains (React, iOS, Data Science) -->
            <div class="col-lg-4 col-md-6 col-6">
                <a href="react.jsp" style="text-decoration: none;">
                    <div class="service-box">
                        <div class="">
                            <div class="service-icon">
                                <img src="images/domains/react.png" height="128" width="128">
                            </div>
                            <div class="service-title">React</div>
                            <div class="service-description"></div>
                        </div>
                    </div>
                </a>
            </div>
            <div class="col-lg-4 col-md-6 col-6">
                <a href="ios.jsp" style="text-decoration: none;">
                    <div class="service-box">
                        <div class="">
                            <div class="service-icon">
                                <img src="images/domains/ios.png" height="128" width="128">
                            </div>
                            <div class="service-title">iOS Development</div>
                            <div class="service-description"></div>
                        </div>
                    </div>
                </a>
            </div>
            <div class="col-lg-4 col-md-6 col-6">
                <a href="data_science.jsp" style="text-decoration: none;">
                    <div class="service-box">
                        <div class="">
                            <div class="service-icon">
                                <img src="images/domains/data_science.PNG" height="128" width="128">
                            </div>
                            <div class="service-title">Data Science</div>
                            <div class="service-description"></div>
                        </div>
                    </div>
                </a>
            </div>
        </div>
    </div>
</section>
<!--- Domains container end ---->



<br><br>
<!--- how to start container start ---->

   <section style="background-color: #f4f4f9;padding:1px;">
   	<div class="container">
   		<h6 class="ourjourney_h6">How to Start</h6>
   		<div class="row">
   			<div class="col-md-6">
   				<h2 class="ourjourney_h2">4 steps start your journey with us</h2>

   				<div class="row">
   					<div class="col-md-6">
   					<center>
   						<span class="ourjourney_span1">01</span>
   						<h4 class="ourjourney_h4">Take your Admission</h4>
   						<p class="ourjourney_p">Get placed in your dream company after completion of the course.</p>

   						<span class="ourjourney_span3">02</span>
   						<h4 class="ourjourney_h4">Get certification</h4>
   						<p class="ourjourney_p">Get placed in your dream company after completion of the course.</p>
   				   </center>

   					</div>
   					<div class="col-md-6">
   					 <center>
   						<span class="ourjourney_span2">03</span>
   						<h4 class="ourjourney_h4">Learn from online</h4>
   						<p class="ourjourney_p">Get placed in your dream company after completion of the course.</p>

   						<span class="ourjourney_span4">04</span>
   						<h4 class="ourjourney_h4">Placements</h4>
   						<p class="ourjourney_p">Get placed in your dream company after completion of the course.</p>
   					</div>
   			      </center>
   				</div>

   			</div>

   			<div class="col-md-6">
             <img class="ourjourney_img" src="images/home/img_2.png">
   			</div>
   		</div>
   	</div>
   	<br><br>
   </section>

<!--- Services container start ---->
      
   <section id="services" class="py-5">
    <div class="container">
      <h2 class="our_services mb-5">Our Services</h2>
      <div class="row">
        
        <!-- Service 1 -->
        <div class="col-md-3 mb-4 services_div3">
          <div class="card service-card1" onclick="showServiceDetails('Service 1')">
            <div class="card-body">
              <h4 class="card-title">Classes</h4>
              <p class="card-text">Join our engaging live and recorded classes, guided by top-notch instructors who make learning clear, interactive, and impactful.</p>
            </div>
          </div>
        </div>

        <!-- Service 2 -->
        <div class="col-md-3 mb-4 services_div3">
          <div class="card service-card1" onclick="showServiceDetails('Service 2')">
            <div class="card-body">
              <h4 class="card-title">Sessions</h4>
              <p class="card-text">Participate in dynamic sessions that let you connect, ask questions, and dive deep into complex topics with ease.</p>			
            </div>
          </div>
        </div>

        <!-- Service 3 -->
        <div class="col-md-3 mb-4 services_div3">
          <div class="card service-card1" onclick="showServiceDetails('Service 3')">
            <div class="card-body">
              <h4 class="card-title">Materials</h4>
              <p class="card-text">Access high-quality, well-structured materials designed to simplify learning and boost your understanding.</p>				
            </div>
          </div>
        </div>

        <!-- Service 4 -->
        <div class="col-md-3 mb-4 services_div3">
          <div class="card service-card1" onclick="showServiceDetails('Service 4')">
            <div class="card-body">
              <h4 class="card-title">Assignments</h4>
              <p class="card-text">Put your knowledge to the test with hands-on assignments that build skills and ensure real-world application.</p>				
            </div>
          </div>
        </div>
        
        <!-- Service 5 -->

        <div class="col-md-3 mb-4 services_div3">
          <div class="card service-card1" onclick="showServiceDetails('Service 5')">
            <div class="card-body">
              <h4 class="card-title">Track Study Time</h4>
              <p class="card-text">Stay organized with our smart tracking tools, helping you monitor progress and manage your study schedule efficiently.</p>
<!--- button start --->
			   <!-- <div class="button-container">
			    <a href="#" class="learn-more-btn">
			      Learn More
			      &nbsp;<i class="fa fa-arrow-right"></i> <!-- Right arrow icon -
			    </a>
			  </div> -->
<!--- button end --->					
            </div>
          </div>
        </div>

        <!-- Service 6 -->
        <div class="col-md-3 mb-4 services_div3">
          <div class="card service-card1" onclick="showServiceDetails('Service 6')">
            <div class="card-body">
              <h4 class="card-title">Discussion</h4>
              <p class="card-text">Engage in thought-provoking discussions with peers and instructors to exchange ideas and broaden your perspective.</p>
<!--- button start --->
			   <!-- <div class="button-container">
			    <a href="#" class="learn-more-btn">
			      Learn More
			      &nbsp;<i class="fa fa-arrow-right"></i> <!-- Right arrow icon -
			    </a>
			  </div> -->
<!--- button end --->					
            </div>
          </div>
        </div>

        <!-- Service 7 -->
        <div class="col-md-3 mb-4 services_div3">
          <div class="card service-card1" onclick="showServiceDetails('Service 5')">
            <div class="card-body">
              <h4 class="card-title">Deadlines</h4>
              <p class="card-text">Never miss a goal with timely reminders and structured deadlines to keep you on track throughout your learning journey.</p>
<!--- button start --->
			  <!--  <div class="button-container">
			    <a href="#" class="learn-more-btn">
			      Learn More
			      &nbsp;<i class="fa fa-arrow-right"></i> <!-- Right arrow icon -
			    </a>
			  </div> -->
<!--- button end --->					
            </div>
          </div>
        </div>

        <!-- Service 8 -->
        <div class="col-md-3 mb-4 services_div3">
          <div class="card service-card1" onclick="showServiceDetails('Service 6')">
            <div class="card-body">
              <h4 class="card-title">New Resources</h4>
              <p class="card-text">Stay ahead with constantly updated sources and materials, ensuring access to the latest trends and information.</p>
<!--- button start --->
			   <!-- <div class="button-container">
			    <a href="#" class="learn-more-btn">
			      Learn More
			      &nbsp;<i class="fa fa-arrow-right"></i> <!-- Right arrow icon -
			    </a>
			  </div> -->
<!--- button end --->					
            </div>
          </div>
        </div>

      </div>
    </div>
  </section>

<!--- Services container end ---->





<!-------------------------------------- footer page start------------------------------------------- -->

<%@ include file="footer.jsp" %>




<!-------------------------------------- footer page  end ------------------------------------------- -->



</body>
</html>