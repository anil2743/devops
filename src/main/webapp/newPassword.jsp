<!doctype html>
<html>
<head>
<meta charset='utf-8'>
<meta name='viewport' content='width=device-width, initial-scale=1'>
<title>Zikki set new password</title>
<link
	href='https://stackpath.bootstrapcdn.com/bootstrap/4.1.1/css/bootstrap.min.css'
	rel='stylesheet'>
<link
	href='https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.0.3/css/font-awesome.css'
	rel='stylesheet'>
<script type='text/javascript'
	src='https://cdnjs.cloudflare.com/ajax/libs/jquery/3.2.1/jquery.min.js'></script>
<style>
body {
  font-family: 'Arial', sans-serif;
 /* background: linear-gradient(135deg, #6a11cb, #2575fc);*/
  background-color:#f1f1f1;
 
}
.placeicon {
	font-family: fontawesome,sans-serif;
}

.custom-control-label::before {
	background-color: #dee2e6;
	border: #dee2e6
}
.reset-btn{
 background: #17a2b8;
  color: #fff;
  padding: 0.7rem 1.5rem;
  font-size: 1rem;
  border: none;
  border-radius: 5px;
  cursor: pointer;
  transition: background 0.3s;
}
.reset-btn:hover {
  background: #022e35;
  color:#fff;
}

@media (max-width: 480px) {
  .reset-btn{
 background: #2575fc;
  color: #fff;
  padding: 0.7rem 1.5rem;
  font-size: 1rem;
  border: none;
  border-radius: 5px;
  cursor: pointer;
  transition: background 0.3s;
  width:200%;
  margin-left:-40%
}
.password_match{
margin-left:-20%;
}
  }
</style>
</head>
<body oncontextmenu='return false' class='snippet-body'>
	<link rel="stylesheet"
		href="https://cdnjs.cloudflare.com/ajax/libs/bootstrap-social/5.1.1/bootstrap-social.css">
	<div>
		<!-- Container containing all contents -->
		<div class="container">
			<div class="row justify-content-center">
				<div class="col-12 col-md-9 col-lg-7 col-xl-6 mt-5">
					<!-- White Container -->
					<div class="container bg-white rounded mt-2 mb-2 px-0">
						<!-- Main Heading -->
						<div class="row justify-content-center align-items-center pt-3">
							<h4>
								<strong>Reset Password</strong>
							</h4>
						</div>
						
						
						<div class="pt-3 pb-3">
							<form class="form-horizontal" action="newPassword" method="POST">
								<!-- User Name Input -->
								<div class="form-group row justify-content-center px-3">
									<div class="col-9 px-0">
										<input type="text" name="password" placeholder="&#xf084; &nbsp; New Password"
											class="form-control border-success placeicon" required>
									</div>
								</div>
								<!-- Password Input -->
								<div class="form-group row justify-content-center px-3">
									<div class="col-9 px-0">
										<input type="password" name="confPassword"
											placeholder="&#xf084; &nbsp; Confirm New Password"
											class="form-control border-success placeicon" required>
									</div>
								</div>
								
								<% String status = (String) request.getAttribute("status"); %>
						<% if ("passwordMismatch".equals(status)) { %>
						    <p class="password_match" style="color: red;margin-left:15%;">Passwords do not match. Please try again.</p>
						<% } else if ("resetFailed".equals(status)) { %>
						    <p style="color: red;margin-left:15%;">Password reset failed. Please try again.</p>
						<% } %>
						
							
								<!-- Log in Button -->
								<div class="form-group row justify-content-center">
									<div class="col-3 px-3 mt-3">
										<button type="submit" 
											class="btn btn-block reset-btn">Reset</button>
									</div>
								</div>
							</form>
						</div>
						
						
						<!-- Alternative Login -->
						<div class="mx-0 px-0 bg-light">
							
							<!-- Horizontal Line -->
							<div class="px-4 pt-5">
								<hr>
							</div>
							<!-- Register Now -->
							<div class="pt-2">
								<div class="row justify-content-center">
									<h5>
										Don't have an Account?<span><a href="registration.jsp"
											class="text-info"> Register Now!</a></span>
									</h5>
								</div>
								<div
									class="row justify-content-center align-items-center pt-4 pb-5">
									<div class="col-4">
										
									</div>
								</div>
							</div>
						</div>
					</div>
				</div>
			</div>
		</div>
	</div>
	<script type='text/javascript'
		src='https://stackpath.bootstrapcdn.com/bootstrap/4.1.1/js/bootstrap.bundle.min.js'></script>
	
</body>
</html>