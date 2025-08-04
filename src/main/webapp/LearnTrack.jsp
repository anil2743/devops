<%@ page session="true" %>
<%@ page import="java.sql.*, java.util.*" %>
<%
    // Retrieve user details from session
    HttpSession sessionObj = request.getSession(false);
    int userId = sessionObj != null ? (int) sessionObj.getAttribute("userId") : 0;
    String userName = sessionObj != null ? (String) sessionObj.getAttribute("userName") : "Student";

    List<Map<String, Object>> courses = new ArrayList<>();
    Connection conn = null;
    PreparedStatement pstmt = null;
    ResultSet rs = null;

    if (userId != 0) {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/srovick", "root", "Anilp@2024");

            String query = "SELECT course_name, progress_percentage, start_date, last_updated FROM course_progress WHERE user_id = ?";
            pstmt = conn.prepareStatement(query);
            pstmt.setInt(1, userId);
            rs = pstmt.executeQuery();

            Set<String> uniqueCourseNames = new HashSet<>();

            while (rs.next()) {
                String courseName = rs.getString("course_name");
                if (uniqueCourseNames.add(courseName)) {
                    Map<String, Object> course = new HashMap<>();
                    course.put("course_name", courseName);
                    course.put("progress_percentage", rs.getInt("progress_percentage"));
                    course.put("start_date", rs.getTimestamp("start_date"));
                    course.put("last_updated", rs.getTimestamp("last_updated"));
                    courses.add(course);
                }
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
    <title>Zikkii Education</title>
    <link rel="stylesheet" type="text/css" href="css/style.css">
    <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/4.0.0/css/bootstrap.min.css" integrity="sha384-Gn5384xqQ1aoWXA+058RXPxPg6fy4IWvTNh0E263XmFcJlSAwiGgFAW/dAiS6JXm" crossorigin="anonymous">
    <script src='https://kit.fontawesome.com/a076d05399.js' crossorigin='anonymous'></script>
    <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.5.1/jquery.min.js"></script>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/popper.js/1.12.9/umd/popper.min.js" integrity="sha384-ApNbgh9B+Y1QKtv3Rn7W3mgPxhU9K/ScQsAP7hUibX39j7fakFPskvXusvfa0b4Q" crossorigin="anonymous"></script>
    <script src="https://maxcdn.bootstrapcdn.com/bootstrap/4.0.0/js/bootstrap.min.js" integrity="sha384-JZR6Spejh4U02d8jOt6vLEHfe/JQGiRRSQQxSfFWpi1MquVdAyjUar5+76PVCmYl" crossorigin="anonymous"></script>
    <style>
        @import url('https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600&display=swap');

        .container-body {
            font-family: 'Poppins', sans-serif;
            background: linear-gradient(135deg, #e0eafc, #cfdef3);
            margin: 0;
            padding: 40px 0;
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: flex-start;
        }
        .container {
            width: 90%;
            max-width: 1200px;
            text-align: center;
        }
        .header {
            background: linear-gradient(45deg, #6a11cb, #2575fc);
            color: white;
            padding: 30px;
            border-radius: 15px;
            box-shadow: 0 8px 20px rgba(0, 0, 0, 0.15);
            margin-bottom: 40px;
            position: relative;
            overflow: hidden;
        }
        .header::before {
            content: '';
            position: absolute;
            top: -50%;
            left: -50%;
            width: 200%;
            height: 200%;
            background: radial-gradient(circle, rgba(255, 255, 255, 0.2), transparent);
            animation: glow 5s infinite;
        }
        .header h1 {
            margin: 0;
            font-size: 36px;
            font-weight: 600;
            position: relative;
            z-index: 1;
        }
        .header h2 {
            margin: 10px 0 0;
            font-weight: 300;
            font-size: 20px;
            position: relative;
            z-index: 1;
        }
        .courses {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
            gap: 25px;
        }
        .course-card {
            background: white;
            border-radius: 15px;
            padding: 20px;
            box-shadow: 0 6px 15px rgba(0, 0, 0, 0.1);
            transition: transform 0.4s ease, box-shadow 0.4s ease;
            cursor: pointer;
            position: relative;
            overflow: hidden;
        }
        .course-card:hover {
            transform: scale(1.05);
            box-shadow: 0 12px 25px rgba(0, 0, 0, 0.2);
        }
        .course-card::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 5px;
            background: linear-gradient(to right, #ff7e5f, #feb47b);
            border-radius: 15px 15px 0 0;
        }
        .course-card h3 {
            font-size: 22px;
            color: #2c3e50;
            margin: 10px 0;
            font-weight: 600;
        }
        .course-card p {
            font-size: 14px;
            color: #7f8c8d;
            margin: 5px 0;
        }
        .progress-circle {
            position: relative;
            width: 80px;
            height: 80px;
            margin: 20px auto;
        }
        .progress-circle svg {
            width: 100%;
            height: 100%;
            transform: rotate(-90deg);
        }
        .progress-circle .circle-bg {
            fill: none;
            stroke: #e0e0e0;
            stroke-width: 8;
        }
        .progress-circle .circle-progress {
            fill: none;
            stroke: #00c4cc;
            stroke-width: 8;
            stroke-linecap: round;
            transition: stroke-dasharray 1s ease;
        }
        .progress-circle span {
            position: absolute;
            top: 50%;
            left: 50%;
            transform: translate(-50%, -50%);
            font-size: 18px;
            font-weight: bold;
            color: #00c4cc;
        }
        @keyframes glow {
            0% { transform: translate(0, 0); }
            50% { transform: translate(20%, 20%); }
            100% { transform: translate(0, 0); }
        }
        @media (max-width: 768px) {
            .header h1 { font-size: 28px; }
            .header h2 { font-size: 16px; }
            .course-card { padding: 15px; }
        }
        
        .navbar-brand img {
    height: 2em;
    width: 6em;
    margin-right: 10px;
    animation: float 2s ease-in-out infinite; /* Continuous floating effect */
}

@keyframes float {
    0% {
        transform: translateY(0);
    }
    50% {
        transform: translateY(-5px); /* Moves up slightly */
    }
    100% {
        transform: translateY(0); /* Returns to original position */
    }
}
        
    </style>
</head>
<body>
<nav class="navbar navbar-expand-lg navbar-light sticky-top customnav" style="font-size:20px;background-color: #fff;" >
 <a href=index.jsp style ="text-align:center;font-size:30px; font-weight:bold; color:black;"> Zikkii Education</a>
  <button class="navbar-toggler" type="button" data-toggle="collapse" data-target="#navbarSupportedContent" aria-controls="navbarSupportedContent" aria-expanded="false" aria-label="Toggle navigation">
    <span class="navbar-toggler-icon"></span>
  </button>
  <div class="collapse navbar-collapse customdrop" id="navbarSupportedContent">
    <ul class="navbar-nav ml-auto">
      <li class="nav-item">
        <a class="nav-link" href="index.jsp">
          <b>Home</b><span class="sr-only"></span></a>
      </li>
      <li class="nav-item">
        <a class="nav-link" href="services.jsp">
          <b>Services</b><span class="sr-only"></span></a>
      </li>
      <li class="nav-item">
         <a class="nav-link" href="about.jsp">
          <b>About Us</b><span class="sr-only"></span></a>
      </li>
      <li class="nav-item">
        <a class="nav-link" href="contact.jsp">
         <b>Contact Us</b><span class="sr-only">(current)</span></a>
      </li>
      <li class="nav-item">
        <a class="nav-link" id="active" href="LearnTrack.jsp">
          <b>Learn Track</b><span class="sr-only"></span></a>
      </li>
      <li class="nav-item">
        <a class="nav-link" id="logout-btn" href="logout.jsp">
          <b>Logout</b></a>
      </li>
     </ul>
  </div>
</nav>

<div class="container-body">
    <div class="container">
        <div class="header">
            <h1>Welcome</h1>
            <h1><%= userName %>!</h1>
            <h2>Your Learning Journey</h2>
        </div>
        <div class="courses">
            <% if (courses.isEmpty()) { %>
                <p style="font-size: 18px; color: #7f8c8d;">No courses found. Start your learning today!</p>
            <% } else { %>
                <% for (Map<String, Object> course : courses) { 
                    String courseName = course.get("course_name").toString().toLowerCase();
                    String coursePage = courseName.equals("cybersecurity") ? "cyber.jsp" : 
                                        courseName.equals("dataanalysis") ? "data_analysis.jsp" : 
                                        courseName + ".jsp";
                    int progress = (int) course.get("progress_percentage");
                    double circumference = 2 * Math.PI * 36; // Radius = 36 for SVG circle
                    double progressLength = (progress / 100.0) * circumference;
                %>
                    <div class="course-card" onclick="window.location.href='<%= coursePage %>'">
                        <h3><%= course.get("course_name") %></h3>
                        <p>Started: <%= course.get("start_date") %></p>
                        <p>Last Updated: <%= course.get("last_updated") %></p>
                        <div class="progress-circle">
                            <svg>
                                <circle class="circle-bg" cx="40" cy="40" r="36"></circle>
                                <circle class="circle-progress" cx="40" cy="40" r="36" stroke-dasharray="<%= progressLength %> <%= circumference %>"></circle>
                            </svg>
                            <span><%= progress %>%</span>
                        </div>
                    </div>
                <% } %>
            <% } %>
        </div>
    </div>
</div>

<script>
    document.addEventListener("DOMContentLoaded", function() {
        const circles = document.querySelectorAll('.circle-progress');
        circles.forEach(circle => {
            const dashArray = circle.getAttribute('stroke-dasharray').split(' ');
            const fullLength = parseFloat(dashArray[1]);
            circle.setAttribute('stroke-dasharray', `0 ${fullLength}`);
            setTimeout(() => {
                circle.setAttribute('stroke-dasharray', `${dashArray[0]} ${fullLength}`);
            }, 100);
        });
    });
</script>

</body>
</html>