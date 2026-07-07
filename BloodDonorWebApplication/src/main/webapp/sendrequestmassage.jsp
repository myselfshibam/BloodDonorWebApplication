<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*"%>
<%@ page import="java.util.Random"%>

<!DOCTYPE html>
<html>

<head>
    <meta charset="UTF-8">
    <title>Request Sent</title>

    <style>
        body {
            margin: 0;
            padding: 0;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(to right, #8e0e00, #1f1c18);
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
        }

        .successBox {
            background: white;
            padding: 40px;
            border-radius: 15px;
            text-align: center;
            box-shadow: 0 15px 30px rgba(0, 0, 0, 0.4);
            animation: pop 0.5s ease;
        }

        @keyframes pop {
            from {
                transform: scale(0.8);
                opacity: 0;
            }

            to {
                transform: scale(1);
                opacity: 1;
            }
        }

        h2 {
            color: #2e7d32;
            margin-bottom: 15px;
        }

        p {
            font-size: 16px;
            color: #555;
        }

        .backBtn {
            margin-top: 20px;
            padding: 10px 20px;
            border: none;
            border-radius: 25px;
            background: #c62828;
            color: white;
            font-weight: bold;
            cursor: pointer;
            transition: 0.3s;
        }

        .backBtn:hover {
            background: #b71c1c;
            transform: translateY(-3px);
        }
    </style>
</head>

<body>

    <%
        String sendby = (String) session.getAttribute("user");
        String sendto = request.getParameter("sendto");

        int randomNumber = (int) (Math.random() * 900) + 100;
        String status = "pending";

        System.out.println(
            "send by: " + sendby +
            " send to: " + sendto +
            " random number: " + randomNumber +
            " status: " + status
        );

        Connection con = null;
        PreparedStatement ps = null;

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            con = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/BloodDonorWebApplication",
                "root",
                "shibam@89"
            );

            String sql =
                "INSERT INTO sendrequest(req_id, sent_to, sent_by, request_status) " +
                "VALUES (?, ?, ?, ?)";

            ps = con.prepareStatement(sql);

            ps.setInt(1, randomNumber);
            ps.setString(2, sendto);
            ps.setString(3, sendby);
            ps.setString(4, status);

            int result = ps.executeUpdate();

            if (result > 0) {
    %>

    <div class="successBox">
        <h2>✅ Your request has been sent successfully!</h2>
        <p>In case of urgent requirement, you can call the donor.</p>
    </div>

    <%
            } else {
    %>

    <div class="successBox">
        <h2>❌ Failed to send request</h2>
        <p>Some problem occurred. Please try again.</p>
    </div>

    <%
            }

        } catch (Exception e) {
            e.printStackTrace();
    %>

    <div class="successBox">
        <h2> Error</h2>
        <p>
            <%= e.getMessage() %>
        </p>
    </div>

    <%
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

</body>

</html>