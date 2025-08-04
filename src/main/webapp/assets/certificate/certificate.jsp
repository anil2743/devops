<%@ page session="true" %>

<%@ page import="java.sql.*, java.util.*" %>

<%

    // Retrieve user details from session

    HttpSession sessionObj = request.getSession(false);

    String userName = sessionObj != null ? (String) sessionObj.getAttribute("userName") : "Student";

    String userEmail = sessionObj != null ? (String) sessionObj.getAttribute("userEmail") : null;

    String userCourse = request.getParameter("course") != null ? request.getParameter("course") : "Course";

    String currentDate = new java.text.SimpleDateFormat("yyyy-MM-dd").format(new java.util.Date());

    String certificateId = "";



    // Database connection

    Connection conn = null;

    PreparedStatement pstmt = null;

    ResultSet rs = null;



    if (userEmail != null) {

        try {

            Class.forName("com.mysql.cj.jdbc.Driver");

            conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/srovick", "root", "Anilp@2024");



            // Check if the user has a certificate ID

            String query = "SELECT certificate_id, fullname FROM registrations WHERE email = ?";

            pstmt = conn.prepareStatement(query);

            pstmt.setString(1, userEmail);

            rs = pstmt.executeQuery();



            if (rs.next()) {

                certificateId = rs.getString("certificate_id");

                userName = rs.getString("fullname");

            } else {

                // Generate a new certificate ID if it doesn't exist

                certificateId = "CERT-" + java.util.UUID.randomUUID().toString().substring(0, 8).toUpperCase();

                // Update the database with the new certificate ID

                String updateQuery = "UPDATE registrations SET certificate_id = ? WHERE email = ?";

                pstmt = conn.prepareStatement(updateQuery);

                pstmt.setString(1, certificateId);

                pstmt.setString(2, userEmail);

                pstmt.executeUpdate();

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



<!DOCTYPE html>

<html lang="en">

<head>

    <meta charset="UTF-8">

    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Certificate of Completion</title>
   
    <style>

        body {

            font-family: 'Arial', sans-serif;

            text-align: center;

            margin: 0;

            padding: 0;

        }

        .certificate-container {

            padding: 20px;

        }

        .certificate {

            border: 10px solid #ff9800; /* Orange border */

            padding: 40px;

            background-color: #fff;

            max-width: 900px;

            margin: 20px auto;

            position: relative;

            text-align: left;

            box-shadow: 0 4px 10px rgba(0, 0, 0, 0.1);

            background: url('certificateframe.png') no-repeat center center; /* Center the image */

            background-size: 100% 100%; /* Stretch the image to fit */

        }

        .header {

            display: flex;

            justify-content: space-between;

            align-items: center;

            margin-bottom: 20px;

        }

        .header img {

            height: 80px;

            background: url('') no-repeat center center; 

            

        }

        .content {

            text-align: center;

        }

        .title {

            font-size: 36px;

            font-weight: bold;

            color: #ff9800;

            margin-bottom: 10px;

        }

        .sub-title {

            font-size: 24px;

            color: #333;

        }

        .student-name {

            font-size: 28px;

            font-weight: bold;

            color: #ff9800;

            margin: 20px 0;

        }

        .course-name {

            font-size: 24px;

            font-weight: bold;

            color: #555;

            margin: 10px 0;

        }

        .date, .certificate-id {

            font-size: 16px;

            color: #777;

        }

        .signature {

            text-align: right;

            margin-top: 30px;

            margin-right: 20px;

        }

        .signature img {

            height: 60px;

        }

        .footer {

            margin-top: 30px;

            font-size: 14px;

            color: #777;

        }

        

        .download-btn {

            margin: 20px auto;

            padding: 10px 20px;

            font-size: 16px;

            font-weight: bold;

            color: white;

            background-color: #ff9800; /* Orange background */

            border: none;

            border-radius: 5px;

            cursor: pointer;

            box-shadow: 0 4px 10px rgba(0, 0, 0, 0.2);

        }



        .download-btn:hover {

            background-color: #e68900; /* Darker orange on hover */

        }

    </style>

    <script src="https://cdnjs.cloudflare.com/ajax/libs/html2canvas/1.4.1/html2canvas.min.js"></script>

    <script src="https://cdnjs.cloudflare.com/ajax/libs/jspdf/2.4.0/jspdf.umd.min.js"></script>

</head>

<body>

    <div class="certificate-container">

        <div class="certificate" id="certificate">

            <div class="header">

               <!--   <img src="nosrovick_certificate_logo.jpg" alt="Logo 1">----->

              

            </div>

            <div class="content">

                <p class="title">Certificate of Completion</p>

                <p class="sub-title">This is to certify that</p>

                <p class="student-name"><%= userName %></p>

                <p class="sub-title">has successfully completed the course</p>

                <p class="course-name"><%= userCourse %></p>

                <p class="date">Date: <%= currentDate %></p>

                <p class="certificate-id">Certificate ID: <%= certificateId %></p>
            </div>
            <div class="signature">

                <p>Authorized Signature</p>

                <img src="path_to_signature_image.png" alt="Signature">

            </div>

            <div class="footer">

               <p style="font-size:20px;">Powered by <span style="color:brown;font-weight:bold;">ZIKKI</span></p>

            </div>

        </div>

        <!-- Download Button -->

        <button class="download-btn" onclick="downloadCertificate()">Download Certificate</button>

    </div>

    <script>

        function downloadCertificate() {

            html2canvas(document.getElementById('certificate')).then((canvas) => {

                const imgData = canvas.toDataURL('image/png');

                const { jsPDF } = window.jspdf;

                const doc = new jsPDF('landscape');

                doc.addImage(imgData, 'PNG', 10, 10, 280, 190);

                doc.save('certificate.pdf');

            });

        }

    </script>

</body>

</html>