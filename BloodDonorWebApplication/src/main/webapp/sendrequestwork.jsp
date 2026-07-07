<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
	<!DOCTYPE html>
	<html lang="en">

	<head>
		<meta charset="UTF-8">
		<title>Blood Donor Management System</title>

		<style>
			* {
				margin: 0;
				padding: 0;
				box-sizing: border-box;
				font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
			}

			/* ===== Background ===== */
			body {
				height: 100vh;
				display: flex;
				justify-content: center;
				align-items: center;
				background: #f4f6f9;
			}

			/* ===== Main Container ===== */
			.container {
				width: 100%;
				max-width: 750px;
				padding: 60px 50px;
				background: #ffffff;
				border-radius: 12px;
				box-shadow: 0 8px 30px rgba(0, 0, 0, 0.08);
				text-align: center;
			}

			/* ===== Title ===== */
			.container h1 {
				font-size: 34px;
				color: #d9534f;
				margin-bottom: 10px;
			}

			.container p {
				margin-bottom: 40px;
				font-size: 15px;
				color: #666;
			}

			/* ===== Search Form ===== */
			.module-form {
				display: flex;
				gap: 15px;
				justify-content: center;
				flex-wrap: wrap;
			}

			.form-group {
				flex: 1;
				min-width: 200px;
			}

			.form-group select {
				width: 100%;
				padding: 14px;
				border-radius: 30px;
				border: 1px solid #ccc;
				font-size: 14px;
				transition: 0.3s ease;
			}

			.form-group select:focus {
				border-color: #d9534f;
				outline: none;
				box-shadow: 0 0 6px rgba(217, 83, 79, 0.3);
			}

			/* Button */
			.btn {
				padding: 14px 30px;
				border: none;
				border-radius: 30px;
				font-weight: bold;
				cursor: pointer;
				background: #d9534f;
				color: white;
				transition: 0.3s ease;
			}

			.btn:hover {
				background: #c9302c;
				transform: translateY(-2px);
			}

			/* Responsive */
			@media(max-width:600px) {
				.module-form {
					flex-direction: column;
				}
			}
		</style>
	</head>

	<body>

		<div class="container">

			<h1>⚕️Find Donor and send request</h1>
			<p>Find a matching blood donor quickly and efficiently on your district and send request</p>

			<form class="module-form" action="sendrequest.jsp" method="post">

				<div class="form-group">
					<select name="bloodGroup" required>
						<option value="">Select Blood Group</option>
						<option>A+</option>
						<option>A-</option>
						<option>B+</option>
						<option>B-</option>
						<option>O+</option>
						<option>O-</option>
						<option>AB+</option>
						<option>AB-</option>
						<option>Golden Blood</option>
					</select>
				</div>

				<div class="form-group">
					<select name="location" required>
						<option value="" disabled selected>Select District</option>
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

				<button type="submit" class="btn">Search</button>

			</form>

		</div>

	</body>

	</html>