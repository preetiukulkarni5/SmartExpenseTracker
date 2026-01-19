<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<title>Add Income</title>
<style>
body {
	background: #eef2ff;
	font-family: Inter;
}

.card {
	width: 400px;
	margin: 90px auto;
	background: white;
	padding: 30px;
	border-radius: 20px;
	box-shadow: 0 18px 45px rgba(0, 0, 0, .15);
}

input, button {
	width: 100%;
	padding: 12px;
	margin: 10px 0;
	border-radius: 10px;
}

button {
	background: #22c55e;
	color: white;
	font-weight: 600;
	border: none;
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
		<h2>Add Income</h2>
		<form action="addIncome" method="post">
			<input name="amount" type="number" placeholder="Amount" required>
			<input name="source" placeholder="Source" required> <input
				name="date" type="date" required>
			<button>Add Income</button>
		</form>
		<a href="dashboard.jsp" class="btn">Go to Dashboard</a>

	</div>

</body>
</html>
