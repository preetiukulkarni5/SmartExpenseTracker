<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ page import="java.sql.*"%>
<%@ page import="java.util.*"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Reports</title>
<style>
body {
	font-family: Inter, sans-serif;
	background: #f8fafc;
	padding: 40px;
}

.card {
	width: 80%;
	background: white;
	padding: 30px;
	border-radius: 20px;
	box-shadow: 0 18px 40px rgba(0, 0, 0, .12);
}

table {
	width: 100%;
	border-collapse: collapse;
}

th, td {
	padding: 12px;
	border-bottom: 1px solid #ddd;
	text-align: left;
}

th {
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

	<div class="card">
		<h2>Reports & Analytics</h2>

		<%
        // Database connection
        String url = "jdbc:mysql://localhost:3306/smartexpense";
        String username = "root";
        String password = "tiger";

        Connection con = null;
        Statement stmt = null;
        ResultSet rs = null;

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            con = DriverManager.getConnection(url, username, password);

            String sql = "SELECT MONTH(expense_date) AS month, SUM(amount) AS total_amount "
                       + "FROM expenses GROUP BY MONTH(expense_date)";

            stmt = con.createStatement();
            rs = stmt.executeQuery(sql);
    %>

		<table>
			<tr>
				<th>Month</th>
				<th>Total Amount</th>
			</tr>

			<%
            while (rs.next()) {
                int month = rs.getInt("month");
                int total = rs.getInt("total_amount");
        %>
			<tr>
				<td><%= month %></td>
				<td><%= total %></td>
			</tr>
			<%
            }
        %>
		</table>

		<%
        } catch (Exception e) {
            out.println("Error: " + e.getMessage());
        } finally {
            if (rs != null) rs.close();
            if (stmt != null) stmt.close();
            if (con != null) con.close();
        }
    %>

	</div>
	<br>
	<a href="dashboard.jsp" class="btn">Go to Dashboard</a>

</body>
</html>

