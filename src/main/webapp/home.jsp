<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Smart Expense Tracker | Home</title>

<style>
@import url('https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap');

*{
  margin:0;
  padding:0;
  box-sizing:border-box;
  font-family:'Inter',sans-serif;
}

/* ===== BACKGROUND ===== */
body{
  min-height:100vh;
  background:
    radial-gradient(circle at top left, rgba(34,197,94,.2), transparent 40%),
    radial-gradient(circle at bottom right, rgba(59,130,246,.2), transparent 40%),
    linear-gradient(180deg,#f8fafc,#eef2ff);
}

/* ===== NAVBAR ===== */
.navbar{
  display:flex;
  justify-content:space-between;
  align-items:center;
  padding:22px 60px;
}

.logo{
  display:flex;
  align-items:center;
  gap:10px;
  font-size:24px;
  font-weight:800;
}

.logo span{
  color:#22c55e;
}

.nav-links a{
  margin-left:24px;
  text-decoration:none;
  font-weight:600;
  color:#334155;
}

.nav-links a:hover{
  color:#22c55e;
}

/* ===== HERO SECTION ===== */
.hero{
  display:grid;
  grid-template-columns:1fr 1fr;
  align-items:center;
  padding:60px;
  gap:40px;
}

.hero h1{
  font-size:48px;
  font-weight:800;
  line-height:1.2;
}

.hero h1 span{
  color:#22c55e;
}

.hero p{
  margin-top:18px;
  font-size:16px;
  color:#475569;
  max-width:480px;
}

.hero-buttons{
  margin-top:32px;
}

.hero-buttons a{
  padding:14px 26px;
  border-radius:14px;
  text-decoration:none;
  font-weight:700;
  margin-right:16px;
  display:inline-block;
}

.btn-primary{
  background:linear-gradient(90deg,#22c55e,#3b82f6);
  color:#fff;
}

.btn-primary:hover{
  box-shadow:0 14px 35px rgba(34,197,94,.45);
}

.btn-outline{
  border:2px solid #22c55e;
  color:#22c55e;
}

.btn-outline:hover{
  background:#22c55e;
  color:#fff;
}

/* ===== HERO IMAGE ===== */
.hero img{
  width:100%;
  border-radius:26px;
  box-shadow:0 30px 70px rgba(0,0,0,.25);
}

/* ===== FEATURES ===== */
.features{
  padding:60px;
  text-align:center;
}

.features h2{
  font-size:34px;
  font-weight:800;
}

.features span{
  color:#22c55e;
}

.feature-cards{
  display:grid;
  grid-template-columns:repeat(3,1fr);
  gap:26px;
  margin-top:40px;
}

.card{
  background:#fff;
  padding:32px;
  border-radius:20px;
  box-shadow:0 18px 45px rgba(0,0,0,.12);
}

.card h3{
  margin-top:12px;
  font-size:20px;
}

.card p{
  margin-top:10px;
  color:#64748b;
}

/* ===== FOOTER ===== */
footer{
  text-align:center;
  padding:20px;
  color:#64748b;
}

/* RESPONSIVE */
@media(max-width:900px){
  .hero{
    grid-template-columns:1fr;
    text-align:center;
  }
  .feature-cards{
    grid-template-columns:1fr;
  }
}
</style>

</head>
<body>

<!-- NAVBAR -->
<div class="navbar">
  <div class="logo">
    💰 Smart <span>Expense</span>
  </div>
  <div class="nav-links">
    <a href="home.jsp">Home</a>
    <a href="login.jsp">Login</a>
    <a href="register.jsp">Register</a>
  </div>
</div>

<!-- HERO -->
<section class="hero">
  <div>
    <h1>Track Your <span>Expenses</span><br>Smarter & Faster</h1>
    <p>
      Smart Expense Tracker helps you monitor spending, manage budgets,
      and build better financial habits — all in one place.
    </p>

    <div class="hero-buttons">
      <a href="register.jsp" class="btn-primary">Get Started</a>
      <a href="login.jsp" class="btn-outline">Login</a>
    </div>
  </div>

  <img src="https://images.unsplash.com/photo-1554224155-6726b3ff858f">
</section>

<!-- FEATURES -->
<section class="features">
  <h2>Why Choose <span>Smart Expense</span>?</h2>

  <div class="feature-cards">
    <div class="card">
      📊
      <h3>Expense Tracking</h3>
      <p>Add and view your daily expenses with categories.</p>
    </div>

    <div class="card">
      💸
      <h3>Budget Control</h3>
      <p>Set budgets and avoid overspending.</p>
    </div>

    <div class="card">
      🔒
      <h3>Secure & Simple</h3>
      <p>Login-based system with secure data handling.</p>
    </div>
  </div>
</section>

<footer>
  © 2026 Smart Expense Tracker | Java • JDBC • Servlets • JSP
</footer>

</body>
</html>
