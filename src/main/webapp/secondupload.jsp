

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
HttpSession sessionObj = request.getSession(false);
    if (sessionObj == null || sessionObj.getAttribute("userId") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>



<!DOCTYPE html>
<html lang="en">
  <head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Upload Files</title>
    <link rel="icon" href="./images/logo.png">
    <link rel="stylesheet" type="text/css" href="css/login.css">
    <link
      rel="stylesheet"
      href="https://maxcdn.bootstrapcdn.com/bootstrap/4.0.0/css/bootstrap.min.css"
      integrity="sha384-Gn5384xqQ1aoWXA+058RXPxPg6fy4IWvTNh0E263XmFcJlSAwiGgFAW/dAiS6JXm"
      crossorigin="anonymous"
    />
    <link
      rel="stylesheet"
      href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css"
    />
    <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.5.1/jquery.min.js"></script>
    <script
      src="https://cdnjs.cloudflare.com/ajax/libs/popper.js/1.12.9/umd/popper.min.js"
      integrity="sha384-ApNbgh9B+Y1QKtv3Rn7W3mgPxhU9K/ScQsAP7hUibX39j7fakFPskvXusvfa0b4Q"
      crossorigin="anonymous"
    ></script>
    <script
      src="https://maxcdn.bootstrapcdn.com/bootstrap/4.0.0/js/bootstrap.min.js"
      integrity="sha384-JZR6Spejh4U02d8jOt6vLEHfe/JQGiRRSQQxSfFWpi1MquVdAyjUar5+76PVCmYl"
      crossorigin="anonymous"
    ></script>

    <style>
      @import url("https://fonts.googleapis.com/css2?family=Poppins:wght@100;200;300;400;500;600;700;800&display=swap");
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
      .input-container input[type="file"] {
        border: 1px solid #ccc;
        padding: 10px;
      }
      .alert {
        font-size: 14px;
        color: red;
        margin-bottom: 15px;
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
            <br /><br /><br />
            <img src="images/img/img_8.png" width="100%" />
            <br /><br />
            <h3 class="title" style="margin-top: 15px;">Let's get in touch</h3>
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
                <a href="#"><i class="fa fa-facebook"></i></a>
                <a href="#"><i class="fa fa-google"></i></a>
                <a href="#"><i class="fa fa-instagram"></i></a>
                <a href="#"><i class="fa fa-linkedin"></i></a>
                <a href="#"><i class="fa fa-whatsapp"></i></a>
              </div>
            </div>
          </div>

          <div class="contact-form">
            <span class="circle one"></span>
            <span class="circle two"></span>

            <form action="SecondUploadServlet" method="POST" autocomplete="on" enctype="multipart/form-data">
              <h3 class="title" style="margin-bottom: 50px;">Upload Documents</h3>

              <!-- Display error message if file size exceeds limit -->
              <div id="error-message" class="alert" style="display: none;color:orange;font-weight:700">
                File exceeds the 100 KB size limit.
              </div>

              <div class="input-container">
                <p style="color: #fff;">10th Certificate</p>
                <input type="file" name="10th_Certificate" class="input" id="file_1" required />
              </div>

              <div class="input-container">
                <p style="color: #fff;">12th Certificate</p>
                <input type="file" name="12th_certificate" class="input" id="file_2" required />
              </div>

              <div class="input-container">
                <p style="color: #fff;">Bachelor Degree</p>
                <input type="file" name="bachelor_degree" class="input" id="file_3" required />
              </div>

              <div class="input-container">
                <p style="color: #fff;">Master Degree</p>
                <input type="file" name="master_degree" class="input" id="file_4" required />
              </div>

              <div class="input-container">
                <p style="color: #fff;">Polytechnic Certificate</p>
                <input type="file" name="Polytechnic_certificate" class="input" id="file_5" required />
              </div>

              <div class="input-container">
                <p style="color: #fff;">Aadhar Card</p>
                <input type="file" name="aadhar_card" class="input" id="file_6" required />
              </div>

              <div class="input-container">
                <p style="color: #fff;">PAN Card</p>
                <input type="file" name="pan_card" class="input" id="file_7" required />
              </div>

              <input type="submit" value="Submit" class="btn" />
            </form>
          </div>
        </div>
      </div>
    </section>

    <script>
      function checkFileSize(fileInput) {
        let file = fileInput.files[0];
        if (file) {
          let fileSize = file.size / 1024; // Convert size to KB
          if (fileSize > 100) {
            return false; // Invalid file size
          }
        }
        return true; // Valid file size
      }

      // Listen for file selection events and validate the file size
      document.querySelectorAll('input[type="file"]').forEach(function (inputFile) {
        inputFile.addEventListener('change', function (event) {
          let isValid = checkFileSize(event.target);
          let errorMessage = document.getElementById('error-message');

          if (!isValid) {
            errorMessage.style.display = 'block';
            errorMessage.innerHTML = `File '${event.target.files[0].name}' exceeds the 100 KB size limit.`;
            event.target.value = ''; // Reset the file input field
          } else {
            errorMessage.style.display = 'none';
          }
        });
      });

      // Validate form on submission
      document.querySelector('form').addEventListener('submit', function (event) {
        let allValid = true;
        let files = document.querySelectorAll('input[type="file"]');
        let errorMessage = document.getElementById('error-message');

        // Check each file input before form submission
        files.forEach(function (fileInput) {
          let isValid = checkFileSize(fileInput);
          if (!isValid) {
            allValid = false;
            errorMessage.style.display = 'block';
            errorMessage.innerHTML = `File '${fileInput.files[0].name}' exceeds the 100 KB size limit.`;
            fileInput.value = ''; // Reset the file input field
          }
        });

        if (!allValid) {
          event.preventDefault(); // Stop form submission if any file is invalid
        }
      });
    </script>
  </body>
</html>
