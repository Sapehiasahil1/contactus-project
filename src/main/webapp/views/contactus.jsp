<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Contact Us</title>
<style>
body {
	margin: 0;
	font-family: Arial, sans-serif;
	background-color: #e8e4e4;
}

.container {
	max-width: 400px;
	margin: 50px auto;
	background: white;
	border: 1px solid #ccc;
	box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
}

.header {
	background-color: #dedede;
	padding: 20px;
	text-align: center;
}

.header h2 {
	margin: 0;
}

.header p {
	margin: 5px 0 0 0;
	font-size: 14px;
	color: #333;
}

form {
	padding: 20px;
}

label {
	display: block;
	margin-bottom: 8px;
	font-weight: bold;
}

input[type="text"], input[type="email"], textarea {
	width: 90%;
	padding: 8px;
	margin-bottom: 20px;
	border: 1px solid #ccc;
	border-radius: 4px;
	font-size: 14px;
}

textarea {
	resize: vertical;
}

.note {
	font-size: 12px;
	color: #666;
	margin-top: -15px;
	margin-bottom: 20px;
}

.btn-submit, .btn-login {
	background-color: #4CAF50;
	color: white;
	padding: 10px 20px;
	border: none;
	font-size: 15px;
	font-weight: bold;
	border-radius: 4px;
	cursor: pointer;
	transition: background-color 0.3s;
}

.btn-submit:hover, .btn-login:hover {
	background-color: #45a049;
}

.btn-group {
	text-align: center;
	margin-top: 20px;
}

.login-form {
	text-align: center;
	padding: 10px 20px 20px 20px;
}

.formdata {
	width: 90%;
	margin: auto;
}
</style>
</head>
<body>
	<div class="container">
		<div class="header">
			<h2>Contact Us</h2>
			<p>Please fill this form in a decent manner</p>
		</div>

		<form action="UploadData" method="post" class="formdata">
			<label>Full Name <span style="color: red;">*</span></label> <input
				type="text" name="fullname" required> <label>E-mail
				<span style="color: red;">*</span>
			</label> <input type="email" name="email" required>
			<p class="note">example@example.com</p>

			<label>Message <span style="color: red;">*</span></label>
			<textarea name="message" rows="5" required></textarea>

			<div class="btn-group">
				<button type="submit" class="btn-submit">SUBMIT</button>
			</div>
		</form>

		<form action="${pageContext.request.contextPath}/admin/login"
			class="login-form">
			<button type="submit" class="btn-login">Admin Login</button>
		</form>
	</div>
</body>
</html>
