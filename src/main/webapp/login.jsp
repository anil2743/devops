<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    String errorMessage = (String) request.getAttribute("errorMessage");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Login</title>
    <link rel="icon" href=".\images\logo.png">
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
    </style>
</head>
<body>
    <section>
        <div class="container_form">
            <span class="big-circle"></span>
            <img src="Images/shape.png" class="square" alt="" />
            <div class="form">
                <div class="contact-info">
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
                            <a href="#"><i class="fa fa-facebook-f" style="color:#fff"></i></a>
                            <a href="#"><i class="fa fa-twitter"></i></a>
                            <a href="#"><i class="fa fa-instagram"></i></a>
                            <a href="#"><i class="fa fa-linkedin"></i></a>
                        </div>
                    </div>
                </div>
                <div class="contact-form">
                    <span class="circle one"></span>
                    <span class="circle two"></span>
                    <form action="login" method="post" autocomplete="on">
                        <h3 class="title" style="margin-bottom: 50px;">Login Here</h3>
                        <% if (errorMessage != null && !errorMessage.isEmpty()) { %>
                            <div class="alert alert-danger" role="alert">
                                <%= errorMessage %>
                            </div>
                        <% } %>
                        <div class="input-container">
                            <input type="email" name="email" placeholder="User Name / Email Id" class="input" required/>
                            <span>email</span>
                        </div>
                        <div class="input-container">
                            <input type="password" name="password" placeholder="Password" class="input" required/>
                            <span>password</span>
                        </div>
                        <div class="input-container">
                            <a href="forgotPassword.jsp" class="forgetpass">
                                <p style="margin-left:3%">forgot password</p>
                            </a>
                        </div>
                        <input type="submit" value="Login" class="btn" />
                        <h6 class="create_acc"><a href="registration.jsp" style="color: #fff;text-decoration: none;margin-left: 45%;">Create new account</a></h6>
                    </form>
                </div>
            </div>
        </div>
    </section>
    <script src="app.js"></script>
</body>
</html>