<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%
    if (session != null) {
        session.invalidate();
    }
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Logging Out...</title>

<style>
@import url('https://fonts.googleapis.com/css2?family=Inter:wght@400;600;700&display=swap');

* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
    font-family: 'Inter', sans-serif;
}

body {
    min-height: 100vh;
    display: flex;
    align-items: center;
    justify-content: center;
    background: linear-gradient(135deg, #22c55e, #3b82f6);
}

.card {
    background: #fff;
    padding: 40px 50px;
    border-radius: 18px;
    text-align: center;
    box-shadow: 0 25px 50px rgba(0,0,0,.25);
    animation: fadeIn 0.8s ease;
}

h2 {
    color: #1e293b;
    margin-bottom: 10px;
}

p {
    color: #64748b;
    font-size: 16px;
}

.spinner {
    margin: 25px auto 0;
    width: 40px;
    height: 40px;
    border: 4px solid #e5e7eb;
    border-top: 4px solid #22c55e;
    border-radius: 50%;
    animation: spin 1s linear infinite;
}

@keyframes spin {
    to { transform: rotate(360deg); }
}

@keyframes fadeIn {
    from { opacity: 0; transform: translateY(20px); }
    to { opacity: 1; transform: translateY(0); }
}
</style>

<meta http-equiv="refresh" content="2;url=login.jsp">

</head>
<body>

<div class="card">
    <h2>You’ve been logged out</h2>
    <p>Redirecting to login page...</p>
    <div class="spinner"></div>
</div>

</body>
</html>
