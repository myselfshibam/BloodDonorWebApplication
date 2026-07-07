<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.Connection"%>
<%@ page import="java.sql.DriverManager"%>
<%@ page import="java.sql.ResultSet"%>
<%@ page import="java.sql.Statement"%>

<!DOCTYPE html>
<html>

<head>
    <meta charset="UTF-8">
    <title>Blood Donor Management System</title>

    <style>
        body {
            margin: 0;
            padding: 0;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(to right, #8e0e00, #1f1c18);
            color: white;
        }

        .header {
            text-align: center;
            padding: 25px;
            background: rgba(0, 0, 0, 0.4);
            font-size: 32px;
            font-weight: bold;
            letter-spacing: 1px;
        }

        .subheading {
            text-align: center;
            font-size: 16px;
            margin-bottom: 30px;
            color: #ffcccb;
        }

        .container {
            width: 90%;
            max-width: 1000px;
            margin: 0 auto 50px auto;
        }

        .card {
            background: white;
            color: black;
            padding: 25px;
            margin-bottom: 25px;
            border-radius: 15px;
            box-shadow: 0 10px 25px rgba(255, 0, 0, 0.3);
            transition: 0.3s ease;
            border-left: 8px solid #c62828;
        }

        .card:hover {
            transform: translateY(-5px);
            box-shadow: 0 15px 30px rgba(255, 0, 0, 0.5);
        }

        .info {
            margin: 10px 0;
            font-size: 16px;
        }

        .label {
            font-weight: bold;
            color: #b71c1c;
        }

        .bloodBadge {
            display: inline-block;
            background: #c62828;
            color: white;
            padding: 5px 12px;
            border-radius: 20px;
            font-weight: bold;
            font-size: 14px;
        }

        .noData {
            text-align: center;
            font-size: 22px;
            margin-top: 60px;
            color: #ffcccb;
        }
    </style>
</head>

<body>

    <div class="subheading">
        Search Results for Available Donors
    </div>

    <div class="container">

        <%
            String bg = request.getParameter("bloodGroup");
            String dist = request.getParameter("location");

            String url = "jdbc:mysql://localhost:3306/BloodDonorWebApplication";
            String user = "root";
            String password = "shibam@89";

            Connection conn = null;
            Statement stmt = null;
            ResultSet rs = null;

            boolean found = false;

            try {
                Class.forName("com.mysql.cj.jdbc.Driver");

                conn = DriverManager.getConnection(url, user, password);
                stmt = conn.createStatement();

                String sql =
                    "SELECT Fullname, Phone_number, BloodGroup, District, Gender, Email " +
                    "FROM DonorCandidate " +
                    "WHERE BloodGroup='" + bg + "' " +
                    "AND District='" + dist + "'";

                rs = stmt.executeQuery(sql);

                while (rs.next()) {
                    found = true;

                    String name = rs.getString("Fullname");
                    String number = rs.getString("Phone_number");
                    String bloodgroup = rs.getString("BloodGroup");
                    String district = rs.getString("District");
                    String gen = rs.getString("Gender");
                    String email = rs.getString("Email");
        %>

        <div class="card">
            <div class="info">
                <span class="label">Full Name:</span>
                <%= name %>
            </div>

            <div class="info">
                <span class="label">Phone Number:</span>
                <%= number %>
            </div>

            <div class="info">
                <span class="label">Blood Group:</span>
                <span class="bloodBadge">
                    <%= bloodgroup %>
                </span>
            </div>

            <div class="info">
                <span class="label">District:</span>
                <%= district %>
            </div>

            <div class="info">
                <span class="label">Gender:</span>
                <%= gen %>
            </div>

            <div class="info">
                <span class="label">Email ID:</span>
                <%= email %>
            </div>
        </div>

        <%
                }

                if (!found) {
        %>

        <div class="noData">
            No Donor Found for Selected Blood Group and Location
        </div>

        <%
                }

            } catch (Exception e) {
        %>

        <div class="noData">
            Error: <%= e.getMessage() %>
        </div>

        <%
            } finally {
                try {
                    if (rs != null) rs.close();
                    if (stmt != null) stmt.close();
                    if (conn != null) conn.close();
                } catch (Exception ex) {
                    ex.printStackTrace();
                }
            }
        %>

    </div>

</body>

</html>