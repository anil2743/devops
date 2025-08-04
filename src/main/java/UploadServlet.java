import java.io.IOException;
import java.io.InputStream;
import java.util.UUID;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import com.amazonaws.auth.AWSStaticCredentialsProvider;
import com.amazonaws.auth.BasicAWSCredentials;
import com.amazonaws.regions.Regions;
import com.amazonaws.services.s3.AmazonS3;
import com.amazonaws.services.s3.AmazonS3ClientBuilder;
import com.amazonaws.services.s3.model.ObjectMetadata;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.Cookie;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.Part;

@WebServlet("/UploadServlet")
@MultipartConfig(
    fileSizeThreshold = 1024 * 1024 * 10,  // 10MB threshold before writing to disk
    maxFileSize = 1024 * 1024 * 50,       // Max file size per upload (50MB)
    maxRequestSize = 1024 * 1024 * 100    // Total max request size (100MB)
)
public class UploadServlet extends HttpServlet {
    private static final String BUCKET_NAME = "my-upload-files-s3-bucket";
    private static final String AWS_ACCESS_KEY_ID = "AKIASDRANPUPP67DTREC";
    private static final String AWS_SECRET_ACCESS_KEY = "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";
    private static final long MAX_FILE_SIZE = 100 * 1024; // 100 KB

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Retrieve user ID from cookies
        int userId = -1;
        Cookie[] cookies = request.getCookies();
        if (cookies != null) {
            for (Cookie cookie : cookies) {
                if ("userId".equals(cookie.getName())) {
                    userId = Integer.parseInt(cookie.getValue());
                    break;
                }
            }
        }

        if (userId == -1) {
            response.sendRedirect("error.jsp?msg=Unauthorized access");
            return;
        }

        String jdbcURL = "jdbc:mysql://localhost:3306/srovick";
        String dbUser = "root";
        String dbPassword = "Anilp@2024";

        // Load MySQL JDBC driver
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
        } catch (ClassNotFoundException e) {
            e.printStackTrace();
            response.getWriter().write("Failed to load JDBC driver: " + e.getMessage());
            return;
        }

        try (Connection connection = DriverManager.getConnection(jdbcURL, dbUser, dbPassword)) {
            System.out.println("Database connection established.");

            // Fetch current payment status
            String paymentStatus = "PENDING";
            String fetchPaymentStatusSQL = "SELECT payment_status FROM registrations WHERE id = ?";
            try (PreparedStatement checkPaymentStmt = connection.prepareStatement(fetchPaymentStatusSQL)) {
                checkPaymentStmt.setInt(1, userId);
                ResultSet rs = checkPaymentStmt.executeQuery();
                if (rs.next()) {
                    paymentStatus = rs.getString("payment_status");
                }
            }

            // Configure S3 client
            AmazonS3 s3Client = AmazonS3ClientBuilder.standard()
                    .withRegion(Regions.AP_SOUTH_1) // Mumbai region
                    .withCredentials(new AWSStaticCredentialsProvider(
                            new BasicAWSCredentials(AWS_ACCESS_KEY_ID, AWS_SECRET_ACCESS_KEY)))
                    .build();

            boolean fileUploaded = false;

            // Process uploaded files
            for (Part part : request.getParts()) {
                String fileName = part.getSubmittedFileName();
                if (fileName != null && !fileName.isEmpty()) {
                    // Check if file size exceeds the maximum allowed size
                    if (part.getSize() > MAX_FILE_SIZE) {
                        response.setContentType("text/html");
                        response.getWriter().write("<html><body><h3>Error: File '"
                                + fileName + "' exceeds the 100 KB size limit.</h3></body></html>");
                        return;
                    }

                    // Generate a unique file name for S3
                    String uniqueFileName = "user_" + userId + "/" + UUID.randomUUID() + "_" + fileName;

                    // Upload the file to S3
                    try (InputStream inputStream = part.getInputStream()) {
                        ObjectMetadata metadata = new ObjectMetadata();
                        metadata.setContentLength(part.getSize());
                        s3Client.putObject(BUCKET_NAME, uniqueFileName, inputStream, metadata);
                        System.out.println("File uploaded to S3: " + uniqueFileName);
                    }

                    // Save file details in the database
                    String sql = "INSERT INTO uploaded_files1 (user_id, file_name) VALUES (?, ?)";
                    try (PreparedStatement statement = connection.prepareStatement(sql)) {
                        statement.setInt(1, userId);
                        statement.setString(2, fileName);
                        statement.executeUpdate();
                        System.out.println("File details inserted into the database.");
                    }

                    fileUploaded = true;
                }
            }

            // Update user record to mark file upload completion
            if (fileUploaded) {
                String updateUserSql = "UPDATE registrations SET files_uploaded = 'Yes' WHERE id = ?";
                try (PreparedStatement updateStatement = connection.prepareStatement(updateUserSql)) {
                    updateStatement.setInt(1, userId);
                    updateStatement.executeUpdate();
                    System.out.println("User file upload status updated.");
                }

                // Redirect based on payment status
                if (!"SUCCESS".equalsIgnoreCase(paymentStatus)) {
                    response.sendRedirect("payment.jsp");
                } else {
                    response.sendRedirect("login.jsp");
                }
            } else {
                response.getWriter().write("No file uploaded. Please try again.");
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().write("File upload failed: " + e.getMessage());
        }
    }
}