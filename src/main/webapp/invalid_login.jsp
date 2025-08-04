<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <title>Login Failed</title>
    <style>
        body { font-family: Arial, sans-serif; text-align: center; padding: 50px; }
        .container { max-width: 400px; background: white; padding: 20px; border-radius: 10px; margin: auto; box-shadow: 0px 0px 10px rgba(0, 0, 0, 0.1); margin-top:10%}
        .btn { background-color: #17a2b8; color: white; padding: 10px 15px; text-decoration: none; border-radius: 5px; }
        .btn:hover {
            background-color: #154d56;
        }
    </style>
</head>
<body>
    <div class="container">
        <h2 style="color:#17a2b8">Login Failed</h2>
        <p>Invalid email or password.</p><br>
        <a href="login.jsp" class="btn">Try Again</a><br><br>
    </div>
</body>
</html>
