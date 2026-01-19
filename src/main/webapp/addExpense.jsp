<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Add Expense | Smart Expense Tracker</title>
<style>
@import
	url('https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap')
	;

* {
	margin: 0;
	padding: 0;
	box-sizing: border-box;
	font-family: 'Inter', sans-serif;
}

body {
	min-height: 100vh;
	background: radial-gradient(circle at top left, rgba(34, 197, 94, .2),
		transparent 40%),
		radial-gradient(circle at bottom right, rgba(59, 130, 246, .2),
		transparent 40%), linear-gradient(180deg, #f8fafc, #eef2ff);
	padding: 50px;
}

.container {
	max-width: 600px;
	margin: 0 auto;
	background: #fff;
	padding: 40px;
	border-radius: 20px;
	box-shadow: 0 18px 45px rgba(0, 0, 0, .12);
}

h2 {
	text-align: center;
	margin-bottom: 30px;
	color: #334155;
}

form {
	display: flex;
	flex-direction: column;
	gap: 18px;
}

input, select, textarea {
	padding: 12px 16px;
	border-radius: 12px;
	border: 1px solid #ccc;
	font-size: 16px;
}

button {
	padding: 14px 20px;
	border: none;
	border-radius: 14px;
	background: linear-gradient(90deg, #22c55e, #3b82f6);
	color: #fff;
	font-weight: 700;
	cursor: pointer;
	transition: box-shadow 0.3s ease;
}

button:hover {
	box-shadow: 0 12px 25px rgba(34, 197, 94, .45);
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

	<div class="container">
		<h2>Add Expense</h2>
		<form action="addExpense" method="post">
			<select name="category">
				<option></option>
				<option>Food</option>
				<option>Travel</option>
				<option>Rent</option>
			</select> <input name="amount" placeholder="Enter the amount" required> 
			<input type="date" name="date" placeholder="Enter the date" required>
			<input name="desc" placeholder="Enter the description" >
			<button type="submit">Add</button>
		</form>
		    <a href="dashboard.jsp" class="btn">Go to Dashboard</a>
		
	</div>

</body>
</html>
