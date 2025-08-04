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



<nav class="navbar navbar-expand-lg navbar-light sticky-top customnav" style="font-size:20px;background-color: #fff;" >

<a href=index.jsp style ="text-align:center;font-size:30px; font-weight:bold; color:black;"> Zikkii Education</a>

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

        <a class="nav-link" id="active" href="services.jsp">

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
        <a class="nav-link" href="LearnTrack.jsp">
          <b >Learn Track</b><span class="sr-only"></span></a>
      </li>
	
     

     

      <li class="nav-item">

        <a class="nav-link" id="logout-btn" href="logout.jsp">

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

      <img src="images\banners\services_banner.png" width="100%" height="100%">

      <div class="card-img-overlay" id="se">

        <h3 id="colby"></h3>

         

      </div>

    </div>

</div>

<!-- banner start --->





		<section style="margin-top:-3%;padding:10%">

		<div class="container">

		<div class="row">

		<div class="col-md-6">

		<img src="images\contact\service_1.jpg" width="100%" height="100%">

		</div>

		<div class="col-md-6">

		<h2 style="color:darkblue">What We Offer</h2>

		<p>At Zikki Education, we are committed to providing high-quality education and training that equips individuals with the knowledge

		and skills they need to succeed in their careers. We offer a wide range of courses designed to meet the needs of students, professionals, and organizations.</p>

		<h5>Professional Certification Programs</h5>

		<h5>IT and Software Development Courses</h5><br>

		

		<div class="row">

			<div class="col-md-3">

				<p>AWS</p>

				<p>SQL</p>

				<p>Fullstack</p>

				<p>Cyber Security</p>
				<p>iOS</p>
				<p>React</p>

			</div>

			<div class="col-md-3">

				<p>Data Analysis</p>

				<p>Testing</p>

				<p>Tableau</p>

				<p>Python</p>
				<p>Data Science</p>
				<p>DevOps</p>

			</div>

			<div class="col-md-3"></div>

			<div class="col-md-3"></div>

		</div>

		

		

		

		</div>

		</div>

		</div>

		</section>




<!-------------------------------------- footer page start------------------------------------------- -->

<%@ include file="footer.jsp" %>



<!-------------------------------------- footer page  end ------------------------------------------- -->



</body>

</html>





