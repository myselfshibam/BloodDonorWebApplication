import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/donorservlet")
public class donorservlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    // Database credentials
    private static final String URL = "jdbc:mysql://localhost:3306/BloodDonorWebApplication";
    private static final String USER = "root";
    private static final String PASSWORD = "shibam@89";

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/html");
        PrintWriter out = response.getWriter();

        // Get form data
        String Fullname = request.getParameter("Fullname");
        String Phone_number = request.getParameter("Phone_number");
        String BloodGroup = request.getParameter("BloodGroup");
        String District = request.getParameter("District");
        String Gender = request.getParameter("Gender");
        String Email = request.getParameter("Email");

        Connection con = null;
        PreparedStatement ps = null;

        try {
            // Load Oracle Driver
        	Class.forName("com.mysql.cj.jdbc.Driver");

            // Establish connection
            con = DriverManager.getConnection(URL, USER, PASSWORD);

            // SQL Insert Query
            String sql = "INSERT INTO DonorCandidate "
                    + "(FullName, Phone_number, BloodGroup, District, Gender, Email) "
                    + "VALUES (?, ?, ?, ?, ?, ?)";

            ps = con.prepareStatement(sql);

            // Set parameters correctly (1–6)
            ps.setString(1, Fullname);
            ps.setString(2, Phone_number);
            ps.setString(3, BloodGroup);
            ps.setString(4, District);
            ps.setString(5, Gender);
            ps.setString(6, Email);

            int result = ps.executeUpdate();

            if (result > 0) {
                // Success Page
                out.println("<html><head><title>Success</title></head><body style='font-family:Segoe UI;text-align:center;margin-top:100px;'>");
                out.println("<h2 style='color:#b71c1c;'>Registration Successful</h2>");
                out.println("<p>You are now a registered donor candidate</p>");
                out.println("</body></html>");
            } else {
                out.println("<h3>Registration Failed. Try Again.</h3>");
            }

        } catch (Exception e) {
            e.printStackTrace();
            out.println("<h3>The Given Phone number is already registered.</h3> " + e.getMessage());
        } finally {
            try {
                if (ps != null) ps.close();
                if (con != null) con.close();
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
    }
}