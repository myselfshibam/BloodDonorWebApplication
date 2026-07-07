<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import ="java.sql.*" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Donor Profile | Dashboard</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;600&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    
    <style>
        :root {
            --primary-red: #d32f2f;
            --dark-red: #b71c1c;
            --bg-gray: #f4f7f9;
            --text-dark: #2d3436;
            --glass-white: rgba(255, 255, 255, 0.95);
        }

        body {
            margin: 0;
            font-family: 'Inter', sans-serif;
            background-color: var(--bg-gray);
            color: var(--text-dark);
            display: flex;
            min-height: 100vh;
        }

        /* Sidebar Navigation */
        .sidebar {
            width: 260px;
            background: #1a1a1a;
            color: white;
            padding: 20px;
            display: flex;
            flex-direction: column;
        }

        .sidebar h2 {
            font-size: 20px;
            color: var(--primary-red);
            text-transform: uppercase;
            letter-spacing: 1px;
            margin-bottom: 40px;
            text-align: center;
        }

        .nav-item {
            padding: 12px 15px;
            margin: 5px 0;
            border-radius: 8px;
            cursor: pointer;
            transition: 0.3s;
            display: flex;
            align-items: center;
            color: #bdc3c7;
            text-decoration: none;
        }

        .nav-item:hover, .nav-item.active {
            background: var(--primary-red);
            color: white;
        }
		/* Dropdown Styling */
.dropdown-content {
    display: none;
    flex-direction: column;
    margin-left: 20px;
}

.dropdown-content a {
    padding: 8px 15px;
    text-decoration: none;
    color: #bdc3c7;
    font-size: 14px;
    border-radius: 6px;
    transition: 0.3s;
}

.dropdown-content a:hover {
    background: #d32f2f;
    color: white;
}

.dropdown.active .dropdown-content {
    display: flex;
}
        .nav-item i { margin-right: 12px; }

        /* Main Content Area */
        .main-content {
            flex: 1;
            padding: 40px;
            overflow-y: auto;
        }

        .top-bar {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 30px;
        }

        .profile-header {
            background: linear-gradient(135deg, var(--primary-red), var(--dark-red));
            color: white;
            padding: 40px;
            border-radius: 20px;
            margin-bottom: 30px;
            box-shadow: 0 10px 20px rgba(211, 47, 47, 0.2);
            position: relative;
        }

        .profile-header h1 { margin: 0; font-size: 28px; }
        .profile-header p { opacity: 0.9; margin: 5px 0 0 0; }

        /* Grid Layout */
        .dashboard-grid {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 20px;
        }

        .info-card {
            background: white;
            padding: 25px;
            border-radius: 15px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.05);
            transition: 0.3s;
        }

        .info-card:hover { transform: translateY(-5px); }

        .info-card .icon-circle {
            width: 45px;
            height: 45px;
            background: #ffebee;
            color: var(--primary-red);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            margin-bottom: 15px;
            font-size: 20px;
        }

        .info-card label {
            display: block;
            font-size: 12px;
            text-transform: uppercase;
            color: #7f8c8d;
            font-weight: 600;
            margin-bottom: 5px;
        }

        .info-card span {
            font-size: 18px;
            font-weight: 600;
        }

        .blood-type-big {
            position: absolute;
            right: 40px;
            top: 50%;
            transform: translateY(-50%);
            background: rgba(255,255,255,0.2);
            padding: 20px 30px;
            border-radius: 15px;
            font-size: 40px;
            font-weight: bold;
            backdrop-filter: blur(5px);
        }

        .error-msg {
            background: #fff;
            padding: 50px;
            text-align: center;
            border-radius: 20px;
            color: #e74c3c;
        }
    </style>
    <script>
function toggleMenu() {
    var menu = document.getElementById("requestMenu");
    if (menu.style.display === "flex") {
        menu.style.display = "none";
    } else {
        menu.style.display = "flex";
    }
}
</script>
</head>
<body>

    <div class="sidebar">
    <h2>BloodSync</h2>

    <a href="personalinfo.jsp" class="nav-item active">
        <i class="fas fa-user"></i> My Profile
    </a>

    <a href="searchwork.jsp" class="nav-item">
        <i class="fas fa-search"></i> Search Donor
    </a>

    <!-- Clickable Request Blood -->
    <div class="dropdown">
        <a href="javascript:void(0);" class="nav-item" onclick="toggleMenu()">
            <i class="fas fa-hand-holding-medical"></i> Request Blood
        </a>

        <div class="dropdown-content" id="requestMenu">
            <a href="sendrequestwork.jsp">
                <i class="fas fa-paper-plane"></i> Send Request
            </a>
            <a href="seerequestmassage.jsp">
                <i class="fas fa-eye"></i> See Request
            </a>
        </div>
    </div>

    <a href="donorcandidate.jsp" class="nav-item">
        <i class="fas fa-user-check"></i> Donor Candidate
    </a>

    <a href="login.jsp" class="nav-item">
        <i class="fas fa-sign-out-alt"></i> Logout
    </a>
</div>

    <div class="main-content">
        <div class="top-bar">
            <h2 style="margin:0;">Dashboard Overview🩸</h2>
            <div style="font-size: 14px; color: #7f8c8d;">Welcome back, User🧑🏽‍⚕</div>
        </div>

<%
String em = request.getParameter("Email");
String pa = request.getParameter("Password");

// ✅ Correct MySQL connection details
String url = "jdbc:mysql://localhost:3306/BloodDonorWebApplication";
String user = "root";
String password = "shibam@89";

Connection conn = null;
PreparedStatement pstmt = null;
ResultSet rs = null;
boolean found = false;

try {
    Class.forName("com.mysql.cj.jdbc.Driver");
    conn = DriverManager.getConnection(url, user, password);
    
    String sql = "SELECT Fullname, Phone_number, Aadhaar_number, BloodGroup, District, Gender, Email FROM registerdonor WHERE Email=? AND Password=?";
    
    pstmt = conn.prepareStatement(sql);
    pstmt.setString(1, em);
    pstmt.setString(2, pa);
    
    rs = pstmt.executeQuery();

    if (rs.next()) {
        found = true;
        session.setAttribute("user", em);

        String name = rs.getString("Fullname");
        String blood = rs.getString("BloodGroup");
%>

 
        <div class="profile-header">
            <div>
                <h1><%= name %></h1>
                <p><i class="fas fa-map-marker-alt"></i> <%= rs.getString("District") %>, India</p>
            </div>
            <div class="blood-type-big">
                <%= blood %>
            </div>
        </div>

        <div class="dashboard-grid">
            <div class="info-card">
                <div class="icon-circle"><i class="fas fa-phone"></i></div>
                <label>Contact Number</label>
                <span><%= rs.getString("Phone_number") %></span>
            </div>

            <div class="info-card">
                <div class="icon-circle"><i class="fas fa-id-card"></i></div>
                <label>Aadhaar Number</label>
                <span><%= rs.getString("Aadhaar_number") %></span>
            </div>

            <div class="info-card">
                <div class="icon-circle"><i class="fas fa-envelope"></i></div>
                <label>Email Address</label>
                <span><%= rs.getString("Email") %></span>
            </div>

            <div class="info-card">
                <div class="icon-circle"><i class="fas fa-venus-mars"></i></div>
                <label>Gender</label>
                <span><%= rs.getString("Gender") %></span>
            </div>

            <div class="info-card">
                <div class="icon-circle"><i class="fas fa-heart"></i></div>
                <label>Donor Status</label>
                <span style="color: #27ae60;">Active</span>
            </div>
        </div>

        <%
            }

            if(!found){
        %>
            <div class="error-msg">
                <i class="fas fa-search" style="font-size: 50px; margin-bottom: 20px;"></i>
                <h2>No Donor Records Found</h2>
                <p>We couldn't find an account with those credentials.</p>
                <a href="index.jsp" style="color: var(--primary-red); font-weight: bold;">Register Now</a>
            </div>
        <%
            }
        } catch (Exception e) {
            out.println("<div class='error-msg'>System Error: " + e.getMessage() + "</div>");
        } finally {
            if (rs != null) rs.close();
            if (pstmt != null) pstmt.close();
            if (conn != null) conn.close();
        }
        %>
    </div>
</body>
</html>