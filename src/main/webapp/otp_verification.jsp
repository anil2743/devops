<!DOCTYPE html>

<html lang="en">

<head>

    <meta charset="UTF-8">

    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>OTP Verification</title>

    <style>

        /* General Styles */

        body {

            font-family: 'Arial', sans-serif;

            background: linear-gradient(135deg, #17a2b8, #154d56);

            margin: 0;

            padding: 0;

            display: flex;

            justify-content: center;

            align-items: center;

            min-height: 100vh;

        }



		     .container {

		    background: white;

		    padding: 50px;

		    border-radius: 15px;

		    box-shadow: 0px 10px 30px rgba(0, 0, 0, 0.1);

		    width: 90%; /* Adjust width for responsiveness */

		    max-width: 300px;

		    min-height: 300px; /* Ensures a taller container */

		    text-align: center;

		    animation: fadeIn 1s ease-in-out;

		}



        @keyframes fadeIn {

            from { opacity: 0; transform: translateY(-20px); }

            to { opacity: 1; transform: translateY(0); }

        }



        h3 {

            color: #ff0000;

            font-size: 22px;

            margin-bottom: 20px;

        }



        label {

            display: block;

            font-size: 16px;

            color: #333;

            margin-bottom: 10px;

        }



        input[type="text"] {

            width: 100%; /* Full width input for better usability */

            padding: 12px;

            border: 2px solid #ddd;

            border-radius: 25px;

            font-size: 16px;

            outline: none;

            transition: border-color 0.3s ease;

            box-sizing: border-box; /* Prevents extra width issues */

        }



        input[type="text"]:focus {

            border-color: #17a2b8;

        }



        .btn {

            background: linear-gradient(135deg, #17a2b8, #154d56);

            color: white;

            padding: 12px 20px;

            border: none;

            border-radius: 25px;

            font-size: 16px;

            cursor: pointer;

            margin-top: 20px;

            width: 100%; /* Full width button */

            transition: transform 0.3s ease, box-shadow 0.3s ease;

        }



        .btn:hover {

            transform: scale(1.05);

            box-shadow: 0px 5px 15px rgba(0, 0, 0, 0.2);

        }



        /* Responsive Design */

        @media (max-width: 600px) { /* Mobile View */

            .container {

                width: 90%;

                padding: 20px;

            }



            h3 {

                font-size: 20px;

            }



            input[type="text"] {

                font-size: 14px;

                padding: 10px;

            }



            .btn {

                font-size: 14px;

                padding: 10px;

            }

        }



        @media (max-width: 768px) { /* Tablet View */

            .container {

                width: 80%;

                padding: 25px;

            }

        }



    </style>

</head>

<body>



<div class="container">

    <h3>Enter OTP to Verify Your Email</h3>

    <form action="VerifyOTPServlet" method="post">

        <label for="otp">Enter OTP:</label>

        <input type="text" id="otp" name="otp" required placeholder="Enter your OTP"><br>

        <button class="btn" type="submit">Verify OTP</button>

    </form>

</div>



</body>

</html>


