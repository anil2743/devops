<%@ page import="java.sql.*" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    HttpSession userSession = request.getSession(false);
    if (userSession == null || userSession.getAttribute("userEmail") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    
    int userId = (int) userSession.getAttribute("userId");
    String userEmail = (String) userSession.getAttribute("userEmail");
    
    String jdbcURL = "jdbc:mysql://localhost:3306/srovick";
    String dbUser = "root";
    String dbPassword = "Anilp@2024";
    String filesUploaded = "No";
    String paymentStatus = "PENDING";

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection connection = DriverManager.getConnection(jdbcURL, dbUser, dbPassword);

        String sql = "SELECT files_uploaded, payment_status FROM registrations WHERE id = ?";
        PreparedStatement statement = connection.prepareStatement(sql);
        statement.setInt(1, userId);
        ResultSet resultSet = statement.executeQuery();

        if (resultSet.next()) {
            filesUploaded = resultSet.getString("files_uploaded");
            paymentStatus = resultSet.getString("payment_status");
        }

        connection.close();
    } catch (Exception e) {
        e.printStackTrace();
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Pending Actions</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            width: 100vw;
         
        }
        .container {
            background: rgba(255, 255, 255, 0.9);
            padding: 30px;
            box-shadow: 0px 0px 15px rgba(0, 0, 0, 0.2);
            border-radius: 10px;
            text-align: center;
            max-width: 400px;
            width: 100%;
            animation: float 3s ease-in-out infinite;
        }
        @keyframes float {
            0%, 100% {
                transform: translateY(0);
            }
            50% {
                transform: translateY(-10px);
            }
        }
        h2 {
            color: #17a2b8;
            margin-bottom: 20px;
        }
        .btn {
            background-color: #17a2b8;
            color: white;
            padding: 10px 20px;
            text-decoration: none;
            border-radius: 5px;
            margin-top: 20px;
            display: inline-block;
        }
        .btn:hover {
            background-color: #154d56;
        }
        @media only screen and (max-width: 768px) {
            .container {
                padding: 20px;
                margin: 0 20px;
            }
            h2 {
                font-size: 1.5em;
            }
            .btn {
                padding: 10px 15px;
            }
        }
        @media only screen and (max-width: 480px) {
            .container {
                padding: 15px;
                margin: 0 15px;
            }
            h2 {
                font-size: 1.2em;
            }
            .btn {
                padding: 10px 10px;
            }
        }
    </style>
</head>
<body>

    <div class="container">
        <h2>Welcome <span style="color: #ff631e"> </span></h2>
        <h2 style="color:orange"><%= userEmail %></h2>

        <% if (!"Yes".equalsIgnoreCase(filesUploaded)) { %>
            <p>Your documents are not uploaded. Please upload them.</p>
            <a href="secondupload.jsp" class="btn">Click Here</a><br><br>
        <% } %>

        <% if (!"SUCCESS".equalsIgnoreCase(paymentStatus)) { %>
            <p>Your payment is pending. Please complete your payment.</p>
            <a href="second_payment.jsp" class="btn">Click Here</a><br><br>
        <% } %>
    </div>

</body>
</html>