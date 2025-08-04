import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.Cookie;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.SQLException;

@WebServlet("/logout")
public class LogoutServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session != null) {
            String email = (String) session.getAttribute("userEmail");
            if (email != null) {
                UserSessionManager.removeSession(email);
                removeTokenFromDatabase(email);
            }
            session.invalidate();
        }

        // Clear the authToken cookie
        Cookie authCookie = new Cookie("authToken", "");
        authCookie.setMaxAge(0);
        authCookie.setPath("/");
        response.addCookie(authCookie);

        response.sendRedirect("login.jsp");
    }

    private void removeTokenFromDatabase(String email) {
        try (Connection connection = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/srovick", "root", "Anilp@2024")) {
            String query = "DELETE FROM user_tokens WHERE email = ?";
            try (PreparedStatement ps = connection.prepareStatement(query)) {
                ps.setString(1, email);
                ps.executeUpdate();
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
}