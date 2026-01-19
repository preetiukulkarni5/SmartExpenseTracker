<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="com.expensetracker.model.User" %>

<%
    // Prevent browser cache
    response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
    response.setHeader("Pragma", "no-cache");
    response.setDateHeader("Expires", 0);

    User user = (User) session.getAttribute("user");

    // If not logged in, redirect to login
    if (user == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Smart Expense Tracker | Dashboard</title>

<link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap" rel="stylesheet">

<style>
*{
  margin:0;
  padding:0;
  box-sizing:border-box;
  font-family:'Inter',sans-serif;
}

body{
  min-height:100vh;
  background:
    radial-gradient(circle at top left, rgba(34,197,94,.25), transparent 40%),
    radial-gradient(circle at bottom right, rgba(59,130,246,.25), transparent 40%),
    linear-gradient(180deg,#f8fafc,#eef2ff);
  padding:40px;
}

.container{
  max-width:1100px;
  margin:0 auto;
}

.header{
  display:flex;
  justify-content:space-between;
  align-items:center;
  margin-bottom:40px;
}

.header h2{
  font-size:34px;
  font-weight:800;
  color:#334155;
}

.header span{
  color:#3b82f6;
}

.logout{
  background:#ef4444;
  color:white;
  padding:10px 20px;
  border-radius:10px;
  text-decoration:none;
  font-weight:600;
}

.dashboard-cards{
  display:grid;
  grid-template-columns:repeat(auto-fit,minmax(260px,1fr));
  gap:28px;
}

.card{
  background:#fff;
  padding:30px;
  border-radius:20px;
  box-shadow:0 18px 45px rgba(0,0,0,.12);
  text-align:center;
  transition:transform .3s, box-shadow .3s;
}

.card:hover{
  transform:translateY(-8px);
  box-shadow:0 30px 60px rgba(0,0,0,.2);
}

.card .icon{
  font-size:42px;
  margin-bottom:15px;
}

.card h3{
  font-size:20px;
  font-weight:700;
  color:#1e293b;
  margin-bottom:10px;
}

.card p{
  color:#64748b;
  font-size:15px;
}

.card a{
  display:inline-block;
  margin-top:18px;
  padding:12px 26px;
  border-radius:12px;
  font-weight:600;
  text-decoration:none;
  color:#fff;
  background:linear-gradient(90deg,#22c55e,#3b82f6);
}

.card a:hover{
  box-shadow:0 12px 25px rgba(34,197,94,.45);
}

footer{
  text-align:center;
  margin-top:60px;
  color:#64748b;
  font-size:14px;
}
</style>
</head>

<body>

<div class="container">

  <div class="header">
    <h2>Welcome, <span><%= user.getName() %></span></h2>
    <a href="logout.jsp" class="logout">Logout</a>
  </div>

  <div class="dashboard-cards">

    <div class="card">
      <div class="icon">📥</div>
      <h3>Add Expense</h3>
      <p>Record daily expenses and manage spending.</p>
      <a href="addExpense.jsp">Add Expense</a>
    </div>

    <div class="card">
      <div class="icon">📊</div>
      <h3>View Expenses</h3>
      <p>View and analyze your expense history.</p>
      <a href="viewExpenses.jsp">View Expenses</a>
    </div>

    <div class="card">
      <div class="icon">💰</div>
      <h3>Add Income</h3>
      <p>Track income from salary or other sources.</p>
      <a href="addIncome.jsp">Add Income</a>
    </div>

    <div class="card">
      <div class="icon">🧮</div>
      <h3>Set Budget</h3>
      <p>Define your monthly spending limit.</p>
      <a href="budget.jsp">Set Budget</a>
    </div>

    <div class="card">
      <div class="icon">🏷</div>
      <h3>Categories</h3>
      <p>Manage expense categories easily.</p>
      <a href="category.jsp">Manage Categories</a>
    </div>

    <div class="card">
      <div class="icon">📈</div>
      <h3>Reports</h3>
      <p>View monthly and yearly summaries.</p>
      <a href="reports.jsp">View Reports</a>
    </div>

  </div>

  <footer>
    © 2026 Smart Expense Tracker | Java • JDBC • Servlets • JSP
  </footer>

</div>

</body>
</html>
