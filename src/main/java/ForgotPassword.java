import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.Properties;
import java.util.Random;

import javax.mail.Message;
import javax.mail.MessagingException;
import javax.mail.PasswordAuthentication;
import javax.mail.Session;
import javax.mail.Transport;
import javax.mail.internet.InternetAddress;
import javax.mail.internet.MimeMessage;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

/**
* Servlet implementation class ForgotPassword
*/
@WebServlet("/forgotPassword")
public class ForgotPassword extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String email = request.getParameter("email");
        RequestDispatcher dispatcher = null;
        int otpValue = 0;
        HttpSession mySession = request.getSession();

        if (email != null && !email.trim().isEmpty()) {
            try (Connection conn = DatabaseConnection.getConnection()) {
                String query = "SELECT * FROM registrations WHERE email = ?";
                PreparedStatement stmt = conn.prepareStatement(query);
                stmt.setString(1, email);
                ResultSet rs = stmt.executeQuery();

                if (rs.next()) {
                    // Generate OTP
                    Random rand = new Random();
                    otpValue = 100000 + rand.nextInt(900000); // 6-digit OTP

                    // Email Configuration
                    Properties props = new Properties();
                    props.put("mail.smtp.host", "smtp.gmail.com");
                    props.put("mail.smtp.socketFactory.port", "465");
                    props.put("mail.smtp.socketFactory.class", "javax.net.ssl.SSLSocketFactory");
                    props.put("mail.smtp.auth", "true");
                    props.put("mail.smtp.port", "465");

                    Session session = Session.getDefaultInstance(props, new javax.mail.Authenticator() {
                        protected PasswordAuthentication getPasswordAuthentication() {
                            return new PasswordAuthentication("prasannacyetechnology@gmail.com", "hwxupxpwhwmkhrph"); // Replace with actual email and app password
                        }
                    });

                    try {
                        // Compose and send OTP email
                        MimeMessage message = new MimeMessage(session);
                        message.setFrom(new InternetAddress("your_email@gmail.com")); // Replace with your email
                        message.addRecipient(Message.RecipientType.TO, new InternetAddress(email));
                        message.setSubject("Password Reset OTP");
                        message.setText("Your OTP for password reset is: " + otpValue + "\n\nThis OTP is valid for 10 minutes.");
                        Transport.send(message);

                        System.out.println("OTP sent successfully");

                        // Store OTP and timestamp in session
                        mySession.setAttribute("otp", otpValue);
                        mySession.setAttribute("email", email);
                        mySession.setAttribute("otpGeneratedTime", System.currentTimeMillis());

                        // Forward to OTP entry page
                        dispatcher = request.getRequestDispatcher("sample.jsp");
                        request.setAttribute("message", "OTP has been sent to your email address.");
                        dispatcher.forward(request, response);

                    } catch (MessagingException e) {
                        throw new RuntimeException(e);
                    }
                } else {
                    // Email not found in the database
                    dispatcher = request.getRequestDispatcher("forgotPassword.jsp");
                    request.setAttribute("error", "Email not registered!"); // Display error on the same page
                    dispatcher.forward(request, response);
                }
            } catch (Exception e) {
                e.printStackTrace();
                request.setAttribute("error", "An internal error occurred. Please try again later.");
                dispatcher = request.getRequestDispatcher("forgotPassword.jsp");
                dispatcher.forward(request, response);
            }
        } else {
            // Invalid email input
            dispatcher = request.getRequestDispatcher("forgotPassword.jsp");
            request.setAttribute("error", "Please enter a valid email address."); // Display error on the same page
            dispatcher.forward(request, response);
        }
    }

    // Method to validate OTP
    public static boolean isOtpExpired(HttpSession session) {
        Long otpGeneratedTime = (Long) session.getAttribute("otpGeneratedTime");
        if (otpGeneratedTime == null) return true;

        long currentTime = System.currentTimeMillis();
        return (currentTime - otpGeneratedTime) > (10 * 60 * 1000); // 10 minutes in milliseconds
    }
}
