<%@ page import="java.sql.*" %>
<%@ page import="jakarta.servlet.http.Cookie" %>
<%@ page import="jakarta.servlet.http.HttpServletRequest" %>

<%
    // Initialize variables
    int userId = -1;
    String userName = "Unknown";
    String userEmail = "Unknown";
    String userPhone = "Unknown";

    // Retrieve userId from cookies
    Cookie[] cookies = request.getCookies();
    if (cookies != null) {
        for (Cookie cookie : cookies) {
            if ("userId".equals(cookie.getName())) {
                userId = Integer.parseInt(cookie.getValue());
                break;
            }
        }
    }

    // If userId is found, fetch user details from database
    if (userId != -1) {
        String jdbcURL = "jdbc:mysql://localhost:3306/srovick";
        String dbUser = "root";
        String dbPassword = "Anilp@2024";

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection conn = DriverManager.getConnection(jdbcURL, dbUser, dbPassword);

            String sql = "SELECT fullname, email, phone FROM registrations WHERE id = ?";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, userId);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                userName = rs.getString("fullname");
                userEmail = rs.getString("email");
                userPhone = rs.getString("phone");
            }

            rs.close();
            ps.close();
            conn.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Payment</title>
    <script src="https://checkout.razorpay.com/v1/checkout.js"></script>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
   <style>
      body {
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
            background: linear-gradient(135deg, #17a2b8, #154d56);
            margin: 0;
            padding: 0;
            font-family: 'Arial', sans-serif;
        }

      .payment-form {
            background: #fff;
            padding: 30px;
            width: 100%;
            max-width: 450px;
            border-radius: 15px;
            box-shadow: 0px 10px 30px rgba(0, 0, 0, 0.2);
            text-align: left;
            animation: fadeIn 1s ease-in-out;
        }

    @keyframes fadeIn {
        from { opacity: 0; transform: translateY(-20px); }
        to { opacity: 1; transform: translateY(0); }
    }

    h2 {
        margin-bottom: 15px; /* Reduced margin for smaller screens */
        font-size: 28px; /* Reduced font size for smaller screens */
        color: #2c3e50;
        text-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
         
    }

    .user-details {
        background: #f4f7fa;
        padding: 10px; /* Reduced padding for smaller screens */
        border-radius: 10px;
        margin-bottom: 15px; /* Reduced margin for smaller screens */
        box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
    }

    .user-details p {
        margin: 8px 0; /* Reduced margin for smaller screens */
        font-size: 16px; /* Reduced font size for smaller screens */
        color: #2c3e50;
    }

    .user-details strong {
        color: #17a2b8;
    }

    select, button {
        width: 100%;
        padding: 12px; /* Reduced padding for smaller screens */
        margin: 15px 0; /* Reduced margin for smaller screens */
        font-size: 14px; /* Reduced font size for smaller screens */
        border-radius: 25px;
        border: none;
        outline: none;
        transition: all 0.3s ease-in-out;
        box-shadow: 0 5px 15px rgba(0, 0, 0, 0.1);
    }

    select {
        background: rgba(255, 255, 255, 0.8);
        color: #333;
        cursor: pointer;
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
        font-size: 18px; /* Reduced font size for smaller screens */
        margin-top: 10px; /* Reduced margin for smaller screens */
        color: #17a2b8;
        text-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
    }

    .payment-form label {
        display: block;
        margin-bottom: 8px; /* Reduced margin for smaller screens */
        font-size: 16px; /* Reduced font size for smaller screens */
        color: #2c3e50;
        font-weight: bold;
    }

    /* Media Queries for Mobile and Tablet Views */
    @media (max-width: 768px) {
        .payment-form {
            padding: 15px; /* Further reduced padding for tablets */
            max-width: 90%; 
            /* Allow more width for tablets */
        }

        h2 {
            font-size: 24px; /* Smaller font size for tablets */
        }

        .user-details p {
            font-size: 14px; /* Smaller font size for tablets */
        }

        select, button {
            padding: 10px; /* Smaller padding for tablets */
            font-size: 14px; /* Smaller font size for tablets */
        }

        #feeDisplay {
            font-size: 16px; /* Smaller font size for tablets */
        }

        .payment-form label {
            font-size: 14px; /* Smaller font size for tablets */
        }
    }

    @media (max-width: 480px) {
        .payment-form {
            padding: 10px; /* Further reduced padding for mobile */
            max-width: 95%; /* Allow more width for mobile */
        }

        h2 {
            font-size: 20px; /* Smaller font size for mobile */
        }

        .user-details p {
            font-size: 12px; /* Smaller font size for mobile */
        }

        select, button {
            padding: 8px; /* Smaller padding for mobile */
            font-size: 12px; /* Smaller font size for mobile */
        }

        #feeDisplay {
            font-size: 14px; /* Smaller font size for mobile */
        }

        .payment-form label {
            font-size: 12px; /* Smaller font size for mobile */
        }
    }
</style>


<script>
    // Prevent page refresh using F5, Ctrl+R, and Right-click reload
    document.addEventListener("keydown", function (event) {
        if (event.key === "F5" || (event.ctrlKey && event.key === "r")) {
            event.preventDefault();
            alert("Page refresh is disabled to prevent data loss.");
        }
    });

   
</script>








</head>
<body>
  <form class="payment-form" action="PaymentServlet" method="post">
    <h2 stye= "text-align: center !important">Payment Details</h2>
    <div class="user-details">
        <p><strong>Name:</strong> <%= userName %></p>
        <p><strong>Email:</strong> <%= userEmail %></p>
        <p><strong>Phone:</strong> <%= userPhone %></p>
    </div>

    <input type="hidden" name="email" value="<%= userEmail %>">
    <input type="hidden" id="selectedCourse" name="course">
    <input type="hidden" id="selectedFee" name="fee">
    <input type="hidden" id="paymentId" name="paymentId">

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

    <button type="button" id="payBtn" disabled>Pay Now</button>
</form>

<script>
    function updateFee() {
        const courseSelect = document.getElementById("courseSelect");
        const feeDisplay = document.getElementById("feeDisplay");
        const payBtn = document.getElementById("payBtn");
        const selectedOption = courseSelect.options[courseSelect.selectedIndex];

        if (selectedOption && selectedOption.value) {
            const fee = parseInt(selectedOption.value);
            const course = selectedOption.getAttribute("data-course");

            if (!isNaN(fee)) {
                feeDisplay.innerHTML = `<strong>Fee:</strong> &#8377;${fee.toLocaleString("en-IN")}`;
                payBtn.disabled = false;
                document.getElementById("selectedCourse").value = course;
                document.getElementById("selectedFee").value = fee;
            } else {
                feeDisplay.innerHTML = "<strong>Fee:</strong> &#8377;0";
                payBtn.disabled = true;
            }
        } else {
            feeDisplay.innerHTML = "<strong>Fee:</strong> &#8377;0";
            payBtn.disabled = true;
        }
    }

    document.getElementById('payBtn').onclick = function (e) {
        const fee = document.getElementById("selectedFee").value;
        if (!isNaN(fee) && fee > 0) {
            var options = {
                "key": "rzp_live_Xh7zij86CPE9Cz",
                "amount": fee * 100,
                "currency": "INR",
                "name": "Srovick Pvt Ltd",
                "description": "Course Payment",
                "handler": function (response) {
                    alert("Payment Successful!");
                    window.location.href = "login.jsp";
                    document.getElementById("paymentId").value = response.razorpay_payment_id;
                    document.querySelector(".payment-form").submit(); // Corrected form submission
                },
                "prefill": {
                    "name": "<%= userName %>",
                    "email": "<%= userEmail %>",
                    "contact": "<%= userPhone %>"
                },
                "theme": { "color": "#17a2b8" },
                "capture": false // Ensure capture is set to false
            };
            const rzp = new Razorpay(options);
            rzp.open();
            e.preventDefault();
        }
    };
</script>
</body>
</html>