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
           isPassed = isPassStatus != null && isPassStatus.contains("FullstackPass");
           if ("POST".equalsIgnoreCase(request.getMethod())) {
               String[] correctAnswers = {"A programming language", "James Gosling", "Oracle", ".class", "Pointer", "Boolean", "start()", "Remote", "JDB", "int"};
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
                       isPassStatus = "FullstackPass";
                   } else if (!isPassStatus.contains("FullstackPass")) {
                       isPassStatus += ",FullstackPass";
                   }
               } else {
                   if (isPassStatus == null) {
                       isPassStatus = "FullstackFail";
                   } else if (!isPassStatus.contains("FullstackFail")) {
                       isPassStatus += ",FullstackFail";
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
               response.sendRedirect("fullstack_assessment.jsp?status=" + (isPassed ? "passed" : "failed"));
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
   <title>Fullstack Assessment</title>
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
       <h1>Fullstack Assessment</h1>
       <p>Hello, <%= userName %>. You have <%= 3 - attempts %> attempts left to pass this assessment.</p>
       <% if (isPassed) { %>
           <div class="congrats-message">
               <h2>Congratulations!</h2>
               <p>You have passed the assessment.</p>
               <p>Please refresh the page to download your certificate of course completion.</p>
           </div>
       <% } else { %>
           <p>Your current score is <%= score %> out of <%= TOTAL_QUESTIONS %>.</p>
           <form action="fullstack_assessment.jsp" method="post">
               <div class="question">
                   <p>Question 1: What is Java?</p>
                   <label><input type="radio" name="answer1" value="A programming language"> A programming language</label><br>
                   <label><input type="radio" name="answer1" value="A coffee brand"> A coffee brand</label><br>
                   <label><input type="radio" name="answer1" value="An operating system"> An operating system</label>
               </div>
               <div class="question">
                   <p>Question 2: Who developed Java?</p>
                   <label><input type="radio" name="answer2" value="James Gosling"> James Gosling</label><br>
                   <label><input type="radio" name="answer2" value="Bjarne Stroustrup"> Bjarne Stroustrup</label><br>
                   <label><input type="radio" name="answer2" value="Guido van Rossum"> Guido van Rossum</label>
               </div>
               <div class="question">
                   <p>Question 3: Which company owns Java?</p>
                   <label><input type="radio" name="answer3" value="Oracle"> Oracle</label><br>
                   <label><input type="radio" name="answer3" value="Microsoft"> Microsoft</label><br>
                   <label><input type="radio" name="answer3" value="Google"> Google</label>
               </div>
               <div class="question">
                   <p>Question 4: What is the extension of Java bytecode files?</p>
                   <label><input type="radio" name="answer4" value=".class"> .class</label><br>
                   <label><input type="radio" name="answer4" value=".java"> .java</label><br>
                   <label><input type="radio" name="answer4" value=".js"> .js</label>
               </div>
               <div class="question">
                   <p>Question 5: Which of the following is not a Java feature?</p>
                   <label><input type="radio" name="answer5" value="Dynamic"> Dynamic</label><br>
                   <label><input type="radio" name="answer5" value="Architecture Neutral"> Architecture Neutral</label><br>
                   <label><input type="radio" name="answer5" value="Pointer"> Pointer</label>
               </div>
               <div class="question">
                   <p>Question 6: Which of these is not a Java keyword?</p>
                   <label><input type="radio" name="answer6" value="static"> static</label><br>
                   <label><input type="radio" name="answer6" value="Boolean"> Boolean</label><br>
                   <label><input type="radio" name="answer6" value="void"> void</label>
               </div>
               <div class="question">
                   <p>Question 7: Which method is used to start a thread execution?</p>
                   <label><input type="radio" name="answer7" value="start()"> start()</label><br>
                   <label><input type="radio" name="answer7" value="init()"> init()</label><br>
                   <label><input type="radio" name="answer7" value="run()"> run()</label>
               </div>
               <div class="question">
                   <p>Question 8: Which of the following is a marker interface?</p>
                   <label><input type="radio" name="answer8" value="Runnable"> Runnable</label><br>
                   <label><input type="radio" name="answer8" value="Remote"> Remote</label><br>
                   <label><input type="radio" name="answer8" value="Readable"> Readable</label>
               </div>
               <div class="question">
                   <p>Question 9: Which of the following is used to find and fix bugs in the Java programs?</p>
                   <label><input type="radio" name="answer9" value="JVM"> JVM</label><br>
                   <label><input type="radio" name="answer9" value="JRE"> JRE</label><br>
                   <label><input type="radio" name="answer9" value="JDB"> JDB</label>
               </div>
               <div class="question">
                   <p>Question 10: What is the return type of the hashCode() method in the Object class?</p>
                   <label><input type="radio" name="answer10" value="int"> int</label><br>
                   <label><input type="radio" name="answer10" value="Object"> Object</label><br>
                   <label><input type="radio" name="answer10" value="long"> long</label>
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

