<%@ page session="true" %>
<%@ page import="java.sql.*, java.util.*" %>
<%
    // Retrieve user details and status from session
    HttpSession sessionObj = request.getSession(false);
    String userName = sessionObj != null ? (String) sessionObj.getAttribute("userName") : "Student";
    String userEmail = sessionObj != null ? (String) sessionObj.getAttribute("userEmail") : null;
    Integer attempts = sessionObj != null && sessionObj.getAttribute("attempts") != null ? (Integer) sessionObj.getAttribute("attempts") : 0;
    Boolean isPassed = false;
    final int PASS_PERCENTAGE = 70;
    final int TOTAL_QUESTIONS = 10;
    int score = 0;

    // Database connection
    Connection conn = null;
    PreparedStatement pstmt = null;
    ResultSet rs = null;

    if (userEmail != null) {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/srovick", "root", "Anilp@2024");

            // Retrieve is_pass_status and score from the database
            String query = "SELECT is_pass_status, score FROM registrations WHERE email = ?";
            pstmt = conn.prepareStatement(query);
            pstmt.setString(1, userEmail);
            rs = pstmt.executeQuery();
            String isPassStatus = "";

            if (rs.next()) {
                isPassStatus = rs.getString("is_pass_status");
                score = rs.getInt("score");
            }

            isPassed = isPassStatus != null && isPassStatus.contains("SQLPass");

            if ("POST".equalsIgnoreCase(request.getMethod())) {
                String[] correctAnswers = {"Structured Query Language", "SELECT", "WHERE", "JOIN", "Primary Key", "DISTINCT", "GROUP BY", "TRUNCATE", "INDEX", "VARCHAR"};
                score = 0;
                String[] userAnswers = new String[TOTAL_QUESTIONS];

                for (int i = 1; i <= TOTAL_QUESTIONS; i++) {
                    String answer = request.getParameter("answer" + i);
                    userAnswers[i - 1] = answer != null ? answer : "No answer provided";

                    if (answer != null && answer.equals(correctAnswers[i - 1])) {
                        score++;
                    }
                }

                int percentage = (score * 100) / TOTAL_QUESTIONS;
                isPassed = percentage >= PASS_PERCENTAGE;
                attempts++;

                sessionObj.setAttribute("attempts", attempts);
                sessionObj.setAttribute("isPassed", isPassed);
                sessionObj.setAttribute("lastAttemptTime", new java.text.SimpleDateFormat("yyyy-MM-dd HH:mm:ss").format(new java.util.Date()));
                sessionObj.setAttribute("answers", userAnswers);
                sessionObj.setAttribute("score", score);

                if (isPassed) {
                    if (isPassStatus == null) {
                        isPassStatus = "SQLPass";
                    } else if (!isPassStatus.contains("SQLPass")) {
                        isPassStatus += ",SQLPass";
                    }
                } else {
                    if (isPassStatus == null) {
                        isPassStatus = "SQLFail";
                    } else if (!isPassStatus.contains("SQLFail")) {
                        isPassStatus += ",SQLFail";
                    }
                }

                String updateQuery = "UPDATE registrations SET attempts = ?, is_pass_status = ?, last_attempt_time = ?, score = ? WHERE email = ?";
                pstmt = conn.prepareStatement(updateQuery);
                pstmt.setInt(1, attempts);
                pstmt.setString(2, isPassStatus);
                pstmt.setString(3, new java.text.SimpleDateFormat("yyyy-MM-dd HH:mm:ss").format(new java.util.Date()));
                pstmt.setInt(4, score);
                pstmt.setString(5, userEmail);
                pstmt.executeUpdate();

                response.sendRedirect("sql_assessment.jsp?status=" + (isPassed ? "passed" : "failed"));
                return;
            } else {
                score = sessionObj != null && sessionObj.getAttribute("score") != null ? (Integer) sessionObj.getAttribute("score") : 0;
            }
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            if (rs != null) try { rs.close(); } catch (SQLException e) {}
            if (pstmt != null) try { pstmt.close(); } catch (SQLException e) {}
            if (conn != null) try { conn.close(); } catch (SQLException e) {}
        }
    }
%>




<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
   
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
    <title>SQL Assessment</title>
    <style>
        /* Same CSS as original */
        body {
            font-family: Arial, sans-serif;
            background-color: #f9f9f9;
            padding: 30px;
            margin: 0;
        }
        .container {
            max-width: 800px;
            margin: 0 auto;
            background-color: #fff;
            padding: 20px;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
        }
        .question {
            margin-bottom: 15px;
        }
        .submit-btn, .retry-btn {
            margin-top: 20px;
            padding: 10px 20px;
            background-color: #007bff;
            color: white;
            border: none;
            border-radius: 5px;
            cursor: pointer;
        }
        .submit-btn.disabled, .retry-btn.disabled {
            background-color: #ddd;
            color: #999;
            cursor: not-allowed;
            pointer-events: none;
        }
        .congrats-message {
            background-color: #d4edda;
            color: #155724;
            padding: 15px;
            border: 1px solid #c3e6cb;
            border-radius: 5px;
            margin-bottom: 20px;
        }
        @media (max-width: 768px) {
            body { padding: 15px; }
            .container { padding: 15px; }
            .question { font-size: 14px; }
            .submit-btn, .retry-btn { padding: 8px 16px; font-size: 14px; }
        }
        @media (max-width: 480px) {
            body { padding: 10px; }
            .container { padding: 10px; }
            .question { font-size: 12px; }
            .submit-btn, .retry-btn { padding: 6px 12px; font-size: 12px; }
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>SQL Assessment</h1>
        <p>Hello, <%= userName %>. You have <%= 3 - attempts %> attempts left to pass this assessment.</p>

        <% if (isPassed) { %>
            <div class="congrats-message">
                <h2>Congratulations!</h2>
                <p>You have passed the assessment.</p>
                <p>Please refresh the page to download your certificate of course completion.</p>
            </div>
        <% } else { %>
            <p>Your current score is <%= score %> out of <%= TOTAL_QUESTIONS %>.</p>
            <form action="sql_assessment.jsp" method="post">
                <div class="question">
                    <p>Question 1: What does SQL stand for?</p>
                    <label><input type="radio" name="answer1" value="Structured Query Language"> Structured Query Language</label><br>
                    <label><input type="radio" name="answer1" value="Simple Query Language"> Simple Query Language</label><br>
                    <label><input type="radio" name="answer1" value="Standard Query Logic"> Standard Query Logic</label>
                </div>
                <div class="question">
                    <p>Question 2: Which SQL statement is used to retrieve data?</p>
                    <label><input type="radio" name="answer2" value="SELECT"> SELECT</label><br>
                    <label><input type="radio" name="answer2" value="INSERT"> INSERT</label><br>
                    <label><input type="radio" name="answer2" value="UPDATE"> UPDATE</label>
                </div>
                <div class="question">
                    <p>Question 3: Which clause is used to filter records?</p>
                    <label><input type="radio" name="answer3" value="WHERE"> WHERE</label><br>
                    <label><input type="radio" name="answer3" value="FROM"> FROM</label><br>
                    <label><input type="radio" name="answer3" value="GROUP BY"> GROUP BY</label>
                </div>
                <div class="question">
                    <p>Question 4: Which keyword is used to combine rows from two or more tables?</p>
                    <label><input type="radio" name="answer4" value="JOIN"> JOIN</label><br>
                    <label><input type="radio" name="answer4" value="UNION"> UNION</label><br>
                    <label><input type="radio" name="answer4" value="MERGE"> MERGE</label>
                </div>
                <div class="question">
                    <p>Question 5: Which constraint uniquely identifies each record?</p>
                    <label><input type="radio" name="answer5" value="Primary Key"> Primary Key</label><br>
                    <label><input type="radio" name="answer5" value="Foreign Key"> Foreign Key</label><br>
                    <label><input type="radio" name="answer5" value="Unique"> Unique</label>
                </div>
                <div class="question">
                    <p>Question 6: Which keyword removes duplicate records?</p>
                    <label><input type="radio" name="answer6" value="DISTINCT"> DISTINCT</label><br>
                    <label><input type="radio" name="answer6" value="UNIQUE"> UNIQUE</label><br>
                    <label><input type="radio" name="answer6" value="DIFFERENT"> DIFFERENT</label>
                </div>
                <div class="question">
                    <p>Question 7: Which clause is used to group rows?</p>
                    <label><input type="radio" name="answer7" value="GROUP BY"> GROUP BY</label><br>
                    <label><input type="radio" name="answer7" value="ORDER BY"> ORDER BY</label><br>
                    <label><input type="radio" name="answer7" value="HAVING"> HAVING</label>
                </div>
                <div class="question">
                    <p>Question 8: Which command removes all rows but keeps the table structure?</p>
                    <label><input type="radio" name="answer8" value="TRUNCATE"> TRUNCATE</label><br>
                    <label><input type="radio" name="answer8" value="DELETE"> DELETE</label><br>
                    <label><input type="radio" name="answer8" value="DROP"> DROP</label>
                </div>
                <div class="question">
                    <p>Question 9: What improves query performance?</p>
                    <label><input type="radio" name="answer9" value="INDEX"> INDEX</label><br>
                    <label><input type="radio" name="answer9" value="VIEW"> VIEW</label><br>
                    <label><input type="radio" name="answer9" value="TRIGGER"> TRIGGER</label>
                </div>
                <div class="question">
                    <p>Question 10: Which data type is used for variable-length strings?</p>
                    <label><input type="radio" name="answer10" value="VARCHAR"> VARCHAR</label><br>
                    <label><input type="radio" name="answer10" value="CHAR"> CHAR</label><br>
                    <label><input type="radio" name="answer10" value="TEXT"> TEXT</label>
                </div>
                <button type="submit" class="submit-btn">Submit</button>
            </form>

            <% if ("failed".equals(request.getParameter("status"))) { %>
                <p>Sorry, you did not pass the assessment. Please try again.</p>
            <% } %>
        <% } %>

        <% if (attempts >= 3 && !isPassed) { %>
            <p>You have used all your attempts. Please try again after 20 minutes.</p>
            <button class="retry-btn disabled">Retry</button>
        <% } else if (!isPassed) { %>
            <button class="retry-btn" onclick="location.reload()">Retry</button>
        <% } %>
    </div>
</body>
</html>