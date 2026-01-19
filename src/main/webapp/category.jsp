<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<title>Categories</title>
<style>
body {
	background: #f8fafc;
	font-family: Inter;
}

.card {
	width: 380px;
	margin: 80px auto;
	background: white;
	padding: 25px;
	border-radius: 18px;
	box-shadow: 0 18px 45px rgba(0, 0, 0, .15);
}

button {
	background: #6366f1;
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
		<h2>Add Category</h2>
		<form action="addCategory" method="post">
			<input name="name" placeholder="Category Name" required><br>
			<br>
			<br>
			<button>Add</button>
		</form>
		
		<br> <a href="dashboard.jsp" class="btn">Go to Dashboard</a>

	</div>

</body>
</html>
