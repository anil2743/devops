import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.*;
import java.net.HttpURLConnection;
import java.net.URL;
import java.sql.*;
import java.util.Base64;
import org.json.JSONObject;

@WebServlet("/SecondPaymentServlet")
public class SecondPaymentServlet extends HttpServlet {
    private static final String RAZORPAY_KEY_ID = "rzp_live_Xh7zij86CPE9Cz";
    private static final String RAZORPAY_SECRET_KEY = "GnFpjpvjQFhprYmKKO5NyJMV";

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Retrieve payment details from the request
        String paymentId = request.getParameter("paymentId");
        String course = request.getParameter("course");
        String fee = request.getParameter("fee");

        System.out.println("Received Payment ID: " + paymentId);
        System.out.println("Received Course: " + course);
        System.out.println("Received Fee: " + fee);

        // Capture the payment
        boolean isPaymentCaptured = capturePayment(paymentId, fee);
        if (!isPaymentCaptured) {
            response.sendRedirect("second_payment.jsp?msg=Payment capture failed. Please try again.");
            return;
        }

        // Retrieve the user's session
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("userId") == null) {
            response.sendRedirect("login.jsp?msg=Please log in to proceed with payment.");
            return;
        }

        int userId = (int) session.getAttribute("userId");

        // Database connection details
        String jdbcURL = "jdbc:mysql://localhost:3306/srovick";
        String dbUser = "root";
        String dbPassword = "Anilp@2024";

        try {
            // Load MySQL driver
            Class.forName("com.mysql.cj.jdbc.Driver");

            try (Connection connection = DriverManager.getConnection(jdbcURL, dbUser, dbPassword)) {
                // Fetch existing user details
                String fetchQuery = "SELECT course, payment_id, payment_status, fee FROM registrations WHERE id = ?";
                try (PreparedStatement fetchStmt = connection.prepareStatement(fetchQuery)) {
                    fetchStmt.setInt(1, userId);
                    ResultSet rs = fetchStmt.executeQuery();

                    if (rs.next()) {
                        String existingCourses = rs.getString("course");
                        String existingPaymentIds = rs.getString("payment_id");
                        String paymentStatus = rs.getString("payment_status");
                        String existingFee = rs.getString("fee");

                        boolean isFirstPayment = (paymentStatus == null || paymentStatus.isEmpty());

                        // Ensure payment is successful before adding course and payment ID
                        if (paymentId != null && !paymentId.isEmpty()) {
                            System.out.println("Payment Successful: Proceeding with course addition.");

                            // Append new course and payment ID for multiple purchases
                            if (existingCourses != null && !existingCourses.isEmpty()) {
                                course = existingCourses + "," + course;
                            }
                            if (existingPaymentIds != null && !existingPaymentIds.isEmpty()) {
                                paymentId = existingPaymentIds + "," + paymentId;
                            }

                            // Calculate updated fee for multiple course purchases
                            double updatedFee = Double.parseDouble(fee);
                            if (existingFee != null && !existingFee.isEmpty()) {
                                updatedFee += Double.parseDouble(existingFee);
                            }

                            // Update the database
                            String updateQuery;
                            if (isFirstPayment) {
                                // First-time registration: update payment_status and fee
                                updateQuery = "UPDATE registrations SET payment_id = ?, course = ?, payment_status = 'SUCCESS', fee = ? WHERE id = ?";
                            } else {
                                // Subsequent purchases: only update course and payment_id
                                updateQuery = "UPDATE registrations SET payment_id = ?, course = ?, fee = ? WHERE id = ?";
                            }

                            try (PreparedStatement updateStmt = connection.prepareStatement(updateQuery)) {
                                updateStmt.setString(1, paymentId);
                                updateStmt.setString(2, course);
                                updateStmt.setDouble(3, updatedFee);
                                updateStmt.setInt(4, userId);

                                int rows = updateStmt.executeUpdate();
                                if (rows > 0) {
                                    System.out.println("Course & Payment ID updated successfully.");
                                    response.sendRedirect("login.jsp?msg=Payment successful. Please log in.");
                                } else {
                                    System.out.println("Database update failed.");
                                    response.sendRedirect("second_payment.jsp?msg=Database update failed.");
                                }
                            }
                        } else {
                            System.out.println("Payment Failed: No update to courses.");
                            response.sendRedirect("second_payment.jsp?msg=Payment failed. Please try again.");
                        }
                    } else {
                        System.out.println("User not found.");
                        response.sendRedirect("login.jsp?msg=User not found.");
                    }
                }
            }
        } catch (ClassNotFoundException e) {
            e.printStackTrace();
            response.sendRedirect("second_payment.jsp?msg=Database driver error.");
        } catch (SQLException e) {
            e.printStackTrace();
            response.sendRedirect("second_payment.jsp?msg=Payment Error: " + e.getMessage());
        }
    }

    private boolean capturePayment(String paymentId, String amount) {
        try {
            URL url = new URL("https://api.razorpay.com/v1/payments/" + paymentId + "/capture");
            HttpURLConnection conn = (HttpURLConnection) url.openConnection();
            conn.setRequestMethod("POST");
            conn.setRequestProperty("Content-Type", "application/json");
            conn.setRequestProperty("Authorization", "Basic " + Base64.getEncoder().encodeToString((RAZORPAY_KEY_ID + ":" + RAZORPAY_SECRET_KEY).getBytes()));
            conn.setDoOutput(true);

            JSONObject json = new JSONObject();
            json.put("amount", Integer.parseInt(amount) * 100); // Amount in paise

            try (OutputStream os = conn.getOutputStream()) {
                os.write(json.toString().getBytes());
                os.flush();
            }

            int responseCode = conn.getResponseCode();
            if (responseCode == 200 || responseCode == 201) {
                return true;
            } else {
                return false;
            }
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
}