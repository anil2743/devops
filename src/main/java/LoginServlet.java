import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import org.mindrot.jbcrypt.BCrypt;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.Cookie;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String referralCode = request.getParameter("referralCode");

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection connection = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/srovick", "root", "Anilp@2024");

            String query = "SELECT * FROM registrations WHERE email = ?";
            try (PreparedStatement ps = connection.prepareStatement(query)) {
                ps.setString(1, email);
                ResultSet resultSet = ps.executeQuery();

                if (resultSet.next()) {
                    String storedPassword = resultSet.getString("password");
                    if (BCrypt.checkpw(password, storedPassword)) {
                        int userId = resultSet.getInt("id");
                        String uploadStatus = resultSet.getString("files_uploaded");
                        String paymentStatus = resultSet.getString("payment_status");
                        String course = resultSet.getString("course");
                        String userName = resultSet.getString("fullname");
                        String userPhone = resultSet.getString("phone");

                        HttpSession existingSession = UserSessionManager.getSession(email);
                        if (existingSession != null) {
                            try {
                                existingSession.invalidate();
                            } catch (IllegalStateException e) {
                                // Ignore if already invalidated
                            }
                        }

                        HttpSession session = request.getSession(true);
                        UserSessionManager.registerSession(email, session);
                        session.setMaxInactiveInterval(1800);

                        session.setAttribute("userId", userId);
                        session.setAttribute("userEmail", email);
                        session.setAttribute("userCourse", course);
                        session.setAttribute("paymentStatus", paymentStatus);
                        session.setAttribute("userName", userName);
                        session.setAttribute("userPhone", userPhone);

                        // Automatic 7-day persistent login
                        String authToken = java.util.UUID.randomUUID().toString();
                        storeTokenInDatabase(email, authToken, connection);
                        Cookie authCookie = new Cookie("authToken", authToken);
                        authCookie.setMaxAge(30 * 24 * 60 * 60); // 7 days
                        authCookie.setPath("/");
                        response.addCookie(authCookie);

                        if (!"Yes".equalsIgnoreCase(uploadStatus) || !"SUCCESS".equalsIgnoreCase(paymentStatus)) {
                            response.sendRedirect("pending.jsp");
                            return;
                        }

                        if (referralCode != null && !referralCode.isEmpty()) {
                            String checkReferralQuery = "SELECT id FROM registrations WHERE referral_code = ?";
                            try (PreparedStatement referralStmt = connection.prepareStatement(checkReferralQuery)) {
                                referralStmt.setString(1, referralCode);
                                ResultSet referralResult = referralStmt.executeQuery();

                                if (referralResult.next()) {
                                    int referredUserId = referralResult.getInt("id");
                                    String checkUserReferral = "SELECT referral_code FROM registrations WHERE id = ?";
                                    try (PreparedStatement checkStmt = connection.prepareStatement(checkUserReferral)) {
                                        checkStmt.setInt(1, userId);
                                        ResultSet checkResult = checkStmt.executeQuery();
                                        if (checkResult.next() && checkResult.getString("referral_code") == null) {
                                            String updateReferralCountQuery = "UPDATE registrations SET referral_count = referral_count + 1 WHERE id = ?";
                                            try (PreparedStatement updateStmt = connection.prepareStatement(updateReferralCountQuery)) {
                                                updateStmt.setInt(1, referredUserId);
                                                updateStmt.executeUpdate();
                                            }
                                            String updateUserReferralCodeQuery = "UPDATE registrations SET referral_code = ? WHERE id = ?";
                                            try (PreparedStatement updateUserStmt = connection.prepareStatement(updateUserReferralCodeQuery)) {
                                                updateUserStmt.setString(1, referralCode);
                                                updateUserStmt.setInt(2, userId);
                                                updateUserStmt.executeUpdate();
                                            }
                                        }
                                    }
                                }
                            }
                        }

                        session.setAttribute("referralCode", resultSet.getString("referral_code"));
                        session.setAttribute("referralCount", resultSet.getInt("referral_count"));

                        String baseUrl = request.getServerName().equals("localhost") ? "http://localhost:8080/srovick" : "https://www.srovick.com";
                        session.setAttribute("baseUrl", baseUrl);

                        response.sendRedirect("index.jsp"); // Ensure redirect works
                    } else {
                        request.setAttribute("errorMessage", "Invalid email or password.");
                        request.getRequestDispatcher("login.jsp").forward(request, response);
                    }
                } else {
                    request.setAttribute("errorMessage", "Invalid email or password.");
                    request.getRequestDispatcher("login.jsp").forward(request, response);
                }
            }
        } catch (ClassNotFoundException e) {
            e.printStackTrace();
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Database driver not found: " + e.getMessage());
        } catch (SQLException e) {
            e.printStackTrace();
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Database error: " + e.getMessage());
        }
    }

    private void storeTokenInDatabase(String email, String token, Connection connection) throws SQLException {
        String insertTokenQuery = "INSERT INTO user_tokens (email, token, expiry) VALUES (?, ?, DATE_ADD(NOW(), INTERVAL 7 DAY)) " +
                                 "ON DUPLICATE KEY UPDATE token = ?, expiry = DATE_ADD(NOW(), INTERVAL 7 DAY)";
        try (PreparedStatement ps = connection.prepareStatement(insertTokenQuery)) {
            ps.setString(1, email);
            ps.setString(2, token);
            ps.setString(3, token);
            ps.executeUpdate();
        }
    }
}