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
    <link rel="stylesheet" type="text/css" href="css/logout.css">
	<link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/4.0.0/css/bootstrap.min.css" integrity="sha384-Gn5384xqQ1aoWXA+058RXPxPg6fy4IWvTNh0E263XmFcJlSAwiGgFAW/dAiS6JXm" crossorigin="anonymous">
    <script src='https://kit.fontawesome.com/a076d05399.js' crossorigin='anonymous'></script>
  <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.5.1/jquery.min.js"></script>
  <script src="https://cdnjs.cloudflare.com/ajax/libs/popper.js/1.12.9/umd/popper.min.js" integrity="sha384-ApNbgh9B+Y1QKtv3Rn7W3mgPxhU9K/ScQsAP7hUibX39j7fakFPskvXusvfa0b4Q" crossorigin="anonymous"></script>
  <script src="https://maxcdn.bootstrapcdn.com/bootstrap/4.0.0/js/bootstrap.min.js" integrity="sha384-JZR6Spejh4U02d8jOt6vLEHfe/JQGiRRSQQxSfFWpi1MquVdAyjUar5+76PVCmYl" crossorigin="anonymous"></script>

<style type="text/css">
.navbar .nav-item:not(:last-child) {
  margin-right: 35px;
}

.dropdown-toggle::after {
   transition: transform 0.15s linear; 
}

.show.dropdown .dropdown-toggle::after {
  transform: translateY(3px);
}
#active{
      font-weight: 800;
      color:orange;
    }

#link{
  color: white;
    position: absolute;
    top: 346%;
    left: 78%;
    
}
    #me{
    width: 100%;
    position: relative;
    height: 100;
    }

#fafa{
  color: #fff;
 text-align: right;
 background-color: #000;
 padding: 10px;
 border-radius: 50px;
}

#colby{
   margin-left:10%;
   line-height: 1.2em;
   letter-spacing: 3px;
   margin-bottom: 1px;
 }

#colby1{
   line-height: 1.2em;
   letter-spacing: 2px;

 }

 #colbyf{
  
   font-size: 2rem;
   line-height: 1.2em;
   text-transform: uppercase;
   letter-spacing: 2px;
   margin-bottom: 20px;
 }

 #linespacingfooter{
      line-height: 1.6em;
      letter-spacing: 1px;
 }

 
 #se{
        color: white;
        position: absolute;
        top: 30%;
        
   }

#me{
    width: 100%;
    position: relative;
    height: 100;
    }
    
    .img_stycon{
    margin-top:15%;
    display: block;
    }
    
    .form_stycon{
      border: 2px solid #f2f0f0;
      box-shadow: 5px 10px 20px #17a2b8  inset;
      padding:5%;
    }
#mobileServices {
    display: none;
}
 #linespacingfooter a{
              line-height: 1.6em;
              letter-spacing: 1px;
              color:#fff;
         }
     .courses_four h6{
      margin-left:27%;
    }

@media (max-width: 992px) {
    #services {
        display: none;
    }
    #mobileServices {
        display: block;
    }
    #mobileServices .service-tab {
        padding: 0px;
        margin-top: 40px;
    }
     .img_stycon{
        display: none;
        width: 100%;
    }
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

     
      
      <li class="nav-item">
         <a class="nav-link" href="about.jsp">
          <b>About Us </b><span class="sr-only"></span></a>
      </li>

       <li class="nav-item">
        <a class="nav-link" id="active" href="contact.jsp">
         Contact Us<span class="sr-only">(current)</span></a>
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

<!-- logout popup code start -->

 <div id="logout-popup" class="popup hidden">
        <div class="popup-content">
            <p>Are you sure you want to log out?</p>
            <button id="confirm-logout">Yes, Logout</button>
            <button id="cancel-logout">Cancel</button>
        </div>
    </div>
    
 <!-- logout popup script code start -->
 
 <script>
 const logoutButton = document.getElementById('logout-btn');
 const popup = document.getElementById('logout-popup');
 const confirmLogout = document.getElementById('confirm-logout');
 const cancelLogout = document.getElementById('cancel-logout');

 // Show popup on logout button click
 logoutButton.addEventListener('click', () => {
     popup.classList.remove('hidden');
 });

 // Handle cancel action
 cancelLogout.addEventListener('click', () => {
     popup.classList.add('hidden');
 });

 // Handle logout confirmation
 confirmLogout.addEventListener('click', () => {
     // Call the server-side logout endpoint
     fetch('/logout', {
         method: 'POST'
     }).then(response => {
         if (response.ok) {
             // Redirect to the login page or homepage
             window.location.href = 'login.jsp';
         } else {
             alert('Logout failed. Please try again.');
         }
     });
 });

 </script>   
    
  <!-- banner code start -->  

<div class="fullwidth-section">
    <div class="card" id="me">
      <img src="images\banners\contact.jpg" width="100%">
      <div class="card-img-overlay" id="se">
        <h3 id="colby">Contact Us</h3><br>
        <p style="margin-left: 10%"> Want to get in touch? we'd love to here from you.<br> Here's how you can reach us </p>
         
      </div>
    </div>
</div>
<!-- banner start --->


<br>
<div class="container">
    <div class="row">
    <div class="col-md-1"></div>
    <div class="col-md-10">
        <center><h3 id="colby1">How Can We Help You? - Contact Us</h3></center>
        <center>
        <p>Feel free to reach out to us anytime. Your success is our priority, and we're committed to empowering you every step of the way! <br><br></hp>
        </center>
    </div>
    <div class="col-md-1"></div>
</div>
</div>


<section style="background-color:#f2f0f0;padding:5%">
 <div class="container">
	<div class="row">
		<div class="col-md-5">
		   <div class="image-container">
              <img src="images\contact\services.jpg" class="img_stycon" height="100%" width="160%">
           </div>
		
		</div>
		<div class="col-md-7">

        <form method="POST" action="#" class="form_stycon">
            <h4><center><b style="color:#000">GET IN TOUCH</b></center></h4><br>
            <input class="form-control" name="name" type="text" tabindex="1" placeholder="Enter Your Name" required><br>
            <input class="form-control" name="email" type="email" tabindex="2"  placeholder="Enter Your Email Id"  required><br>
             <input class="form-control" name="tel" type="tel" tabindex="3"  placeholder="Enter Your Mobile Number"  required><br>
            <input class="form-control" type="text" name="subject" tabindex="4"  placeholder="Subject"  required><br>  
            <textarea class="form-control" name="message" tabindex="5" rows="7"  placeholder="Type Your Message"  required></textarea>
            <br>
            <button class="btn btn-block" type="submit" name="submit" tabindex="6" style="background-color: #17a2b8 ;color:#fff;font-size: 20px ;"><b>Submit</b></button>
        
        </form>
    <br>
     </div>
    

	</div>
 </div>
</section>
<br>

<div class="container-fluid" >
	<br><br>
	<div class="row">
	
		<div class="col-md-12">
			<iframe src="https://www.google.com/maps/embed?pb=!1m14!1m12!1m3!1d41932824.17583762!2d70.37520654517066!3d19.812614501903138!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!5e0!3m2!1sen!2sin!4v1731999474028!5m2!1sen!2sin" width="100%" height="450" style="border:0;" allowfullscreen="" loading="lazy" referrerpolicy="no-referrer-when-downgrade"></iframe>
		</div>
		
	</div>
	<br><br>
</div>






<!-------------------------------------- footer page start------------------------------------------- -->

<%@ include file="footer.jsp" %>




<!-------------------------------------- footer page  end ------------------------------------------- -->


</body>
</html>


<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">