<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import="java.sql.*" %>

<%
    String Fullname = request.getParameter("Fullname");
    String Phone_number = request.getParameter("Phone_number");
    String Aadhaar_number = request.getParameter("Aadhaar_number");
    String BloodGroup = request.getParameter("BloodGroup");
    String District = request.getParameter("District");
    String Gender = request.getParameter("Gender");
    String Email = request.getParameter("Email");
    String Password = request.getParameter("Password");

    String message = "";
    boolean success = false;

    Connection con = null;
    PreparedStatement ps = null;

    try {
        // Load MySQL Driver
        Class.forName("com.mysql.cj.jdbc.Driver");

        // Create Connection
        con = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/BloodDonorWebApplication",
                "root",
                "shibam@89");

        String sql =
                "INSERT INTO registerdonor " +
                "(Fullname, Phone_number, Aadhaar_number, " +
                "BloodGroup, District, Gender, Email, Password) " +
                "VALUES (?, ?, ?, ?, ?, ?, ?, ?)";

        ps = con.prepareStatement(sql);

        ps.setString(1, Fullname);
        ps.setString(2, Phone_number);
        ps.setString(3, Aadhaar_number);
        ps.setString(4, BloodGroup);
        ps.setString(5, District);
        ps.setString(6, Gender);
        ps.setString(7, Email);
        ps.setString(8, Password);

        int result = ps.executeUpdate();

        if (result > 0) {
            success = true;
            message = "Registration Done Successfully!";
        } else {
            message = "Registration Failed. Please try again.";
        }

    } catch (Exception e) {
        message = "Error: " + e.getMessage();
        e.printStackTrace();

    } finally {
        try {
            if (ps != null)
                ps.close();

            if (con != null)
                con.close();

        } catch (Exception ex) {
            ex.printStackTrace();
        }
    }
%>

<!DOCTYPE html>
<html>

<head>
    <meta charset="UTF-8">
    <title>Registration Status</title>

    <style>
        body {
            margin: 0;
            padding: 0;
            height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            background: linear-gradient(135deg, #ffebee, #ffcdd2);
            font-family: "Segoe UI", Tahoma, Geneva, Verdana, sans-serif;
        }

        .box {
            background: #fff;
            padding: 40px 60px;
            border-radius: 15px;
            text-align: center;
            box-shadow: 0 10px 25px rgba(0, 0, 0, 0.2);
        }

        .success {
            color: green;
        }

        .error {
            color: red;
        }

        .btn {
            margin-top: 20px;
            padding: 10px 20px;
            border: none;
            border-radius: 25px;
            background: #c62828;
            color: white;
            cursor: pointer;
            font-size: 15px;
        }

        .btn:hover {
            background: #b71c1c;
        }
    </style>
</head>

<body>

    <div class="box">

        <% if (success) { %>

            <h2 class="success">✓ Registration Successful</h2>
            <p>You are now a registered blood donor.</p>

        <% } else { %>

            <h2 class="error">✗ Registration Failed</h2>
            <p><%= message %></p>

        <% } %>

    </div>

</body>

</html>