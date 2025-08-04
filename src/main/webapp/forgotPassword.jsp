<!doctype html>
<html>
<head>
<meta charset='utf-8'>
<meta name='viewport' content='width=device-width, initial-scale=1'>
<title>Zikki_forget password</title>
    <link rel = "icon" href = ".\images\logo.png">
    <link rel="stylesheet" type="text/css" href="css/forget.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">
    <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/4.0.0/css/bootstrap.min.css" integrity="sha384-Gn5384xqQ1aoWXA+058RXPxPg6fy4IWvTNh0E263XmFcJlSAwiGgFAW/dAiS6JXm" crossorigin="anonymous">
    <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.5.1/jquery.min.js"></script>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/popper.js/1.12.9/umd/popper.min.js" integrity="sha384-ApNbgh9B+Y1QKtv3Rn7W3mgPxhU9K/ScQsAP7hUibX39j7fakFPskvXusvfa0b4Q" crossorigin="anonymous"></script>
    <script src="https://maxcdn.bootstrapcdn.com/bootstrap/4.0.0/js/bootstrap.min.js" integrity="sha384-JZR6Spejh4U02d8jOt6vLEHfe/JQGiRRSQQxSfFWpi1MquVdAyjUar5+76PVCmYl" crossorigin="anonymous"></script>
    <script type='text/javascript'
	src='https://cdnjs.cloudflare.com/ajax/libs/jquery/3.2.1/jquery.min.js'></script>
<style>
	body {
		background-position: center;
		background-color: #f1f1f1;
		background-repeat: no-repeat;
		background-size: cover;
		color: #505050;
		font-family: "Rubik", Helvetica, Arial, sans-serif;
		font-size: 14px;
		font-weight: normal;
		line-height: 1.5;
		text-transform: none
	}
	.login_btn{
	   margin-left:10%;
	   color: #17a2b8;
	   font-weight: 700;
	   background-color:#fff;
	   text-decoration: none;
	   border:2px solid #17a2b8; 
	}
	
	.login_btn:hover{
	   margin-left:10%;
	   color: #fff;
	   font-weight: 700;
	   background-color:#17a2b8;
	   text-decoration: none;
	   border:2px solid #fafafa; 
	}

</style>
</head>
<body oncontextmenu='return false' class='snippet-body'>
	<div class="container padding-bottom-3x mb-2 mt-5">
		<div class="row justify-content-center">
			<div class="col-lg-8 col-md-10">
				<div class="forgot">
					<h4>Forgot your password?</h4>
					<p>Change your password in three steps. This will help you
						to secure your password!</p>
					<ol class="list-unstyled">
						<li><span class="text-success text-medium">1. </span> Enter
							your email address below.</li>
						<li><span class="text-success text-medium">2. </span> Our
							system will send you an OTP to your email</li>
						<li><span class="text-success text-medium">3. </span> Enter the OTP on the 
						next page</li>
					</ol>
					
					<form class="card mt-4" action="forgotPassword" method="POST">
						<div class="card-body">
							<div class="form-group">
								<label for="email-for-pass">Enter your email address</label>
								 <input class="form-control" type="text" name="email" id="email-for-pass" required=""><small
									class="form-text text-muted">Enter the registered email address . Then we'll
									email a OTP to this address.</small>
							</div>
						</div>
						
						<% 
						    String error = (String) request.getAttribute("error");
						%>
						<% if (error != null) { %>
						    <p style="color: red;font-size:23px;text-align:center"><i class="fa fa-close" style="font-size:23px;color:red;"></i>&nbsp;<%= error %></p>
						<% } %>
						
						
						
						<div class="card-footer">
							<button class="btn login_btn" type="submit">Get New
								Password</button>
						</div>
							<a href="login.jsp">
					            <button class="btn login_btn1" type="button">Back to Login</button>
					        </a>
				   </form>
				</div>
				
			</div>
		</div>
	</div>
	<script type='text/javascript'
		src='https://stackpath.bootstrapcdn.com/bootstrap/4.1.1/js/bootstrap.bundle.min.js'></script>
	<script type='text/javascript' src=''></script>
	<script type='text/javascript' src=''></script>
	<script type='text/Javascript'></script>
</body>
</html>