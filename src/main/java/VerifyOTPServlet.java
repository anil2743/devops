import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.Cookie;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.nio.charset.StandardCharsets;
import java.net.URLDecoder;
import java.net.URLEncoder;

@WebServlet("/VerifyOTPServlet")
public class VerifyOTPServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String enteredOtp = request.getParameter("otp");

        // Validate OTP input
        if (enteredOtp == null || enteredOtp.isEmpty()) {
            response.getWriter().write("OTP is missing. Please try again.");
            return;
        }

        // Retrieve email from cookies
        String email = null;
        Cookie[] cookies = request.getCookies();
        if (cookies != null) {
            for (Cookie cookie : cookies) {
                if ("userEmail".equals(cookie.getName())) {
                    email = URLDecoder.decode(cookie.getValue(), StandardCharsets.UTF_8.toString());
                    break;
                }
            }
        }

        if (email == null) {
            response.getWriter().write("Email is missing. Please try again.");
            return;
        }

        // Load JDBC driver
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
        } catch (ClassNotFoundException e) {
            e.printStackTrace();
            response.getWriter().write("Database driver not found.");
            return;
        }

        // Verify OTP
        try (Connection connection = DriverManager.getConnection("jdbc:mysql://localhost:3306/srovick", "root", "Anilp@2024");
             PreparedStatement statement = connection.prepareStatement("SELECT otp, id FROM registrations WHERE email = ?")) {
            statement.setString(1, email);
            try (var rs = statement.executeQuery()) {
                if (rs.next()) {
                    String storedOtp = rs.getString("otp");
                    int userId = rs.getInt("id");

                    if (storedOtp.equals(enteredOtp)) {
                        System.out.println("OTP matched for user: " + email);

                        // Update the user as verified
                        try (PreparedStatement updateStatement = connection.prepareStatement("UPDATE registrations SET is_verified = ? WHERE email = ?")) {
                        	updateStatement.setString(1, "Yes");
                            updateStatement.setString(2, email);
                            updateStatement.executeUpdate();
                            System.out.println("User verified: " + email);
                        }

                        // Set user ID in a cookie
                        Cookie userIdCookie = new Cookie("userId", String.valueOf(userId));
                        userIdCookie.setMaxAge(24 * 60 * 60); // 1 day
                        response.addCookie(userIdCookie);

                        // Redirect to success page
                        response.sendRedirect("registration_success.html");
                    } else {
                        System.out.println("Invalid OTP entered for user: " + email);
                        response.getWriter().write("Invalid OTP. Please try again.");
                    }
                } else {
                    response.getWriter().write("No registration found with this email.");
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().write("Error during verification: " + e.getMessage());
        }}}
   