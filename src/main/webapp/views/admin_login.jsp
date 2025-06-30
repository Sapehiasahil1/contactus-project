<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%
response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
response.setHeader("Pragma", "no-cache");
response.setDateHeader("Expires", 0);
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin Login</title>
<style>
body {
	margin: 0;
	padding: 0;
	font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
	background: #f5f7fa;
	display: flex;
	justify-content: center;
	align-items: center;
	height: 100vh;
}

.login-container {
	background: white;
	padding: 40px 30px;
	border-radius: 12px;
	box-shadow: 0 0 20px rgba(0, 0, 0, 0.1);
	width: 320px;
	text-align: center;
}

.login-container h2 {
	margin-bottom: 20px;
	color: #333;
}

.login-container input[type="email"], .login-container input[type="password"]
	{
	width: 100%;
	padding: 12px 10px;
	margin: 10px 0;
	border: 1px solid #ccc;
	border-radius: 8px;
	font-size: 14px;
}

.login-container input[type="submit"] {
	width: 100%;
	padding: 12px;
	background-color: #4CAF50;
	border: none;
	color: white;
	font-size: 16px;
	border-radius: 8px;
	cursor: pointer;
	margin-top: 10px;
}

.login-container input[type="submit"]:hover {
	background-color: #45a049;
}

.login-container p {
	color: red;
	font-size: 13px;
}
</style>
</head>
<body>

	<div class="login-container">
		<h2>Admin Login</h2>
		<form
			action="${pageContext.request.contextPath}/admin/requests"
			method="post">
			<input type="email" name="email" placeholder="Enter your email"
				required> <input type="password" name="password"
				placeholder="Enter your password" required> <input
				type="submit" value="Login">
		</form>
	</div>

</body>
</html>
