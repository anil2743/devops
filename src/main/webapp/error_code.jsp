<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Error Page</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.2/css/all.min.css">
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: Arial, sans-serif;
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            background: #f0f2f5;
            overflow-x: hidden;
        }

        .error-container {
            width: 100%;
            max-width: 500px;
            margin: 20px;
            padding: 30px;
            background: white;
            border-radius: 15px;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.1);
            text-align: center;
            transition: transform 0.3s ease;
        }

        .error-icon {
            font-size: 4rem;
            color: #e63946;
            margin-bottom: 20px;
            animation: pulse 1.5s infinite;
        }

        .error-message {
            font-size: 2rem;
            font-weight: bold;
            color: #e63946;
            margin-bottom: 20px;
            line-height: 1.2;
            white-space: pre-wrap; /* Preserve spaces and line breaks */
        }

        .login-prompt {
            font-size: 1.1rem;
            color: #555;
            margin-bottom: 25px;
        }

        .login-btn {
            display: inline-block;
            padding: 12px 30px;
            background-color: #457b9d;
            color: white;
            text-decoration: none;
            border-radius: 8px;
            font-size: 1.1rem;
            font-weight: 500;
            transition: background-color 0.3s, transform 0.3s;
        }

        .login-btn:hover {
            background-color: #1d3557;
            transform: translateY(-2px);
        }

        /* Animation */
        @keyframes pulse {
            0% {
                transform: scale(1);
            }
            50% {
                transform: scale(1.1);
            }
            100% {
                transform: scale(1);
            }
        }

        /* Responsive Design */
        @media (max-width: 768px) {
            .error-container {
                padding: 25px;
                max-width: 400px;
            }
            .error-icon {
                font-size: 3.5rem;
            }
            .error-message {
                font-size: 1.6rem;
            }
            .login-prompt {
                font-size: 1rem;
            }
            .login-btn {
                padding: 10px 25px;
                font-size: 1rem;
            }
        }

        @media (max-width: 480px) {
            .error-container {
                padding: 20px;
                max-width: 90%;
            }
            .error-icon {
                font-size: 2.8rem;
            }
            .error-message {
                font-size: 1.3rem;
            }
            .login-prompt {
                font-size: 0.9rem;
            }
            .login-btn {
                padding: 8px 20px;
                font-size: 0.9rem;
            }
        }
    </style>
</head>
<body>
    <div class="error-container">
        <div class="error-icon">
            <i class="fa-solid fa-circle-exclamation"></i>
        </div>
        <div class="error-message" id="error-message"></div>
        <p class="login-prompt">Something went wrong. Please login again to continue.</p>
        <a href="login.jsp" class="login-btn">Login</a>
    </div>

    <script>
        const text = "Oops! Error Occurred";
        let index = 0;
        const speed = 1500 / text.length; // Typing completes in 1.5 seconds

        function typeText() {
            if (index < text.length) {
                document.getElementById("error-message").textContent += text.charAt(index);
                index++;
                setTimeout(typeText, speed);
            }
        }

        typeText(); // Start typing animation
    </script>
</body>
</html>