<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ page
	import="java.util.*,com.expensetracker.dao.*,com.expensetracker.model.*"%>
<!DOCTYPE html>
<html>
<head>
<title>View Expenses</title>
<style>
body {
	font-family: Inter;
	background: #f8fafc;
	padding: 40px;
}

table {
	width: 100%;
	background: #fff;
	border-radius: 15px;
	overflow: hidden;
	box-shadow: 0 18px 40px rgba(0, 0, 0, .12);
}

th, td {
	padding: 14px;
	text-align: center;
}

th {
	background: #22c55e;
	color: white;
}

tr:nth-child(even) {
	background: #f1f5f9;
}

a {
	display: block;
	text-align: center;
	margin-top: 20px;
	text-decoration: none;
	color: #22c55e;
	font-weight: 600;
}
</style>
</head>
<body>

	<h2>View Expenses</h2>
	<table>
		<tr>
			<th>Category</th>
			<th>Amount</th>
			<th>Date</th>
			<th>Description</th>
		</tr>

		<%
		User u = (User) session.getAttribute("user");
		ExpenseDAO dao = new ExpenseDAO();
		for (Expense e : dao.getExpenses(u.getUserId())) {
		%>
		<tr>
			<td><%=e.getCategory()%></td>
			<td>₹ <%=e.getAmount()%></td>
			<td><%=e.getDate()%></td>
			<td><%=e.getDescription()%></td>
		</tr>
		<% } %>
	</table>
	<br>
	<a href="dashboard.jsp" class="btn">Go to Dashboard</a>


</body>
</html>
