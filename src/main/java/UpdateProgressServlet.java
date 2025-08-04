import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import com.google.gson.Gson;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/updateProgress")
public class UpdateProgressServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.setContentType("application/json");
        PrintWriter out = response.getWriter();

        try {
            // Parse JSON request to get progress data
            CourseProgress data = new Gson().fromJson(request.getReader(), CourseProgress.class);

            // Database connection
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/srovick", "root", "Anilp@2024");

            // Check if a record already exists
            String query = "SELECT * FROM course_progress WHERE user_id = ? AND course_name = ?";
            PreparedStatement pstmt = conn.prepareStatement(query);
            pstmt.setInt(1, data.getUserId());
            pstmt.setString(2, data.getCourseName());
            ResultSet rs = pstmt.executeQuery();

            if (rs.next()) {
                // Update existing record
                double existingProgress = rs.getDouble("progress_percentage");
                if (data.getProgressPercentage() > existingProgress) {
                    query = "UPDATE course_progress SET progress_percentage = ? WHERE user_id = ? AND course_name = ?";
                    pstmt = conn.prepareStatement(query);
                    pstmt.setDouble(1, data.getProgressPercentage());
                    pstmt.setInt(2, data.getUserId());
                    pstmt.setString(3, data.getCourseName());
                    pstmt.executeUpdate();
                }
            } else {
                // Insert new record
                query = "INSERT INTO course_progress (user_id, course_name, progress_percentage) VALUES (?, ?, ?)";
                pstmt = conn.prepareStatement(query);
                pstmt.setInt(1, data.getUserId());
                pstmt.setString(2, data.getCourseName());
                pstmt.setDouble(3, data.getProgressPercentage());
                pstmt.executeUpdate();
            }

            rs.close();
            pstmt.close();
            conn.close();

            response.setStatus(HttpServletResponse.SC_OK);
            out.write("{\"status\":\"success\"}");
        } catch (Exception e) {
            e.printStackTrace();
            response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
            out.write("{\"status\":\"error\"}");
        } finally {
            out.close();
        }
    }

    class CourseProgress {
        private int userId;
        private String courseName;
        private double progressPercentage;

        public int getUserId() {
            return userId;
        }
        public void setUserId(int userId) {
            this.userId = userId;
        }
        public String getCourseName() {
            return courseName;
        }
        public void setCourseName(String courseName) {
            this.courseName = courseName;
        }
        public double getProgressPercentage() {
            return progressPercentage;
        }
        public void setProgressPercentage(double progressPercentage) {
            this.progressPercentage = progressPercentage;
        }
    }
}