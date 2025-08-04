<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Authentication Required</title>
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
</head>
<body>
    <script>
        document.addEventListener("DOMContentLoaded", function() {
            let timeLeft = 5; // 5 seconds countdown
            const timerInterval = setInterval(() => {
                timeLeft--;
                if (timeLeft >= 0) {
                    document.getElementById('timer').innerHTML = `Redirecting in ${timeLeft} seconds...`;
                }
            }, 1000);

            Swal.fire({
                icon: 'warning',
                title: 'Access Denied!',
                text: 'Please sign in to proceed.',
                html: '<div id="timer">Redirecting in 5 seconds...</div>',
                confirmButtonText: 'OK',
                confirmButtonColor: '#d33',
                allowOutsideClick: false,
                timer: 5000, // 5 seconds in milliseconds
                timerProgressBar: true,
                didOpen: () => {
                    // No additional setup needed since we're using timer
                },
                willClose: () => {
                    clearInterval(timerInterval); // Stop the timer when the popup closes
                }
            }).then((result) => {
                // Redirect whether OK is clicked or timer runs out
                window.location.href = "login.jsp?error=Please sign in to proceed.";
            });

            // Ensure redirect happens after 5 seconds even if user doesn't interact
            setTimeout(() => {
                window.location.href = "login.jsp?error=Please sign in to proceed.";
            }, 5000);
        });
    </script>
</body>
</html>