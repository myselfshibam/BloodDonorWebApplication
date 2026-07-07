

import java.io.IOException;
import java.sql.*;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/**
 * Servlet implementation class RegisterDonorServlet
 */
@WebServlet("/RegisterDonorServlet")
public class RegisterDonorServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public RegisterDonorServlet() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		response.getWriter().append("<html>\r\n"
				+ "<html lang=\"en\">\r\n"
				+ "<head>\r\n"
				+ "    <meta charset=\"UTF-8\">\r\n"
				+ "    <title>Registration Success</title>\r\n"
				+ "\r\n"
				+ "    <style>\r\n"
				+ "        body {\r\n"
				+ "            margin: 0;\r\n"
				+ "            padding: 0;\r\n"
				+ "            height: 100vh;\r\n"
				+ "            display: flex;\r\n"
				+ "            justify-content: center;\r\n"
				+ "            align-items: center;\r\n"
				+ "            background: linear-gradient(135deg, #ffebee, #ffcdd2);\r\n"
				+ "            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;\r\n"
				+ "        }\r\n"
				+ "\r\n"
				+ "        .success-box {\r\n"
				+ "            background: #ffffff;\r\n"
				+ "            padding: 45px 65px;\r\n"
				+ "            border-radius: 14px;\r\n"
				+ "            box-shadow: 0 12px 30px rgba(183, 28, 28, 0.25);\r\n"
				+ "            text-align: center;\r\n"
				+ "            border-top: 6px solid #b71c1c;\r\n"
				+ "        }\r\n"
				+ "\r\n"
				+ "        .success-icon {\r\n"
				+ "            font-size: 52px;\r\n"
				+ "            color: #c62828;\r\n"
				+ "            margin-bottom: 15px;\r\n"
				+ "        }\r\n"
				+ "\r\n"
				+ "        .success-box h2 {\r\n"
				+ "            color: #b71c1c;\r\n"
				+ "            font-size: 30px;\r\n"
				+ "            margin-bottom: 10px;\r\n"
				+ "        }\r\n"
				+ "\r\n"
				+ "        .success-box p {\r\n"
				+ "            color: #555;\r\n"
				+ "            font-size: 16px;\r\n"
				+ "        }\r\n"
				+ "\r\n"
				+ "        .success-box .subtext {\r\n"
				+ "            color: #777;\r\n"
				+ "            font-size: 14px;\r\n"
				+ "            margin-top: 6px;\r\n"
				+ "        }\r\n"
				+ "    </style>\r\n"
				+ "</head>\r\n"
				+ "\r\n"
				+ "<body>\r\n"
				+ "    <div class=\"success-box\">\r\n"
				+ "        <h2>Registration Done Successfully</h2>\r\n"
				+ "        <p>You are now a registered blood donor.</p>\r\n"
				+ "    </div>\r\n"
				+ "</body>\r\n"
				+ "</html>\r\n"
				+ " ");
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		String Fullname=request.getParameter("Fullname");
		String Phone_number=request.getParameter("Phone_number");
		String Aadhaar_number=request.getParameter("Aadhaar_number");
		String BloodGroup=request.getParameter("BloodGroup");
		String District=request.getParameter("District");
		String Gender=request.getParameter("Gender");
		String Email=request.getParameter("Email");
		String Password=request.getParameter("Password");
		System.out.println("Fullname:"+Fullname);
		System.out.println("Phhone number:"+Phone_number);
		System.out.println("Aadhar number:"+Aadhaar_number);
		System.out.println("Blood group:"+BloodGroup);
		System.out.println("District:"+District);
		System.out.println("Gender:"+Gender);
		System.out.println("Email:"+Email);
		System.out.println("Password:"+Password);
		doGet(request, response);
		try {
			Class.forName("com.mysql.cj.jdbc.Driver");

		    // 2. Create Connection
		    Connection con = DriverManager.getConnection(
		        "jdbc:mysql://localhost:3306/BloodDonorWebApplication",
		        "root",
		        "shibam@89");
String sql="INSERT INTO registerdonor(Fullname,Phone_number,Aadhaar_number,BloodGroup,District,Gender,Email,Password) VALUES(?,?,?,?,?,?,?,?)";
			PreparedStatement ps=con.prepareStatement(sql);
			ps.setString(1,Fullname);
			ps.setString(2,Phone_number);
			ps.setString(3,Aadhaar_number);
			ps.setString(4,BloodGroup);
			ps.setString(5,District);
			ps.setString(6,Gender);
			ps.setString(7,Email);
			ps.setString(8,Password);
			int result=ps.executeUpdate();
			if(result>0) {
				System.out.println("Regisration succesful");
			}else {
				System.out.println("Try again");
			}
			con.close();
			
		}catch(Exception e){
			e.printStackTrace();
			System.out.println("error"+e.getMessage());
			
		}
	}

}
