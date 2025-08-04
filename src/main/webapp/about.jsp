<%@ page import="java.sql.*" %>

<%@ page import="jakarta.servlet.http.HttpSession" %>
<%@ page import="jakarta.servlet.http.HttpServletRequest" %>





<%@ page contentType="text/html;charset=UTF-8" language="java" %>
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
	<script>
        function logout() {
            fetch('LogoutServlet', { method: 'GET' })  // Call LogoutServlet to clear session
                .then(() => {
                    window.location.replace('login.jsp');
                });
        }
    </script>	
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
        <a class="nav-link" href="services.jsp">
          <b>Services</b><span class="sr-only"></span></a>
      </li>

      <!-- <li class="nav-item">
        <a class="nav-link" href="domains.jsp">
         <b>Domains</b><span class="sr-only"></span></a>
      </li> -->
      

      <li class="nav-item">
         <a class="nav-link" id="active" href="about.jsp">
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
      
     <!--  <li class="nav-item">
        <a class="nav-link" href="login.jsp">
          <b>Login</b><span class="sr-only"></span></a>
      </li> -->
     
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
      <img src="images\banners\about_banner.jpg" width="100%" height="100%">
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
		
		<h2 style="color:darkblue"><b>The New Way to Educate</b></h2>
		<p><b>Srovick Team Management Pvt. Ltd,</b> is dedicated to redefining how education is delivered in the digital age. Under our innovative domain, 
		we proudly present Zikki Education, a platform that embodies our vision for modern, technology-driven learning. At Srovick, we believe in harnessing
		 the power of technology and collaboration to empower learners across the globe.</p>
		 <h6>Welcome to<b> Srovick's Zikki Education</b> where learning meets innovation, and possibilities are endless.</h6>
		
		 <ul>
		 <li><p><b>Daily Class Updates:</b> to keep you on track with your learning journey.</p></li>
		 <li><p><b>Discussion Areas:</b>to encourage collaboration and engagement with peers and instructors.</p></li>
		 <li><p><b>A Time Tracker</b> to help you monitor your study sessions and maximize productivity.</p></li>
		 <li><p><b>A Secure Payment Gateway</b>for seamless subscription management.</p></li>
		 <li><p><b>Advanced Search and Session Tools</b> to help you find what you need, when you need it.</p></li>
		 </ul>
		
		</div>
		
		<div class="col-md-6" style="padding:40px">
		<img src="images\contact\about_img1.jpg" style="border-radius:10px 30px 10px 30px" width="100%"><br><br>
		<p>At Zikki, we believe in revolutionizing education through innovation and technology. Our mission is to provide a dynamic and engaging learning
		 platform that caters to the evolving needs of modern learners.</p>
		 <!-- <p>We empower students and professionals alike by offering specialized learning modules in areas such as Java, Cyber Security, Data Analysis,
		  and SQL. Our platform focuses on delivering interactive and secure learning experiences with the following features:</p>
		<p style="margin-top:3%">Zikki is built on cutting-edge technology, ensuring a user-friendly experience across Android, iOS, and web platforms. 
		With robust security features like screen recording prevention and encrypted data handling, we prioritize the protection of your educational journey.</p> -->
		</div> 		
		</div>
		
		<!--  2nd row start vision commitments -->
		<div class="row" style="margin-top:3%">
		<div class="col-md-6">
		<img src="images\contact\vision.jpg" style="border-radius:10px 30px 10px 30px" width="100%">
		</div>
		<div class="col-md-6">
		<h5 style="color:darkblue;margin-top:8%"><b>Our Vision</b></h5>
		<p>To bridge the gap between traditional education and the demands of the digital world, creating a seamless and accessible learning experience for all.</p>
		
		<h5 style="color:darkblue"><b>Our Commitment</b></h5>
		<p>At Zikki, we're dedicated to your success. We are not just a learning platform; we are a partner in your growth. Whether you're beginning your educational
		 journey or advancing your professional skills, Zikki is here to guide you every step of the way.</p>
		</div>
		</div>
		
		
		</div>
		
		</section>




<!-------------------------------------- footer page start------------------------------------------- -->

<%@ include file="footer.jsp" %>




<!-------------------------------------- footer page  end ------------------------------------------- -->



</body>
</html>


<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">