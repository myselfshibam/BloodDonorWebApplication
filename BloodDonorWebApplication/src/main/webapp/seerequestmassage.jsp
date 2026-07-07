<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
	<%@ page import="java.sql.*" %>

		<!DOCTYPE html>
		<html>

		<head>
			<title>See Requests</title>

			<style>
				body {
					font-family: 'Segoe UI', sans-serif;
					background: linear-gradient(135deg, #ff9a9e, #fad0c4);
					margin: 0;
					padding: 40px;
				}

				h2 {
					text-align: center;
					color: white;
					margin-bottom: 30px;
				}

				.container {
					display: flex;
					flex-wrap: wrap;
					justify-content: center;
					gap: 20px;
				}

				.card {
					background: white;
					width: 300px;
					padding: 20px;
					border-radius: 20px;
					box-shadow: 0 10px 25px rgba(0, 0, 0, 0.2);
					transition: 0.3s;
				}

				.card:hover {
					transform: translateY(-8px);
				}

				.label {
					font-weight: bold;
					color: #c44569;
				}

				.status {
					padding: 5px 12px;
					border-radius: 20px;
					color: white;
					font-size: 14px;
				}

				.pending {
					background-color: orange;
				}

				.approved {
					background-color: green;
				}

				.rejected {
					background-color: red;
				}
			</style>
		</head>

		<body>

			<h2>🩸 Blood Request Details</h2>

			<div class="container">

				<% Connection con=null; PreparedStatement ps=null; ResultSet rs=null; try { String sendby=(String)
					session.getAttribute("user"); Class.forName("com.mysql.cj.jdbc.Driver");
					con=DriverManager.getConnection( "jdbc:mysql://localhost:3306/BloodDonorWebApplication" , "root"
					, "shibam@89" ); String
					query="SELECT req_id, sent_by, sent_to, request_status FROM sendrequest WHERE sent_to=?" ;
					ps=con.prepareStatement(query); ps.setString(1,sendby); rs=ps.executeQuery(); while(rs.next()) {
					String status=rs.getString("request_status"); String statusClass="" ;
					if(status.equalsIgnoreCase("Pending")) statusClass="pending" ; else
					if(status.equalsIgnoreCase("Approved")) statusClass="approved" ; else
					if(status.equalsIgnoreCase("Rejected")) statusClass="rejected" ; %>

					<div class="card">
						<p><span class="label">Request ID:</span>
							<%= rs.getInt("req_id") %>
						</p>
						<p><span class="label">Sent By:</span>
							<%= rs.getString("sent_by") %>
						</p>
						<p><span class="label">Sent To:</span>
							<%= rs.getString("sent_to") %>
						</p>
						<p><span class="label">Status:</span>
							<span class="status <%= statusClass %>">
								<%= status %>
							</span>
						</p>
					</div>

					<% } } catch(Exception e){ out.println("<p style='color:white;text-align:center;'>Error: "+
						e.getMessage() +"</p>");
						} finally {

						if(rs != null) rs.close();
						if(ps != null) ps.close();
						if(con != null) con.close();
						}
						%>

			</div>

		</body>

		</html>