<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
	<!DOCTYPE html>
	<html lang="en">

	<head>
		<meta charset="UTF-8">
		<meta name="viewport" content="width=device-width, initial-scale=1.0">
		<title>Donor Registration</title>

		<style>
			body {
				font-family: 'Segoe UI', sans-serif;
				background: linear-gradient(to right, #f8f9fa, #e3f2fd);
				display: flex;
				justify-content: center;
				align-items: center;
				height: 100vh;
			}

			.container {
				background: white;
				padding: 30px 40px;
				width: 400px;
				border-radius: 12px;
				box-shadow: 0 8px 20px rgba(0, 0, 0, 0.1);
			}

			h2 {
				text-align: center;
				margin-bottom: 20px;
				color: #c62828;
			}

			label {
				font-weight: 600;
				display: block;
				margin-top: 12px;
			}

			input,
			select {
				width: 100%;
				padding: 8px;
				margin-top: 5px;
				border: 1px solid #ccc;
				border-radius: 6px;
				outline: none;
			}

			input:focus,
			select:focus {
				border-color: #c62828;
			}

			.gender {
				display: flex;
				gap: 15px;
				margin-top: 5px;
			}

			button {
				width: 100%;
				padding: 10px;
				margin-top: 20px;
				border: none;
				border-radius: 6px;
				background: #c62828;
				color: white;
				font-weight: bold;
				cursor: pointer;
			}

			button:hover {
				background: #b71c1c;
			}
		</style>
	</head>

	<body>

		<div class="container">
			<h2>Blood Donor Registration</h2>

			<form action="donorservlet" method="post">

				<label>Full Name</label>
				<input type="text" name="Fullname" required>

				<label>Phone Number</label>
				<input type="tel" name="Phone_number" pattern="[0-9]{10}" required>

				<label>Blood Group</label>
				<select name="BloodGroup" required>
					<option value="">--Select Blood Group--</option>
					<option>A+</option>
					<option>A-</option>
					<option>B+</option>
					<option>B-</option>
					<option>O+</option>
					<option>O-</option>
					<option>AB+</option>
					<option>AB-</option>
				</select>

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
				<label for="gender">Gender</label>
				<div class="gender" id="gender">
					<label>
						<input type="radio" name="Gender" value="Male" required>
						Male
					</label>

					<label>
						<input type="radio" name="Gender" value="Female">
						Female
					</label>

					<label>
						<input type="radio" name="Gender" value="Other">
						Other
					</label>
				</div>

				<label>Email</label>
				<input type="email" name="Email">

				<button type="submit">Register Donor</button>

			</form>
		</div>

	</body>

	</html>