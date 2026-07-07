

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.*;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/**
 * Servlet implementation class LoginServlet
 */
@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public LoginServlet() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		response.getWriter().append("Served at: ").append(request.getContextPath());
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		String Username=request.getParameter("Username");
		String Password=request.getParameter("Password");
		boolean isValid=false;
		
		
		try {
		    // 1. Load MySQL Driver
		    Class.forName("com.mysql.cj.jdbc.Driver");

		    // 2. Create Connection
		    Connection con = DriverManager.getConnection(
		        "jdbc:mysql://localhost:3306/BloodDonorWebApplication",
		        "root",
		        "shibam@89"
		    );

		    // 3. SQL Query
		    String sql = "INSERT INTO login (Username, Password) VALUES (?, ?)";

		    PreparedStatement ps = con.prepareStatement(sql);
		    ps.setString(1, Username);
		    ps.setString(2, Password);

		    int result = ps.executeUpdate();

		    if (result > 0) {
		        System.out.println("Registration successful");
		    } else {
		        System.out.println("Registration failed");
		    }

		    con.close();

		} catch (Exception e) {
		    e.printStackTrace();
		    System.out.println("Error: " + e.getMessage());
		}
		doGet(request, response);
	}

}
