<%@ page session="true" %>
<%@ page import="java.sql.*, java.util.*" %>

<%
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

            isPassed = isPassStatus != null && isPassStatus.contains("DataAnalysisPass");

            if ("POST".equalsIgnoreCase(request.getMethod())) {
                String[] correctAnswers = {"Data Collection", "Exploratory Data Analysis", "To present data in a visual form", "R", "Predicting a dependent variable", "To categorize data into predefined classes", "Grouping similar data points", "Principal Component Analysis", "Tableau", "Analyzing complex patterns"};
                score = 0;
                String[] userAnswers = new String[TOTAL_QUESTIONS]; // Array to store user answers

                for (int i = 1; i <= TOTAL_QUESTIONS; i++) {
                    String answer = request.getParameter("answer" + i);
                    userAnswers[i - 1] = answer != null ? answer : "No answer provided"; // Ensure no null values

                    if (answer != null && answer.equals(correctAnswers[i - 1])) {
                        score++;
                    }
                }

                int percentage = (score * 100) / TOTAL_QUESTIONS;
                isPassed = percentage >= PASS_PERCENTAGE;
                attempts++;

                // Update session attributes
                sessionObj.setAttribute("attempts", attempts);
                sessionObj.setAttribute("isPassed", isPassed);
                sessionObj.setAttribute("lastAttemptTime", new java.text.SimpleDateFormat("yyyy-MM-dd HH:mm:ss").format(new java.util.Date()));
                sessionObj.setAttribute("answers", userAnswers); // Store user answers in session
                sessionObj.setAttribute("score", score);

                // Update is_pass_status in the database
                if (isPassed) {
                    if (isPassStatus == null) {
                        isPassStatus = "DataAnalysisPass";
                    } else if (!isPassStatus.contains("DataAnalysisPass")) {
                        isPassStatus += ",DataAnalysisPass";
                    }
                } else {
                    if (isPassStatus == null) {
                        isPassStatus = "DataAnalysisFail";
                    } else if (!isPassStatus.contains("DataAnalysisFail")) {
                        isPassStatus += ",DataAnalysisFail";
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

                response.sendRedirect("dataanalysis_assessment.jsp?status=" + (isPassed ? "passed" : "failed"));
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
    <title>Data Analysis Assessment</title>
    <script src="disablekeys.js"></script>
     <style>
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
           body {
               padding: 15px;
           }
           .container {
               padding: 15px;
           }
           .question {
               font-size: 14px;
           }
           .submit-btn, .retry-btn {
               padding: 8px 16px;
               font-size: 14px;
           }
       }
       @media (max-width: 480px) {
           body {
               padding: 10px;
           }
           .container {
               padding: 10px;
           }
           .question {
               font-size: 12px;
           }
           .submit-btn, .retry-btn {
               padding: 6px 12px;
               font-size: 12px;
           }
       }
   </style>
</head>
<body>
    <div class="container">
        <h1>Data Analysis Assessment</h1>
        <p>Hello, <%= userName %>. You have <%= 3 - attempts %> attempts left to pass this assessment.</p>

        <% if (isPassed) { %>
            <div class="congrats-message">
                <h2>Congratulations!</h2>
                <p>You have passed the assessment.</p>
                <p>Please refresh the page to download your certificate of course completion.</p>
            </div>
        <% } else { %>
            <p>Your current score is <%= score %> out of <%= TOTAL_QUESTIONS %>.</p>
            <form action="dataanalysis_assessment.jsp" method="post">
                <div class="question">
                    <p>Question 1: What is the first step in data analysis?</p>
                    <label><input type="radio" name="answer1" value="Data Cleaning"> Data Cleaning</label><br>
                    <label><input type="radio" name="answer1" value="Data Collection"> Data Collection</label><br>
                    <label><input type="radio" name="answer1" value="Data Visualization"> Data Visualization</label>
                </div>
                <div class="question">
                    <p>Question 2: What is EDA?</p>
                    <label><input type="radio" name="answer2" value="Exploratory Data Analysis"> Exploratory Data Analysis</label><br>
                    <label><input type="radio" name="answer2" value="Explanatory Data Analysis"> Explanatory Data Analysis</label><br>
                    <label><input type="radio" name="answer2" value="Extensive Data Analysis"> Extensive Data Analysis</label>
                </div>
                <div class="question">
                    <p>Question 3: What is the purpose of data visualization?</p>
                    <label><input type="radio" name="answer3" value="To present data in a visual form"> To present data in a visual form</label><br>
                    <label><input type="radio" name="answer3" value="To clean data"> To clean data</label><br>
                    <label><input type="radio" name="answer3" value="To analyze data"> To analyze data</label>
                </div>
                <div class="question">
                    <p>Question 4: What is a common tool for statistical analysis?</p>
                    <label><input type="radio" name="answer4" value="R"> R</label><br>
                    <label><input type="radio" name="answer4" value="Python"> Python</label><br>
                    <label><input type="radio" name="answer4" value="Java"> Java</label>
                </div>
                <div class="question">
                    <p>Question 5: What is regression used for in data analysis?</p>
                    <label><input type="radio" name="answer5" value="Predicting a dependent variable"> Predicting a dependent variable</label><br>
                    <label><input type="radio" name="answer5" value="Classifying data"> Classifying data</label><br>
                    <label><input type="radio" name="answer5" value="Clustering data"> Clustering data</label>
                </div>
                <div class="question">
                    <p>Question 6: What is the purpose of classification in machine learning?</p>
                    <label><input type="radio" name="answer6" value="To categorize data into predefined classes"> To categorize data into predefined classes</label><br>
                    <label><input type="radio" name="answer6" value="To find patterns in data"> To find patterns in data</label><br>
                    <label><input type="radio" name="answer6" value="To group similar data points"> To group similar data points</label>
                </div>
                <div class="question">
                    <p>Question 7: What is clustering used for in data analysis?</p>
                    <label><input type="radio" name="answer7" value="Grouping similar data points"> Grouping similar data points</label><br>
                    <label><input type="radio" name="answer7" value="Predicting a dependent variable"> Predicting a dependent variable</label><br>
                    <label><input type="radio" name="answer7" value="Cleaning data"> Cleaning data</label>
                </div>
                <div class="question">
                    <p>Question 8: What is PCA used for in data analysis?</p>
                    <label><input type="radio" name="answer8" value="Principal Component Analysis"> Principal Component Analysis</label><br>
                    <label><input type="radio" name="answer8" value="Partial Component Analysis"> Partial Component Analysis</label><br>
                    <label><input type="radio" name="answer8" value="Primary Component Analysis"> Primary Component Analysis</label>
                </div>
                <div class="question">
                    <p>Question 9: What is a common tool for data visualization?</p>
                    <label><input type="radio" name="answer9" value="Tableau"> Tableau</label><br>
                    <label><input type="radio" name="answer9" value="Excel"> Excel</label><br>
                    <label><input type="radio" name="answer9" value="SPSS"> SPSS</label>
                </div>
                <div class="question">
                    <p>Question 10: What is deep learning used for in data analysis?</p>
                    <label><input type="radio" name="answer10" value="Analyzing complex patterns"> Analyzing complex patterns</label><br>
                    <label><input type="radio" name="answer10" value="Cleaning data"> Cleaning data</label><br>
                    <label><input type="radio" name="answer10" value="Visualizing data"> Visualizing data</label>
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