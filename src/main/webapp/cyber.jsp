<%@ page session="true" %>
<%@ page import="java.sql.*, java.util.*" %>
<%
    // Retrieve user details and status from session
    HttpSession sessionObj = request.getSession(false);
    String userName = sessionObj != null ? (String) sessionObj.getAttribute("userName") : "Student";
    String userEmail = sessionObj != null ? (String) sessionObj.getAttribute("userEmail") : null;
    boolean hasCyberSecurityCourse = false;
    boolean isPassed = false;
    double progressPercentage = 0;
    int userId = 0;
    int nextVideoIndex = 0;

    Connection conn = null;
    PreparedStatement pstmt = null;
    ResultSet rs = null;

    if (userEmail != null) {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/srovick", "root", "Anilp@2024");

            if (sessionObj != null) {
                String userCourse = (String) sessionObj.getAttribute("userCourse");
                String isPassStatus = "";
                userId = (int) sessionObj.getAttribute("userId");

                String query = "SELECT is_pass_status FROM registrations WHERE email = ?";
                pstmt = conn.prepareStatement(query);
                pstmt.setString(1, userEmail);
                rs = pstmt.executeQuery();

                if (rs.next()) {
                    isPassStatus = rs.getString("is_pass_status");
                }

                hasCyberSecurityCourse = userCourse != null && userCourse.contains("Cyber Security");
                isPassed = isPassStatus != null && isPassStatus.contains("CyberSecurityPass");

                query = "SELECT progress_percentage FROM course_progress WHERE user_id = ? AND course_name = 'CyberSecurity'";
                pstmt = conn.prepareStatement(query);
                pstmt.setInt(1, userId);
                rs = pstmt.executeQuery();

                if (rs.next()) {
                    progressPercentage = rs.getDouble("progress_percentage");
                }

                nextVideoIndex = (int) Math.floor(progressPercentage / 100 * 8);
                if (progressPercentage == 100) {
                    nextVideoIndex = 7;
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
    <title>CYBER SECURITY COURSE</title>
    <link rel="stylesheet" href="courses.css">
    <script src="logout.js"></script>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
</head>
<body>
    <div class="hamburger-menu" id="hamburgerMenu">
        <i class="fas fa-bars"></i>
    </div>
    <div class="backdrop" id="backdrop"></div>
    <div class="container">
        <div class="video-list" id="videoListContainer">
            <div class="course-header">
                <div class="course-title">CYBER SECURITY COURSE</div>
                <div class="progress-bar-container">
                    <div id="progressBar" class="progress-bar" style="width: <%= progressPercentage %>%;"></div>
                    <div id="progressPercentage" class="progress-percentage"><%= progressPercentage %>%</div>
                </div>
            </div>
            <div id="videoList"></div>
            <button id="assessmentButton" class="assessment-button <%= progressPercentage < 100 ? "disabled" : "" %>">Take Assessment</button>
            <button id="certificateButton" class="certificate-button <%= isPassed ? "" : "disabled" %>">Download Certificate</button>
            <button id="paymentButton" class="payment-button <%= hasCyberSecurityCourse ? "disabled" : "blink" %>">Make Payment to Unlock Full Course</button>
        </div>
        <div class="video-player-container" id="videoPlayerContainer"></div>
        <div class="assessment-container" id="assessmentContainer" style="display: none;">
            <iframe src="assets/quiz/cybersecurity_assessment.jsp" frameborder="0" style="width: 100%; height: 100%;"></iframe>
        </div>
    </div>
    <div class="bottom-buttons" id="bottomButtons">
        <button class="bottom-button" style="background-color:#17a2b8" onclick="window.location.href='index.jsp'">Back</button>
        <button class="bottom-button" style="background-color:#17a2b8" onclick="window.location.href='LearnTrack.jsp'">Learn Track</button>
    </div>

    <script>
    const videos = [
        { title: 'Introduction to Cyber Security', url: 'videos/cyber.mp4', isFree: true },
        { title: 'Cyber Security Basics', url: 'videos/cyber.mp4', isFree: true },
        { title: 'Advanced Cyber Security', url: 'videos/cyber.mp4', isFree: false },
        { title: 'Cyber Security Functions', url: 'videos/cyber.mp4', isFree: false },
        { title: 'Network Security', url: 'videos/cyber.mp4', isFree: false },
        { title: 'Cyber Security Management', url: 'videos/cyber.mp4', isFree: false },
        { title: 'Cyber Security Optimization', url: 'videos/cyber.mp4', isFree: false },
        { title: 'Cyber Security Integration', url: 'videos/cyber.mp4', isFree: false }
    ];

    const videoList = document.getElementById('videoList');
    const videoPlayerContainer = document.getElementById('videoPlayerContainer');
    const progressBar = document.getElementById('progressBar');
    const progressPercentageDisplay = document.getElementById('progressPercentage');
    const paymentButton = document.getElementById('paymentButton');
    const assessmentButton = document.getElementById('assessmentButton');
    const certificateButton = document.getElementById('certificateButton');
    const hamburgerMenu = document.getElementById('hamburgerMenu');
    const videoListContainer = document.getElementById('videoListContainer');
    const assessmentContainer = document.getElementById('assessmentContainer');
    const backdrop = document.getElementById('backdrop');
    const bottomButtons = document.getElementById('bottomButtons');

    const userHasCyberSecurityCourse = <%= hasCyberSecurityCourse %>;
    const userIsPassed = <%= isPassed %>;
    let progressPercentage = <%= progressPercentage %>;
    let completedVideos = Math.floor((progressPercentage / 100) * videos.length);
    const totalVideos = videos.length;
    let allVideosWatched = progressPercentage === 100;

    function renderVideos() {
        videoList.innerHTML = '';
        videos.forEach((video, index) => {
            const videoItem = document.createElement('div');
            videoItem.className = 'video-item';
            videoItem.textContent = video.title;

            if (!video.isFree && !userHasCyberSecurityCourse) {
                videoItem.classList.add('locked');
            } else if (index < completedVideos) {
                videoItem.classList.add('completed');
            }

            videoItem.addEventListener('click', () => handleVideoSelect(index));
            videoList.appendChild(videoItem);
        });
    }

    function handleVideoSelect(index) {
        const video = videos[index];

        if (!video.isFree && !userHasCyberSecurityCourse) {
            alert('This video is locked. Please make a payment to access it.');
            handleVideoSelect(0);
            return;
        }

        videoPlayerContainer.innerHTML = '';
        const videoTitle = document.createElement('div');
        videoTitle.className = 'video-title';
        videoTitle.textContent = video.title;
        const videoElement = document.createElement('video');
        videoElement.id = 'videoElement';
        videoElement.controls = true;
        videoElement.setAttribute('controlsList', 'nodownload');
        videoElement.src = video.url;

        videoPlayerContainer.appendChild(videoTitle);
        videoPlayerContainer.appendChild(videoElement);

        if (video.isFree || userHasCyberSecurityCourse) {
            videoElement.play().catch(error => {
                console.error('Failed to play video:', error);
            });

            videoElement.addEventListener('ended', () => {
                if (!allVideosWatched) {
                    updateProgress(index);
                }
            }, { once: true });
        } else {
            alert('This video is locked. Please make a payment to access it.');
        }
    }

    function updateProgress(index) {
        if (index === completedVideos) {
            completedVideos = index + 1;
            const newProgressPercentage = Math.min(100, (completedVideos / totalVideos) * 100);
            if (progressPercentage < 100) {
                progressPercentage = newProgressPercentage;
            }
            progressBar.style.width = `${progressPercentage}%`;
            progressPercentageDisplay.textContent = `${progressPercentage.toFixed(2)}%`;

            fetch('updateProgress', {
                method: 'POST',
                headers: {
                    'Content-Type': 'application/json'
                },
                body: JSON.stringify({
                    userId: <%= userId %>,
                    courseName: 'CyberSecurity',
                    progressPercentage: progressPercentage
                })
            }).then(response => response.json())
              .then(data => {
                  console.log(data);
                  if (progressPercentage === 100) {
                      assessmentButton.classList.remove('disabled');
                      assessmentButton.disabled = false;
                      allVideosWatched = true;
                  }
                  renderVideos();
                  if (index + 1 < totalVideos) {
                      window.location.href = `cyber.jsp?nextVideoIndex=${index + 1}`;
                  } else {
                      alert('All videos completed.');
                  }
              })
              .catch(error => console.error('Error:', error));
        } else {
            alert('Please watch the videos in order.');
        }
    }

    renderVideos();

    paymentButton.addEventListener('click', () => {
        if (!userHasCyberSecurityCourse) {
            window.location.href = 'second_payment.jsp';
        }
    });

    assessmentButton.addEventListener('click', () => {
        if (progressPercentage === 100) {
            videoPlayerContainer.style.display = 'none';
            assessmentContainer.style.display = 'flex';
            assessmentButton.style.backgroundColor = '#4caf50';
            videoListContainer.classList.remove('open');
            backdrop.classList.remove('show');
            hamburgerMenu.disabled = false;
        } else {
            alert('Complete all the videos to take the assessment.');
        }
    });

    certificateButton.addEventListener('click', () => {
        if (userIsPassed) {
            window.location.href = `assets/certificate/certificate.jsp?course=CyberSecurity`;
        } else {
            alert('Pass the assessment to download the certificate.');
        }
    });

    hamburgerMenu.addEventListener('click', () => {
        hamburgerMenu.disabled = true;
        videoListContainer.classList.toggle('open');
        backdrop.classList.toggle('show');
        if (window.innerWidth <= 768) {
            bottomButtons.style.display = videoListContainer.classList.contains('open') ? 'none' : 'flex';
        }
    });

    backdrop.addEventListener('click', () => {
        videoListContainer.classList.remove('open');
        backdrop.classList.remove('show');
        hamburgerMenu.disabled = false;
        if (window.innerWidth <= 768) {
            bottomButtons.style.display = 'flex';
        }
    });

    window.onload = () => {
        if (allVideosWatched) {
            handleVideoSelect(totalVideos - 1);
        } else {
            document.getElementById('assessmentContainer').style.display = 'none';
            handleVideoSelect(<%= nextVideoIndex %>);
        }
    };

    document.querySelectorAll('.video-item, .assessment-button, .certificate-button, .payment-button').forEach(element => {
        element.addEventListener('click', () => {
            videoListContainer.classList.remove('open');
            backdrop.classList.remove('show');
            hamburgerMenu.disabled = false;
            if (window.innerWidth <= 768) {
                bottomButtons.style.display = 'flex';
            }
        });
    });
    </script>

    <script>
        document.addEventListener("keydown", function (e) {
            if ((e.key === "PrintScreen" || e.key === "Snapshot") || (e.metaKey && e.shiftKey && e.key === "4")) {
                e.preventDefault();
                alert("Print Screen is disabled on this page.");
            }
        });

        document.addEventListener("contextmenu", function (e) {
            e.preventDefault();
            alert("Right-click is disabled on this page.");
        });

        document.addEventListener("copy", function (e) {
            e.preventDefault();
            alert("Copying is disabled on this page.");
        });

        document.addEventListener("paste", function (e) {
            e.preventDefault();
            alert("Pasting is disabled on this page.");
        });

        document.addEventListener("keydown", function (e) {
            if ((e.ctrlKey || e.metaKey) && (e.key === "p" || e.key === "P" || e.key === "u" || e.key === "U")) {
                e.preventDefault();
                alert("Keyboard shortcuts are disabled on this page.");
            }
        });

        const blackScreen = document.createElement("div");
        blackScreen.style.position = "fixed";
        blackScreen.style.top = "0";
        blackScreen.style.left = "0";
        blackScreen.style.width = "100%";
        blackScreen.style.height = "100%";
        blackScreen.style.backgroundColor = "black";
        blackScreen.style.zIndex = "9999";
        blackScreen.style.display = "none";
        document.body.appendChild(blackScreen);

        document.addEventListener("visibilitychange", function () {
            if (document.visibilityState === "hidden") {
                blackScreen.style.display = "block";
            } else {
                blackScreen.style.display = "none";
            }
        });

        document.addEventListener("dragstart", function (e) {
            e.preventDefault();
            alert("Dragging and dropping is disabled on this page.");
        });
    </script>
</body>
</html>