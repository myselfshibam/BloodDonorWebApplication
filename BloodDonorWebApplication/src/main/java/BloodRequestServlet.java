

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/**
 * Servlet implementation class BloodRequestServlet
 */
@WebServlet("/BloodRequestServlet")
public class BloodRequestServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public BloodRequestServlet() {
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
		String BloodGroup=request.getParameter("BloodGroup");
		String District=request.getParameter("District");
		String Phone_number=request.getParameter("Phone_number");
		String Details=request.getParameter("Details");
		System.out.println("District:"+BloodGroup);
		System.out.println("District:"+District);
		System.out.println("Phone number:"+Phone_number);
		System.out.println("DEtails:"+Details);
		doGet(request, response);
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
		    String sql = "INSERT INTO BloodRequest (BloodGroup, District, Phone_number, Details) VALUES (?, ?, ?, ?)";
		    
		    PreparedStatement ps = con.prepareStatement(sql);
		    ps.setString(1, BloodGroup);
		    ps.setString(2, District);
		    ps.setString(3, Phone_number);
		    ps.setString(4, Details);

		    int result = ps.executeUpdate();

		    if (result > 0) {
		        System.out.println("Request sent successfully");
		    } else {
		        System.out.println("Try again");
		    }

		    con.close();

		} catch (Exception e) {
		    e.printStackTrace();
		    System.out.println("Error: " + e.getMessage());
		}
	}

}


