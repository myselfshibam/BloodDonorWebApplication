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

			body {
				background: #f4f4f9;
			}

			/* ================= LOGIN ================= */
			/*.login-container{
    height:100vh;
    display:flex;
    justify-content:center;
    align-items:center;
    background:linear-gradient(135deg,#d9534f,#c9302c);
}

.login-box{
    background:#fff;
    padding:35px;
    width:350px;
    border-radius:10px;
    box-shadow:0 15px 30px rgba(0,0,0,0.2);
    text-align:center;
}

.login-box h2{
    color:#d9534f;
    margin-bottom:10px;
}

.login-box p{
    font-size:14px;
    color:#777;
    margin-bottom:20px;
}

.login-box input{
    width:100%;
    padding:12px;
    margin-bottom:15px;
    border:1px solid #ccc;
    border-radius:5px;
}

.login-box button{
    width:100%;
    padding:12px;
    border:none;
    background:#d9534f;
    color:#fff;
    font-weight:700;
    border-radius:5px;
    cursor:pointer;
}

.login-box button:hover{
    background:#c9302c;
}
*/

			header {
				position: relative;
				background: #d9534f;
				padding: 25px 20px;
				color: #fff;
			}

			/* Center heading content */
			.header-center {
				text-align: center;
			}

			.header-center h1 {
				margin: 0;
				font-size: 28px;
			}

			.header-center p {
				margin-top: 6px;
				font-size: 14px;
				opacity: 0.9;
			}

			/* Login button fixed to RIGHT */
			.login-btn {
				position: absolute;
				right: 20px;
				/* moved from left to right */
				top: 50%;
				transform: translateY(-50%);
				text-decoration: none;
				color: #fff;
				background: rgba(255, 255, 255, 0.2);
				padding: 8px 18px;
				border-radius: 20px;
				font-size: 14px;
				transition: 0.3s ease;
			}

			.login-btn:hover {
				background: #fff;
				color: #d9534f;
			}

			/* ================= MAIN APP ================= */
			#app {}

			header {
				background: #d9534f;
				color: #fff;
				padding: 30px;
				text-align: center;
			}

			.container {
				max-width: 1000px;
				margin: 30px auto;
				background: #fff;
				padding: 20px;
				border-radius: 8px;
				box-shadow: 0 0 20px rgba(0, 0, 0, 0.05);
			}

			.tab-bar {
				display: flex;
				border-bottom: 2px solid #ccc;
				margin-bottom: 20px;
			}

			.tablink {
				background: #fff;
				border: none;
				padding: 14px 18px;
				font-weight: 600;
				cursor: pointer;
			}

			.tablink.active {
				color: #d9534f;
				border-bottom: 3px solid #d9534f;
			}

			.tabcontent {
				display: none;
				padding: 20px;
				border: 1px solid #ddd;
				border-radius: 5px;
			}

			.module-form {
				display: grid;
				grid-template-columns: 1fr 1fr;
				gap: 20px;
			}

			.form-group {
				display: flex;
				flex-direction: column;
			}

			.form-group label {
				font-weight: 600;
				margin-bottom: 6px;
			}

			.form-group input,
			.form-group select,
			.form-group textarea {
				padding: 10px;
				border: 1px solid #ccc;
				border-radius: 5px;
			}

			.btn {
				padding: 12px 25px;
				border: none;
				border-radius: 5px;
				font-weight: 700;
				cursor: pointer;
			}

			.primary-btn {
				background: #d9534f;
				color: #fff;
			}

			.secondary-btn {
				background: #5cb85c;
				color: #fff;
			}

			footer {
				text-align: center;
				padding: 20px;
				color: #777;
			}
		</style>

		<script>


			function openTab(evt, tabName) {
				let tabs = document.getElementsByClassName("tabcontent");
				for (let i = 0; i < tabs.length; i++) {
					tabs[i].style.display = "none";
				}

				let links = document.getElementsByClassName("tablink");
				for (let i = 0; i < links.length; i++) {
					links[i].classList.remove("active");
				}

				document.getElementById(tabName).style.display = "block";
				evt.currentTarget.classList.add("active");
			}

			window.onload = function () {
				document.querySelector(".tablink").click();
			}
		</script>
	</head>

	<body>

		<!-- ========== MAIN APPLICATION ========== -->
		<div id="app">

			<header>
				<div class="header-center">
					<h1>Blood Donor Management System</h1>
					<p>Saving Lives Through Connection</p>
				</div>

				<a href="login.jsp" class="login-btn">
					<i class="fa-solid fa-right-to-bracket"></i> Login
				</a>
			</header>

			<div class="container">

				<div class="tab-bar">

					<button class="tablink" onclick="openTab(event,'Search')">Search Donor</button>
					<button class="tablink" onclick="openTab(event,'Update')">Update Status</button>
					<button class="tablink" onclick="openTab(event,'Request')">Request Blood</button>
				</div>


				<div id="Search" class="tabcontent">
					<h2>🔍 Search Blood Donor</h2>

					<form class="module-form" action="search.jsp" method="post">
						<div class="form-group">
							<label>Blood Group</label>
							<select name="bloodGroup" required>
								<option value="">Select blood group</option>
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
							<label>District</label>
							<select name="location" required>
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

						<button type="submit" class="btn primary-btn">Search</button>
					</form>
				</div>


				<div id="Update" class="tabcontent">
					<h2>📅 Update Availability</h2>

					<form class="module-form" action="UpdateStatusServlet" method="post">
						<div class="form-group">
							<label>District</label>
							<select name="location" required>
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
							<label>Blood Group</label>
							<select name="BloodGroup" required>
								<option value="">Select blood group</option>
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


						<button type="submit" class="btn primary-btn">Update</button>
					</form>
				</div>


				<div id="Request" class="tabcontent">
					<h2>🆘 Request Blood</h2>

					<form class="module-form" action="BloodRequestServlet" method="post">
						<div class="form-group">
							<label>Blood Group</label>
							<select name="bloodGroup" required>
								<option value="">Select</option>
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
							<label>Contact number</label>
							<input type="text" name="Phone_number" required>
						</div>

						<div class="form-group">
							<label>Details</label>
							<textarea name="Details"></textarea>
						</div>

						<button type="submit" class="btn secondary-btn">Post Request</button>
					</form>
				</div>

			</div>


		</div>

		<footer>
			<p>Developed by SHIBAM</p>
		</footer>

		</div>

	</body>

	</html>