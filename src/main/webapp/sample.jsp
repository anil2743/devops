<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Zikki OTP Verification</title>
  <style type="text/css">
    /* General Styles */
body {
  font-family: 'Arial', sans-serif;
  margin: 0;
  padding: 0;
 /* background: linear-gradient(135deg, #6a11cb, #2575fc);*/
  background-color:#f1f1f1;
  color: #fff;
  display: flex;
  justify-content: center;
  align-items: center;
  height: 100vh;
}

/* OTP Container */
.otp-container {
  text-align: center;
  background: #fff;
  color: #333;
  padding: 2rem;
  border-radius: 10px;
  box-shadow: 0 5px 15px rgba(0, 0, 0, 0.2);
  width: 350px;
}

.otp-container h1 {
  margin-bottom: 0.5rem;
  font-size: 1.5rem;
}

.otp-container p {
  margin-bottom: 1rem;
  font-size: 0.9rem;
  color: #666;
}

/* OTP Inputs */
.otp-inputs {
  display: flex;
  justify-content: space-between;
  margin-bottom: 1rem;
}

.otp-box {
  background: #fff;
  color: #000;
  margin-left:17%;
  padding: 0.7rem 1.5rem;
  font-size: 1rem;
  border: none;
  border-radius: 5px;
  transition: background 0.3s;
  
}

.otp-box:focus {
  border: 2px solid #2575fc;
}

/* Button 2575fc*/
.verify-btn {
  background: #17a2b8;
  color: #fff;
  padding: 0.7rem 1.5rem;
  font-size: 1rem;
  border: none;
  border-radius: 5px;
  cursor: pointer;
  transition: background 0.3s;
}

.verify-btn:hover {
  background: #022e35;
  color:#fff;
}

/* Resend OTP */
.resend-text {
  margin-top: 1rem;
  font-size: 0.9rem;
}

.resend-text a {
  color: #17a2b8;
  text-decoration: none;
  font-weight: bold;
}

.resend-text a:hover {
  text-decoration: underline;
}

  </style>
</head>
<body>
  <div class="otp-container">
    <h1>Verify Your Account</h1>
    <p>Enter the OTP sent to your registered mobile number.</p>
    <form id="otp-form" action="ValidateOtp" role="form" autocomplete="off"
									class="form" method="post">
									
									<%
		  			if(request.getAttribute("message")!=null)
		  			{
		  				out.print("<p class='text-danger ml-1' style='color:red'>"+request.getAttribute("message")+"</p>");
		  			}
		  
		  %>
      <div class="otp-inputs">
      	
        <input type="text" placeholder="Enter OTP" name="otp" class="otp-box" autofocus required>
        
      </div>
      <button type="submit" class="verify-btn">Verify</button>
      
    </form>
    <p class="resend-text">Didn't receive the code? <a href="#" id="resend-otp">Resend OTP</a></p>
  </div>

<script type="text/javascript">
  document.addEventListener('DOMContentLoaded', () => {
  const otpInputs = document.querySelectorAll('.otp-box');
  const form = document.getElementById('otp-form');

  // Auto-focus the next input box
  otpInputs.forEach((input, index) => {
    input.addEventListener('input', (e) => {
      if (e.target.value && index < otpInputs.length - 1) {
        otpInputs[index + 1].focus();
      }
    });

    input.addEventListener('keydown', (e) => {
      if (e.key === 'Backspace' && !input.value && index > 0) {
        otpInputs[index - 1].focus();
      }
    });
  });
 
});

</script>

</body>
</html>
