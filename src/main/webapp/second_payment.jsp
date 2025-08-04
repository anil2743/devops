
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
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Payment</title>
    <script src="https://checkout.razorpay.com/v1/checkout.js"></script>
    <!-- FontAwesome CDN -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
    <style>
        body {
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
            background-color: #f4f7fa;
            background-size: cover;
            background-attachment: fixed;
            background-position: center;
            background-repeat: no-repeat;
            margin: 0;
            padding: 0;
        }
        .payment-form {
            background: #fff;
            padding: 20px;
            width: 100%;
            max-width: 400px;
            border-radius: 10px;
            box-shadow: 0px 4px 8px rgba(0, 0, 0, 0.1);
        }
        h2 {
            margin-bottom: 20px;
            font-size: 32px;
            color: #2c3e50;
            text-shadow: 0 4px 8px rgba(0, 0, 0, 0.3);
        }
        .user-details {
            margin-bottom: 20px;
        }
        .user-details p {
            margin: 5px 0;
            font-size: 18px;
            color: #2c3e50;
        }
        .user-details strong {
            color: #17a2b8;
        }
        select, button {
            width: 100%;
            padding: 16px;
            margin: 20px 0;
            font-size: 16px;
            border-radius: 25px;
            border: none;
            outline: none;
            transition: all 0.3s ease-in-out;
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.1);
        }
        select {
            background: rgba(255, 255, 255, 0.8);
            color: #333;
        }
        button {
            background: linear-gradient(135deg, #17a2b8, #154d56);
            color: white;
            font-weight: bold;
            cursor: pointer;
            box-shadow: 0 8px 20px rgba(0, 0, 0, 0.2);
            transform: scale(1);
        }
        button:disabled {
            background: rgba(255, 255, 255, 0.3);
            color: #000;
            cursor: not-allowed;
        }
        button:hover:not(:disabled) {
            transform: scale(1.05);
            box-shadow: 0 12px 28px rgba(0, 0, 0, 0.2);
        }
        #feeDisplay {
            font-size: 22px;
            margin-top: 15px;
            color: #17a2b8;
            text-shadow: 0 2px 4px rgba(0, 0, 0, 0.4);
        }
        /* Disable pull-to-refresh on mobile */
        body {
            overscroll-behavior: none;
        }
    </style>
</head>
<body>
    <div class="payment-form">
        <h2>Complete Your Payment</h2>
        <div class="user-details">
            <p><strong>Name:</strong> ${sessionScope.userName}</p>
            <p><strong>Email:</strong> ${sessionScope.userEmail}</p>
            <p><strong>Phone:</strong> ${sessionScope.userPhone}</p>
        </div>
        <label for="courseSelect"><strong style="color:#154d56;">Select Course:</strong></label>
        <select id="courseSelect" onchange="updateFee()">
            <option value="" disabled selected>Select a course</option>
            <option value="4999" data-course="Fullstack">Fullstack - &#8377;4999</option>
            <option value="4999" data-course="Cyber Security">Cyber Security - &#8377;4999</option>
            <option value="4999" data-course="Data Analysis">Data Analysis - &#8377;4999</option>
            <option value="4999" data-course="SQL">SQL - &#8377;4999</option>
            <option value="4999" data-course="AWS">AWS - &#8377;4999</option>
            <option value="4999" data-course="Testing">Testing - &#8377;4999</option>
            <option value="4999" data-course="Tableau">Tableau - &#8377;4999</option>
            <option value="4999" data-course="Python">Python - &#8377;4999</option>
            <option value="4999" data-course="Data Science">Data Science - &#8377;4999</option>
            <option value="4999" data-course="React">React - &#8377;4999</option>
            <option value="4999" data-course="iOS">iOS - &#8377;4999</option>
            <option value="4999" data-course="DevOps">DevOps - &#8377;4999</option>
        </select>
        <p id="feeDisplay" style="text-align: center;"><strong>Fee:</strong> &#8377;0</p>
        <button id="payBtn" disabled>Pay Now</button>
    </div>
    <script>
        function updateFee() {
            const courseSelect = document.getElementById("courseSelect");
            const feeDisplay = document.getElementById("feeDisplay");
            const payBtn = document.getElementById("payBtn");
            const selectedOption = courseSelect.options[courseSelect.selectedIndex];
            
            if (selectedOption) {
                const fee = parseInt(selectedOption.value);
                const course = selectedOption.getAttribute("data-course");

                if (!isNaN(fee)) {
                    feeDisplay.innerHTML = `<strong>Fee:</strong> &#8377;${fee.toLocaleString("en-IN")}`;
                    payBtn.disabled = false;
                    window.selectedCourse = course;
                    window.selectedFee = fee;
                } else {
                    feeDisplay.innerHTML = "<strong>Fee:</strong> &#8377;0";
                    payBtn.disabled = true;
                }
            }
        }

        document.addEventListener("DOMContentLoaded", function() {
            var options = {
                "key": "rzp_live_Xh7zij86CPE9Cz",                 
                "amount": 0,
                "currency": "INR",
                "name": "Srovick Pvt Ltd",
                "description": "Course Payment",
                "handler": function (response) {
                    var userName = "${sessionScope.userName}";
                    var userPhone = "${sessionScope.userPhone}";
                    var course = window.selectedCourse;
                    var fee = window.selectedFee;
                    var xhr = new XMLHttpRequest();
                    xhr.open("POST", "SecondPaymentServlet", true);
                    xhr.setRequestHeader("Content-Type", "application/x-www-form-urlencoded");
                    xhr.onload = function () {
                        if (xhr.status === 200) {
                            alert("Payment Successful!");
                            window.location.href = "login.jsp";
                        } else {
                            alert("Payment Failed!");
                        }
                    };
                    xhr.send(
                        "paymentId=" + response.razorpay_payment_id +
                        "&userName=" + encodeURIComponent(userName) +
                        "&userPhone=" + encodeURIComponent(userPhone) +
                        "&course=" + encodeURIComponent(course) +
                        "&fee=" + encodeURIComponent(fee)
                    );
                },
                "prefill": {
                    "name": "${sessionScope.userName}",
                    "email": "${sessionScope.userEmail}",
                    "contact": "${sessionScope.userPhone}"
                },
                "theme": {
                    "color": "#17a2b8"
                }
            };

            document.getElementById('payBtn').onclick = function (e) {
                const fee = window.selectedFee;
                if (!isNaN(fee) && fee > 0) {
                    options.amount = fee * 100;
                    const rzp = new Razorpay(options);
                    rzp.open();
                    e.preventDefault();
                } else {
                    alert("Please select a valid course and fee.");
                }
            };
        });
    </script>
</body>
</html>