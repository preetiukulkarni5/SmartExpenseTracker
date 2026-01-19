<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<title>Budget</title>
<style>
body {
	background: #eef2ff;
	font-family: Inter;
}

.card {
	width: 380px;
	margin: 90px auto;
	background: white;
	padding: 30px;
	border-radius: 20px;
	box-shadow: 0 18px 45px rgba(0, 0, 0, .15);
}

button {
	background: #f59e0b;
	color: white;
	border: none;
	padding: 12px;
	width: 100%;
	border-radius: 10px;
	font-weight: 600;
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
		<h2>Set Monthly Budget</h2>
		<form action="addBudget" method="post">
			<input name="budget" type="number" placeholder="Monthly Budget"
				required><br> <br>
			<button>Save Budget</button>
		</form>
		<br> <a href="dashboard.jsp" class="btn">Go to Dashboard</a>

	</div>

</body>
</html>
