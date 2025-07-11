<%@ page import="com.contactus.models.ContactRequest" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<%
response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Requests Page</title>
<style>
body {
	font-family: Arial, sans-serif;
	background-color: #f5f5f5;
	padding: 30px;
	text-align: center;
}

h2 {
	color: #333;
	margin-top: 40px;
}

table {
	margin: 20px auto;
	border-collapse: collapse;
	width: 90%;
	max-width: 900px;
	background-color: white;
	box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
}

th, td {
	border: 1px solid #ccc;
	padding: 12px 16px;
	text-align: left;
}

th {
	background-color: #f0f0f0;
	color: #333;
}

tr:nth-child(even) {
	background-color: #fafafa;
}

input[type="submit"] {
	background-color: #4CAF50;
	color: white;
	padding: 6px 12px;
	border: none;
	border-radius: 4px;
	cursor: pointer;
}

input[type="submit"]:hover {
	background-color: #45a049;
}
</style>
</head>
<body>

	<div class="logout-container">
		<form action="${pageContext.request.contextPath}/LogoutServlet" method="post">
			<input type="submit" value="Logout">
		</form>
	</div>

	<h2>Active Requests</h2>

	<table>
		<tr>
			<th>Id</th>
			<th>Name</th>
			<th>Email</th>
			<th>Message</th>
			<th>Action</th>
		</tr>
		<c:if test="${not empty active}">
		<c:forEach var="active" items="${active}">
			<tr>
				<td>${active.id}</td>
				<td>${active.name}</td>
				<td>${active.email}</td>
				<td>${active.message}</td>
				<td>
					<form action="${pageContext.request.contextPath}/ToggleArchiveServlet" method="post">
						<input type="hidden" name="id" value="${active.id}" />
						<input type="hidden" name="currentStatus" value="false" />
						<input type="submit" value="Archive" />
					</form>
				</td>
			</tr>
		</c:forEach>
		</c:if>
	</table>

	<h2>Archived Requests</h2>

	<table>
		<tr>
			<th>Id</th>
			<th>Name</th>
			<th>Email</th>
			<th>Message</th>
			<th>Action</th>
		</tr>
		<c:if test="${not empty archived}">
		<c:forEach var="archive" items="${archived}">
			<tr>
				<td>${archive.id}</td>
				<td>${archive.name}</td>
				<td>${archive.email}</td>
				<td>${archive.message}</td>
				<td>
					<form action="${pageContext.request.contextPath}/ToggleArchiveServlet" method="post">
						<input type="hidden" name="id" value="${archive.id}" />
						<input type="hidden" name="currentStatus" value="true" />
						<input type="submit" value="Unarchive" />
					</form>
				</td>
			</tr>
		</c:forEach>
		</c:if>
	</table>

</body>
</html>
