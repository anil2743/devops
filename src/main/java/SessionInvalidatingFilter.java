import jakarta.servlet.Filter;
import jakarta.servlet.FilterChain;
import jakarta.servlet.FilterConfig;
import jakarta.servlet.ServletException;
import jakarta.servlet.ServletRequest;
import jakarta.servlet.ServletResponse;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

@WebFilter("/*")
public class SessionInvalidatingFilter implements Filter {
    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain) 
            throws IOException, ServletException {
        HttpServletRequest httpRequest = (HttpServletRequest) request;
        HttpServletResponse httpResponse = (HttpServletResponse) response;
        HttpSession session = httpRequest.getSession(false);

        String email = null;
        if (session != null) {
            email = (String) session.getAttribute("userEmail");
        }

        // Check for persistent login via cookie if no session exists
        if (session == null || email == null) {
            jakarta.servlet.http.Cookie[] cookies = httpRequest.getCookies();
            String authToken = null;
            if (cookies != null) {
                for (jakarta.servlet.http.Cookie cookie : cookies) {
                    if ("authToken".equals(cookie.getName())) {
                        authToken = cookie.getValue();
                        break;
                    }
                }
            }

            if (authToken != null) {
                email = validateAndLoginUser(authToken, httpRequest, httpResponse);
                if (email != null) {
                    session = httpRequest.getSession(true); // Create new session after auto-login
                }
            }
        }

        if (session != null && email != null) {
            HttpSession activeSession = UserSessionManager.getSession(email);
            if (activeSession == null || !session.getId().equals(activeSession.getId())) {
                if (session.getAttribute("invalidated") == null) {
                    session.setAttribute("invalidated", true);
                    session.invalidate();
                }
                httpResponse.sendRedirect("login.jsp?error=sessionExpired");
                return;
            }
        }

        chain.doFilter(request, response);
    }

    private String validateAndLoginUser(String authToken, HttpServletRequest request, HttpServletResponse response) {
        try (Connection connection = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/srovick", "root", "Anilp@2024")) {
            String query = "SELECT email FROM user_tokens WHERE token = ? AND expiry > NOW()";
            try (PreparedStatement ps = connection.prepareStatement(query)) {
                ps.setString(1, authToken);
                ResultSet rs = ps.executeQuery();
                if (rs.next()) {
                    String email = rs.getString("email");
                    String userQuery = "SELECT * FROM registrations WHERE email = ?";
                    try (PreparedStatement userPs = connection.prepareStatement(userQuery)) {
                        userPs.setString(1, email);
                        ResultSet userRs = userPs.executeQuery();
                        if (userRs.next()) {
                            HttpSession session = request.getSession(true);
                            session.setMaxInactiveInterval(1800);
                            session.setAttribute("userId", userRs.getInt("id"));
                            session.setAttribute("userEmail", email);
                            session.setAttribute("userCourse", userRs.getString("course"));
                            session.setAttribute("paymentStatus", userRs.getString("payment_status"));
                            session.setAttribute("userName", userRs.getString("fullname"));
                            session.setAttribute("userPhone", userRs.getString("phone"));
                            session.setAttribute("referralCode", userRs.getString("referral_code"));
                            session.setAttribute("referralCount", userRs.getInt("referral_count"));
                            String baseUrl = request.getServerName().equals("localhost") ? "http://localhost:8080" : "https://www.srovick.com";
                            session.setAttribute("baseUrl", baseUrl);
                            UserSessionManager.registerSession(email, session);
                            return email;
                        }
                    }
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    @Override
    public void init(FilterConfig filterConfig) throws ServletException {}
    @Override
    public void destroy() {}
}