<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<!DOCTYPE html>

<html>

<head>

    <title>Page Not Found</title>

    <style>

        /* Reset margin and padding for all elements */

        * {

            margin: 0;

            padding: 0;

            box-sizing: border-box;

        }



        body {

            font-family: 'Arial', sans-serif;

            text-align: center;

            background-color: white; /* Static white background */

            color: black; /* Black text color */

            height: 100vh; /* Full viewport height */

            display: flex;

            justify-content: center;

            align-items: center;

            flex-direction: column;

            padding: 20px; /* Add some padding to avoid edge issues */

        }



        h1 {

            font-size: 100px; /* Adjusted size */

            margin: 0;

            color: black; /* Black text color */

            text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.1); /* Subtle shadow */

        }



        p {

            font-size: 24px; /* Adjusted size */

            margin: 20px 0;

            color: black; /* Black text color */

        }



        a {

            text-decoration: none;

            color: white; /* White text color for the button */

            font-size: 18px; /* Adjusted size */

            border: 2px solid black; /* Black border */

            padding: 10px 20px; /* Adjusted padding */

            border-radius: 25px;

            transition: all 0.3s ease;

            background: black; /* Black background for the button */

        }



        a:hover {

            background: #333; /* Darker shade on hover */

            color: white; /* White text color on hover */

        }



        /* Floating Animation for the Image */

        @keyframes float {

            0% { transform: translateY(0); }

            50% { transform: translateY(-10px); }

            100% { transform: translateY(0); }

        }



        .error-image {

            width: 200px; /* Adjusted size */

            margin-bottom: 20px; /* Adjusted margin */

            animation: float 3s ease-in-out infinite;

        }

    </style>

</head>

<body>

    <!-- Updated Image: Person with Question Mark -->

    <img src="https://cdn.pixabay.com/photo/2020/07/01/12/58/icon-5359553_1280.png" alt="404 Error" class="error-image">

    <h1>404</h1>

    <p>Oops! The page you are looking for does not exist.</p>

    <a href="logout.jsp">Go to Login Page</a>

</body>

</html>

