import java.io.IOException;
import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.Properties;
import java.util.UUID;
import javax.mail.Authenticator;
import javax.mail.Message;
import javax.mail.MessagingException;
import javax.mail.PasswordAuthentication;
import javax.mail.Session;
import javax.mail.Transport;
import javax.mail.internet.InternetAddress;
import javax.mail.internet.MimeMessage;

import org.mindrot.jbcrypt.BCrypt;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.Cookie;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;




@WebServlet("/RegisterServlet")
public class RegisterServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String fullname = request.getParameter("fullname");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String phone = request.getParameter("phone");
        String qualification = request.getParameter("qualification");
        String dob = request.getParameter("dob");
        String fatherName = request.getParameter("father_name");
        String motherName = request.getParameter("mother_name");
        String gender = request.getParameter("gender");
        String termsAgreed = request.getParameter("terms");
        String referralCode = request.getParameter("referral_code");

        // Validate email
        if (email == null || !email.matches("^[A-Za-z0-9+_.-]+@(.+)$")) {
            response.getWriter().write("Invalid email address.");
            return;
        }

        // Hash the password
        String hashedPassword = BCrypt.hashpw(password, BCrypt.gensalt());

        // Generate OTP
        String otp = generateOTP();

        // Generate a new unique referral code for the user
        String newReferralCode = generateReferralCode();

        // Generate a new unique certificate ID for the user
        String certificateId = generateCertificateId();

        // Send OTP email
        try {
            sendOTPMail(email, otp);
        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().write("Failed to send OTP email: " + e.getMessage());
            return;
        }

        // Save to database
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
        } catch (ClassNotFoundException e) {
            e.printStackTrace();
        }

        // Database Connection
        String jdbcURL = "jdbc:mysql://localhost:3306/srovick";
        String dbUser = "root";
        String dbPassword = "Anilp@2024";

        try (Connection connection = DriverManager.getConnection(jdbcURL, dbUser, dbPassword)) {
            // Check if email already exists
            String checkEmailQuery = "SELECT * FROM registrations WHERE email = ?";
            try (PreparedStatement ps = connection.prepareStatement(checkEmailQuery)) {
                ps.setString(1, email);
                ResultSet rs = ps.executeQuery();
                if (rs.next()) {
                    // Email already exists
                    request.setAttribute("errorMessage", "User already registered. Please enter a new email.");
                    request.getRequestDispatcher("registration.jsp").forward(request, response);
                    return;
                }
            }

            // If a referral code is provided, validate it
            if (referralCode != null && !referralCode.isEmpty()) {
                String checkCodeQuery = "SELECT * FROM registrations WHERE referral_code = ?";
                try (PreparedStatement ps = connection.prepareStatement(checkCodeQuery)) {
                    ps.setString(1, referralCode);
                    ResultSet rs = ps.executeQuery();
                    if (!rs.next()) {
                        // Invalid referral code, but allow registration without it
                        referralCode = null;
                    }
                }
            }

            // Insert user details with referral code
            String sql = "INSERT INTO registrations (fullname, email, password, phone, qualification, dob, father_name, mother_name, gender, terms_agreed, otp, referral_code, referred_by, certificate_id) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
            try (PreparedStatement statement = connection.prepareStatement(sql)) {
                statement.setString(1, fullname);
                statement.setString(2, email);
                statement.setString(3, hashedPassword);
                statement.setString(4, phone);
                statement.setString(5, qualification);
                statement.setString(6, dob);
                statement.setString(7, fatherName);
                statement.setString(8, motherName);
                statement.setString(9, gender);
                statement.setString(10, termsAgreed != null ? "Yes" : "No");
                statement.setString(11, otp);
                statement.setString(12, newReferralCode);
                statement.setString(13, referralCode);
                statement.setString(14, certificateId);

                int rows = statement.executeUpdate();
                if (rows > 0) {
                    // If referred by someone, update their referral count
                    if (referralCode != null) {
                        String updateReferralCountQuery = "UPDATE registrations SET referral_count = referral_count + 1 WHERE referral_code = ?";
                        try (PreparedStatement incrementPs = connection.prepareStatement(updateReferralCountQuery)) {
                            incrementPs.setString(1, referralCode);
                            incrementPs.executeUpdate();
                        }
                    }

                    // Set user details in cookies (encode values to avoid invalid characters)
                    Cookie emailCookie = new Cookie("userEmail", URLEncoder.encode(email, StandardCharsets.UTF_8.toString()));
                    emailCookie.setMaxAge(24 * 60 * 60); // 1 day
                    response.addCookie(emailCookie);

                    Cookie nameCookie = new Cookie("userName", URLEncoder.encode(fullname, StandardCharsets.UTF_8.toString()));
                    nameCookie.setMaxAge(24 * 60 * 60); // 1 day
                    response.addCookie(nameCookie);

                    Cookie phoneCookie = new Cookie("userPhone", URLEncoder.encode(phone, StandardCharsets.UTF_8.toString()));
                    phoneCookie.setMaxAge(24 * 60 * 60); // 1 day
                    response.addCookie(phoneCookie);

                    response.sendRedirect("otp_verification.jsp");
                } else {
                    response.getWriter().write("Registration failed. Please try again.");
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().write("Database connection error: " + e.getMessage());
        }
    }


    // Method to generate a random OTP
    private String generateOTP() {
        int otp = (int) (Math.random() * 1000000);
        return String.format("%06d", otp);
    }

    // Method to generate a unique referral code
    private String generateReferralCode() {
        return UUID.randomUUID().toString().substring(0, 8);
    }

    // Method to generate a unique certificate ID
    private String generateCertificateId() {
        return "CERT-" + UUID.randomUUID().toString().substring(0, 8).toUpperCase();
    }

    // Method to send OTP email
    private void sendOTPMail(String email, String otp) throws MessagingException {
        final String fromEmail = "chinnarilucky247@gmail.com";
        final String password = "sdqljergjmtalewe";

        Properties properties = new Properties();
        properties.put("mail.smtp.host", "smtp.gmail.com");
        properties.put("mail.smtp.port", "587");
        properties.put("mail.smtp.auth", "true");
        properties.put("mail.smtp.starttls.enable", "true");

        Session session = Session.getInstance(properties, new Authenticator() {
            protected PasswordAuthentication getPasswordAuthentication() {
                return new PasswordAuthentication(fromEmail, password);
            }
        });

        MimeMessage message = new MimeMessage(session);
        message.setFrom(new InternetAddress(fromEmail));
        message.setRecipient(Message.RecipientType.TO, new InternetAddress(email));
        message.setSubject("Your OTP for Registration");
        message.setText("Your OTP for registration is: " + otp);

        Transport.send(message);
        System.out.println("OTP email sent successfully to: " + email);
    }
}

