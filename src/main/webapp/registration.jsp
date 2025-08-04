<%@ page import="jakarta.servlet.http.HttpSession" %>
<%@ page import="jakarta.servlet.http.HttpServletRequest" %>
<%@ page contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html lang="en">
  <head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Registration</title>
    <link rel="icon" href="./images/logo.png">
    <link rel="stylesheet" type="text/css" href="css/login.css">
    <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/4.0.0/css/bootstrap.min.css" integrity="sha384-Gn5384xqQ1aoWXA+058RXPxPg6fy4IWvTNh0E263XmFcJlSAwiGgFAW/dAiS6JXm" crossorigin="anonymous">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">
    <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.5.1/jquery.min.js"></script>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/popper.js/1.12.9/umd/popper.min.js" integrity="sha384-ApNbgh9B+Y1QKtv3Rn7W3mgPxhU9K/ScQsAP7hUibX39j7fakFPskvXusvfa0b4Q" crossorigin="anonymous"></script>
    <script src="https://maxcdn.bootstrapcdn.com/bootstrap/4.0.0/js/bootstrap.min.js" integrity="sha384-JZR6Spejh4U02d8jOt6vLEHfe/JQGiRRSQQxSfFWpi1MquVdAyjUar5+76PVCmYl" crossorigin="anonymous"></script>
    <style>
      body {
        background-image: url('images/banners/img_1.png');
        background-size: cover;
        background-attachment: fixed; 
        background-position: center;  
        background-repeat: no-repeat; 
        margin: 0;
        padding: 0;
        height: 100vh;
      }

      .terms-container {
        display: flex;
        justify-content: center;
        align-items: center;
        margin-top: 20px; /* Add some margin between form fields and the checkbox */
      }

      .terms-container input {
        margin-right: 10px; /* Space between checkbox and text */
      }

      .terms-container a {
        color: #fff; /* Styling for the link */
        text-decoration: none;
      }
      
      
      /* Blinking Red Border */
@keyframes blinkBorder {
  0% { border-color: red; }
  50% { border-color: transparent; }
  100% { border-color: red; }
}

/* Apply blinking effect when invalid */
.invalid-input {
  animation: blinkBorder 1s infinite;
}

/* Error message style */
.error-message {
  color: red;
  font-size: 14px;
  display: none;
  margin-top: 5px;
}
      
      
      
    </style>
  </head>
  <body>
    <section>
      <div class="container_form">
        <span class="big-circle"></span>
        <img src="Images/shape.png" class="square" alt="" />
        <div class="form">
          <div class="contact-info">
            <img src="images/img/img_8.png" width="100%"><br><br>
            <h3 class="title">Let's get in touch</h3>
            <p class="text">Content</p>
            <div class="info">
              <div class="information">
                <img src="Images/location.png" class="icon" alt="" />
                <p>Address</p>
              </div>
              <div class="information">
                <img src="Images/email.png" class="icon" alt="" />
                <p>Email Id</p>
              </div>
              <div class="information">
                <img src="Images/phone.png" class="icon" alt="" />
                <p>Contact Number</p>
              </div>
            </div>
            <div class="social-media">
              <p>Connect with us :</p>
              <div class="social-icons">
                <a href="#">
                  <i class="fa fa-facebook"></i>
                </a>
                <a href="#">
                  <i class="fa fa-google"></i>
                </a>
                <a href="#">
                  <i class="fa fa-instagram"></i>
                </a>
                <a href="#">
                  <i class="fa fa-linkedin"></i>
                </a>
                <a href="#">
                  <i class="fa fa-whatsapp"></i>
                </a>
              </div>
            </div>
          </div>

          <div class="contact-form">
            <span class="circle one"></span>
            <span class="circle two"></span>

            <!-- Display error message if it exists -->
            <%
                String errorMessage = (String) request.getAttribute("errorMessage");
                if (errorMessage != null) {
            %>
                <div class="alert alert-danger" role="alert">
                    <%= errorMessage %>
                </div>
            <%
                }
            %>

            <form action="RegisterServlet" method="post" id="registrationForm" autocomplete="on">
              <h3 class="title" style="margin-bottom: 50px;">Register Here</h3>
              <div class="input-container">
                <input type="text" name="fullname" placeholder="Fullname" class="input" required/>
                <label for=""></label>
                <span>Name</span>
              </div>

              <div class="input-container">
                <input type="email" name="email" placeholder="Email" class="input" required/>
                <label for=""></label>
              </div>

             <div class="input-container">
		  <input type="password" name="password" placeholder="Password" class="input" required/>
		  <span>Password</span>
		  <p id="passwordError" class="error-message">
		    Password must be at least 8 characters long, contain 1 uppercase letter, 1 special character, and 1 number.
		  </p>
		</div>
		
		<div class="input-container">
		  <input type="password" name="cpass" placeholder="Confirm Password" class="input" required/>
		  <span>Confirm Password</span>
		  <p id="confirmPasswordError" class="error-message">Passwords do not match.</p>
		</div>


             <div class="input-container">
        <input type="tel" name="phone" id="phone" placeholder="Mobile Number" class="input" required/>
        <label for="phone"></label>
    </div>

              <div class="input-container">
                <input type="text" name="qualification" placeholder="Qualification" class="input" required/>
                <label for=""></label>
                <span>Qualification</span>
              </div>

              <div class="input-container">
                <input type="date" name="dob" class="input" placeholder="Enter DOB" min="1995-01-01" required/>
                <label for="" style="margin-left: 65%;">DOB</label>
                <span>DOB</span>
              </div>

              <div class="input-container">
                <input type="text" name="father_name" placeholder="Father Name" class="input" required/>
                <label for=""></label>
                <span>Father Name</span>
              </div>

              <div class="input-container">
                <input type="text" name="mother_name" placeholder="Mother Name" class="input" required/>
                <label for=""></label>
                <span>Mother Name</span>
              </div>

              <div class="form-group">
                <label for="gender" class="gender_sty">Gender</label>
                <div>
                  <label for="male" class="radio-inline">
                    <input type="radio" name="gender" value="m" id="male" class="gender_input" required/> Male
                  </label>
                  <label for="female" class="radio-inline">
                    <input type="radio" name="gender" value="f" id="female" class="gender_input" required/> Female
                  </label>
                </div>
              </div>


          <!-- Referral Code: Auto-filled if passed in the URL but also editable -->
        <label>Referral Code (optional): </label>
        <input type="text" name="referral_code" value="<%= request.getParameter("referral_code") != null ? request.getParameter("referral_code") : "" %>" /><br><br>




              <!-- Terms and Conditions Checkbox <a href="pdf/PRIVACYSTATEMENT.pdf" target="_blank"> -->
              <div class="terms-container">
  <label>
    <input type="checkbox" name="terms" value="Yes" required style="margin-left:-5%;margin-bottom:5%"/> 
    <span style="color: #fff"> I agree to the <a href="pdf/privacy-policy.jsp" style="color: orange;"><b><u> Terms and Conditions </u></b></a></span>
  </label>
</div>


              <input type="submit" onclick="return validatePassword()" value="Register" class="btn" id="submitBtn"/>
              <h6><a href="login.jsp" style="color: #fff;text-decoration: none;margin-left: 65%;">Login Here</a></h6>
            </form>
          </div>
        </div>
      </div>
    </section>
    
    <script>
      const dobInput = document.getElementById("dob");

      // Dynamically calculate today's date
      const today = new Date();
      const yyyy = today.getFullYear();
      const mm = String(today.getMonth() + 1).padStart(2, "0");
      const dd = String(today.getDate()).padStart(2, "0");

      // Set min and max attributes
      dobInput.setAttribute("max", `${yyyy}-${mm}-${dd}`);
      dobInput.setAttribute("min", "1995-01-01");

      // Set a placeholder for better UX
      dobInput.placeholder = "Enter DOB";
    </script>

    <script src="app.js"></script>
    
    <script>
  function validatePassword() {
    var password = document.querySelector("input[name='password']");
    var confirmPassword = document.querySelector("input[name='cpass']");
    var passwordError = document.getElementById("passwordError");
    var confirmPasswordError = document.getElementById("confirmPasswordError");

    // Regular expression for password validation
    var passwordRegex = /^(?=.*[A-Z])(?=.*\d)(?=.*[@$!%*?&])[A-Za-z\d@$!%*?&]{8,}$/;

    var isValid = true; // Track if validation passes

    // Password validation
    if (!passwordRegex.test(password.value)) {
      password.classList.add("invalid-input"); // Add blinking effect
      passwordError.style.display = "block"; // Show error message
      isValid = false;
    } else {
      password.classList.remove("invalid-input"); // Remove blinking effect
      passwordError.style.display = "none"; // Hide error message
    }

    // Confirm password validation
    if (password.value !== confirmPassword.value || confirmPassword.value === "") {
      confirmPassword.classList.add("invalid-input");
      confirmPasswordError.style.display = "block";
      isValid = false;
    } else {
      confirmPassword.classList.remove("invalid-input");
      confirmPasswordError.style.display = "none";
    }

    return isValid; // If valid, form will submit; otherwise, it won’t
  }
</script>



    <script>
        const phoneInput = document.getElementById('phone');

        phoneInput.addEventListener('input', function (e) {
            // Remove any non-digit characters
            const sanitizedValue = e.target.value.replace(/\D/g, '');

            // Limit to 10 digits
            if (sanitizedValue.length > 10) {
                e.target.value = sanitizedValue.slice(0, 10);
            } else {
                e.target.value = sanitizedValue;
            }
        });
    </script>


    
  </body>
</html>