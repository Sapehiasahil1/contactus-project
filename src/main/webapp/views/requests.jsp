<%@page import="com.contactus.models.DatabaseDAO"%>
<%@page import="java.sql.*"%>

<%
response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
response.setHeader("Pragma", "no-cache");
response.setDateHeader("Expires", 0);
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
		<form action="${pageContext.request.contextPath}/LogoutServlet"
			method="post">
			<input type="submit" value="Logout">
		</form>
	</div>

	<h2>Active Requests</h2>

	<%
	ResultSet rsActive = DatabaseDAO.fetchActiveRows();
	ResultSet rsArchived = DatabaseDAO.fetchArchivedRows();
	%>

	<table>
		<tr>
			<th>Id</th>
			<th>Name</th>
			<th>Email</th>
			<th>Message</th>
			<th>Action</th>
		</tr>
		<%
		while (rsActive.next()) {
			int id = rsActive.getInt("id");
			String name = rsActive.getString("fullname");
			String email = rsActive.getString("email");
			String message = rsActive.getString("messages");
		%>
		<tr>
			<td><%=id%></td>
			<td><%=name%></td>
			<td><%=email%></td>
			<td><%=message%></td>
			<td>
				<form action="<%=request.getContextPath()%>/ToggleArchiveServlet"
					method="post">
					<input type="hidden" name="id" value="<%=id%>" /> <input
						type="hidden" name="currentStatus" value="false" /> <input
						type="submit" value="Archive" />
				</form>
			</td>
		</tr>
		<%
		}
		%>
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
		<%
		while (rsArchived.next()) {
			int id = rsArchived.getInt("id");
			String name = rsArchived.getString("fullname");
			String email = rsArchived.getString("email");
			String message = rsArchived.getString("messages");
		%>
		<tr>
			<td><%=id%></td>
			<td><%=name%></td>
			<td><%=email%></td>
			<td><%=message%></td>
			<td>
				<form action="<%=request.getContextPath()%>/ToggleArchiveServlet"
					method="post">
					<input type="hidden" name="id" value="<%=id%>" /> <input
						type="hidden" name="currentStatus" value="true" /> <input
						type="submit" value="Unarchive" />
				</form>
			</td>
		</tr>
		<%
		}
		%>
	</table>

</body>
</html>
