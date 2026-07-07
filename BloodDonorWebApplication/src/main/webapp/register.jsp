<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
	<!DOCTYPE html>
	<html lang="en">

	<head>
		<meta charset="UTF-8">
		<title>Blood Donor Management System - Register</title>

		<style>
			/* ===== Reset ===== */
			* {
				margin: 0;
				padding: 0;
				box-sizing: border-box;
				font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
			}

			body {
				min-height: 100vh;
				display: flex;
				justify-content: center;
				align-items: center;
				background: linear-gradient(135deg, #ff758c, #ff7eb3, #e84393);
				position: relative;
				padding: 40px 0;
			}

			/* Background Glass Overlay */
			body::before {
				content: "";
				position: absolute;
				width: 100%;
				height: 100%;
				background: rgba(0, 0, 0, 0.35);
				backdrop-filter: blur(8px);
				-webkit-backdrop-filter: blur(8px);
				z-index: 0;
			}

			/* ===== Glass Container ===== */
			.container {
				position: relative;
				z-index: 1;
				width: 100%;
				max-width: 550px;
				padding: 40px 45px;
				border-radius: 20px;
				background: rgba(255, 255, 255, 0.15);
				backdrop-filter: blur(25px);
				-webkit-backdrop-filter: blur(25px);
				border: 1px solid rgba(255, 255, 255, 0.3);
				box-shadow: 0 8px 32px rgba(0, 0, 0, 0.4);
				color: white;
			}

			/* ===== Header ===== */
			.container h2 {
				text-align: center;
				margin-bottom: 8px;
				font-size: 26px;
				letter-spacing: 1px;
			}

			.container p {
				text-align: center;
				font-size: 14px;
				margin-bottom: 30px;
				opacity: 0.9;
			}

			/* ===== Form ===== */
			.module-form {
				display: flex;
				flex-direction: column;
				gap: 18px;
			}

			.form-group {
				display: flex;
				flex-direction: column;
			}

			.form-group label {
				font-weight: 600;
				margin-bottom: 6px;
				font-size: 14px;
			}

			/* Inputs */
			.form-group input,
			.form-group select {
				padding: 12px 14px;
				border-radius: 10px;
				border: none;
				outline: none;
				font-size: 14px;
				background: rgba(255, 255, 255, 0.25);
				color: white;
				transition: 0.3s ease;
			}

			.form-group input::placeholder {
				color: rgba(255, 255, 255, 0.8);
			}

			.form-group input:focus,
			.form-group select:focus {
				background: rgba(255, 255, 255, 0.35);
				box-shadow: 0 0 8px rgba(255, 255, 255, 0.6);
			}

			/* Select dropdown text color fix */
			.form-group select {
				color: black;
			}

			/* ===== Radio Buttons ===== */
			.Gender {
				display: flex;
				gap: 20px;
				margin-top: 5px;
			}

			.Gender label {
				font-weight: normal;
				font-size: 14px;
			}

			/* ===== Button ===== */
			.btn {
				padding: 14px;
				border: none;
				border-radius: 12px;
				font-weight: bold;
				font-size: 16px;
				cursor: pointer;
				transition: 0.3s ease;
			}

			.primary-btn {
				background: white;
				color: #e84393;
			}

			.primary-btn:hover {
				transform: translateY(-3px);
				box-shadow: 0 6px 18px rgba(0, 0, 0, 0.4);
			}

			/* ===== Responsive ===== */
			@media(max-width:600px) {
				.container {
					margin: 0 20px;
					padding: 30px 25px;
				}
			}
		</style>
	</head>

	<body>

		<div class="container">

			<h2>⚕️ Registration Form</h2>


			<form class="module-form" action="RegisterDonorServlet" method="post">

				<div class="form-group">
					<label>Full Name</label>
					<input type="text" name="Fullname" placeholder="Enter full name" required>
				</div>

				<div class="form-group">
					<label>Phone Number</label>
					<input type="tel" name="Phone_number" placeholder="Enter phone number" required>
				</div>

				<div class="form-group">
					<label>Aadhaar Number</label>
					<input type="text" name="Aadhaar_number" placeholder="Enter Aadhaar number" maxlength="12" required>
				</div>

				<div class="form-group">
					<label>Blood Group</label>
					<select name="BloodGroup" required>
						<option value="">Select</option>
						<option>A+</option>
						<option>A-</option>
						<option>B+</option>
						<option>B-</option>
						<option>AB+</option>
						<option>AB-</option>
						<option>O+</option>
						<option>O-</option>
						<option>Golden Blood</option>
					</select>
				</div>

				<div class="form-group">
					<label>District</label>
					<select name="District" required>
						<option value="" disabled selected>Select your district</option>
						<option value="Alipurduar">Alipurduar</option>
						<option value="Bankura">Bankura</option>
						<option value="Birbhum">Birbhum</option>
						<option value="Cooch Behar">Cooch Behar</option>
						<option value="Dakshin Dinajpur">Dakshin Dinajpur</option>
						<option value="Darjeeling">Darjeeling</option>
						<option value="Hooghly">Hooghly</option>
						<option value="Howrah">Howrah</option>
						<option value="Jalpaiguri">Jalpaiguri</option>
						<option value="Jhargram">Jhargram</option>
						<option value="Kalimpong">Kalimpong</option>
						<option value="Kolkata">Kolkata</option>
						<option value="Malda">Malda</option>
						<option value="Murshidabad">Murshidabad</option>
						<option value="Nadia">Nadia</option>
						<option value="North 24 Parganas">North 24 Parganas</option>
						<option value="Paschim Bardhaman">Paschim Bardhaman</option>
						<option value="Paschim Medinipur">Paschim Medinipur</option>
						<option value="Purba Bardhaman">Purba Bardhaman</option>
						<option value="Purba Medinipur">Purba Medinipur</option>
						<option value="Purulia">Purulia</option>
						<option value="South 24 Parganas">South 24 Parganas</option>
						<option value="Uttar Dinajpur">Uttar Dinajpur</option>
					</select>
				</div>

				<div class="form-group">
					<label>Gender</label>
					<div class="Gender">
						<label><input type="radio" name="Gender" value="Male" required> Male</label>
						<label><input type="radio" name="Gender" value="Female"> Female</label>
						<label><input type="radio" name="Gender" value="Other"> Other</label>
					</div>
				</div>

				<div class="form-group">
					<label>Email</label>
					<input type="email" name="Email" placeholder="Enter email address" required>
				</div>

				<div class="form-group">
					<label>Set Password</label>
					<input type="password" name="Password" placeholder="Enter password" required>
				</div>

				<button type="submit" class="btn primary-btn">Register</button>

			</form>

		</div>

	</body>

	</html>