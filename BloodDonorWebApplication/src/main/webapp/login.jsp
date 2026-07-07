<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

	<!DOCTYPE html>
	<html>

	<head>
		<title>Blood Donor | Login</title>

		<style>
			* {
				margin: 0;
				padding: 0;
				box-sizing: border-box;
				font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
			}

			body {
				height: 100vh;
				display: flex;
				justify-content: center;
				align-items: center;
				background: linear-gradient(135deg, #ff6b6b, #c44569, #8e44ad);
				background-size: 400% 400%;
				animation: gradientBG 12s ease infinite;

			}

			@keyframes gradientBG {
				0% {
					background-position: 0% 50%;
				}

				50% {
					background-position: 100% 50%;
				}

				100% {
					background-position: 0% 50%;
				}
			}

			.glass-card {
				width: 380px;
				padding: 40px 30px;
				border-radius: 20px;
				background: rgba(255, 255, 255, 0.15);
				backdrop-filter: blur(15px);
				-webkit-backdrop-filter: blur(15px);
				border: 1px solid rgba(255, 255, 255, 0.3);
				box-shadow: 0 8px 32px rgba(0, 0, 0, 0.3);
				text-align: center;
				color: white;
			}

			.glass-card h2 {
				margin-bottom: 25px;
				font-weight: 600;
				letter-spacing: 1px;
			}

			.input-group {
				margin-bottom: 18px;
				text-align: left;
			}

			.input-group label {
				font-size: 14px;
				margin-bottom: 6px;
				display: block;
			}

			.input-group input {
				width: 100%;
				padding: 12px;
				border-radius: 10px;
				border: none;
				outline: none;
				background: rgba(255, 255, 255, 0.2);
				color: white;
				font-size: 14px;
			}

			.input-group input::placeholder {
				color: rgba(255, 255, 255, 0.7);
			}

			.input-group input:focus {
				border: 1px solid white;
				background: rgba(255, 255, 255, 0.25);
			}

			.login-btn {
				width: 100%;
				padding: 12px;
				border: none;
				border-radius: 12px;
				background: white;
				color: #c44569;
				font-weight: bold;
				cursor: pointer;
				transition: 0.3s ease;
				margin-top: 10px;
			}

			.login-btn:hover {
				background: #ffdddd;
				transform: translateY(-3px);
				box-shadow: 0 5px 15px rgba(0, 0, 0, 0.3);
			}

			.link {
				margin-top: 20px;
				font-size: 14px;
			}

			.link a {
				color: #fff;
				font-weight: 600;
				text-decoration: none;
			}

			.link a:hover {
				text-decoration: underline;
			}

			.logo {
				font-size: 28px;
				margin-bottom: 10px;
			}
		</style>
	</head>

	<body>

		<div class="glass-card">

			<div class="logo">🔒</div>

			<h2>LOGIN</h2>
			<form action="personalinfo.jsp" method="post">
				<div class="input-group">
					<label>Email</label>
					<input type="email" name="Email" placeholder="Enter your email 📩 " required>
				</div>

				<div class="input-group">
					<label>Password</label>
					<input type="password" name="Password" placeholder="Enter your password 🔑" required>
				</div>

				<button type="submit" class="login-btn">Login ➜]</button>

			</form>

			<div class="link">
				Don’t have an account?
				<a href="register.jsp">Register here</a>
			</div>

		</div>

	</body>

	</html>