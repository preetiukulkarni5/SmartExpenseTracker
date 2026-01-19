<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Smart Expense Tracker | Register</title>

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
  display:flex;
  justify-content:center;
  align-items:center;
  background:
    radial-gradient(circle at top left, rgba(34,197,94,.18), transparent 45%),
    radial-gradient(circle at bottom right, rgba(59,130,246,.18), transparent 45%),
    linear-gradient(180deg,#f8fafc,#eef2ff);
  position:relative;
  overflow:hidden;
}

body::before,
body::after{
  content:'';
  position:absolute;
  width:320px;
  height:320px;
  border-radius:50%;
  filter:blur(120px);
  opacity:.35;
  z-index:0;
}

body::before{
  background:#22c55e;
  top:12%;
  left:10%;
}

body::after{
  background:#3b82f6;
  bottom:12%;
  right:10%;
}

/* ===== CARD ===== */
.container{
  width:800px;
  min-height:520px;   /* allows growth */
  background:rgba(255,255,255,.96);
  border-radius:24px;
  display:grid;
  grid-template-columns:1fr 1fr;
  overflow:hidden;
  box-shadow:0 40px 90px rgba(0,0,0,.15);
}

/* ===== FORM ===== */
.form-section{
  padding:50px;
  display:flex;
  flex-direction:column;
  justify-content:center;
}

/* BRAND */
.brand{
  display:flex;
  align-items:center;
  gap:12px;
  margin-bottom:18px;
}

.brand img{
  width:46px;
}

.brand h1{
  font-size:26px;
  font-weight:800;
}

.brand span{
  color:#22c55e;
}

.form-section h2{
  font-size:30px;
  font-weight:800;
  margin-bottom:6px;
}

.form-section p{
  color:#64748b;
  margin-bottom:26px;
}

/* INPUTS */
.form-group{
  margin-bottom:16px;
  position:relative;
}

.form-group input{
  width:100%;
  padding:15px 48px 15px 15px;
  border-radius:14px;
  border:1px solid #e2e8f0;
  font-size:14px;
}

.form-group input:focus{
  outline:none;
  border-color:#22c55e;
  box-shadow:0 0 0 3px rgba(34,197,94,.18);
}

/* PASSWORD EYE */
.eye{
  position:absolute;
  right:16px;
  top:50%;
  transform:translateY(-50%);
  cursor:pointer;
  font-size:18px;
  color:#64748b;
}

.eye:hover{
  color:#22c55e;
}

/* BUTTON */
button{
  margin-top:14px;
  padding:18px;
  border:none;
  border-radius:16px;
  background:linear-gradient(90deg,#22c55e,#3b82f6);
  color:#fff;
  font-size:17px;
  font-weight:800;
  cursor:pointer;
  transition:.35s;
}

button:hover{
  transform:translateY(-3px);
  box-shadow:0 18px 45px rgba(34,197,94,.45);
}

button:active{
  transform:scale(.96);
}

/* LINK */
.login-link{
  margin-top:22px;
  font-size:14px;
  color:#64748b;
}

.login-link a{
  color:#22c55e;
  font-weight:600;
  text-decoration:none;
}

/* ===== IMAGE ===== */
.image-section{
  position:relative;
}

.image-section img{
  width:100%;
  height:100%;
  object-fit:cover;
}

/* IMAGE OVERLAY */
.overlay{
  position:absolute;
  inset:0;
  background:linear-gradient(
    135deg,
    rgba(2,6,23,.6),
    rgba(2,6,23,.3)
  );
  display:flex;
  flex-direction:column;
  justify-content:flex-start;
  padding:50px;
  color:#fff;
}

.overlay h3{
  font-size:34px;
  font-weight:800;
  margin-top:40px;
}

.overlay span{
  color:#22c55e;
}

.overlay p{
  margin-top:14px;
  max-width:280px;
  color:#e5e7eb;
}

/* RESPONSIVE */
@media(max-width:900px){
  .container{
    grid-template-columns:1fr;
    height:auto;
  }
  .image-section{
    display:none;
  }
}
</style>

<script>
function togglePassword(){
  const pwd = document.getElementById("password");
  const eye = document.getElementById("eye");

  if(pwd.type === "password"){
    pwd.type = "text";
    eye.textContent = "🙈";
  }else{
    pwd.type = "password";
    eye.textContent = "👁️";
  }
}
</script>

</head>
<body>

<div class="container">

  <!-- LEFT FORM -->
  <div class="form-section">

    <div class="brand">
      <img src="https://cdn-icons-png.flaticon.com/512/3135/3135679.png">
      <h1>Smart <span>Expense</span></h1>
    </div>

    <h2>Create Account</h2>
    <p>Start managing your expenses efficiently.</p>

    <form action="register" method="post">

      <div class="form-group">
        <input type="text" name="name" placeholder="Full Name" required>
      </div>

      <div class="form-group">
        <input type="email" name="email" placeholder="Email Address" required>
      </div>

      <div class="form-group">
        <input type="password" id="password" name="password" placeholder="Password" required>
        <span class="eye" id="eye" onclick="togglePassword()">👁️</span>
      </div>

      <button type="submit">Create Account</button>
    </form>

    <div class="login-link">
      Already have an account? <a href="login.jsp">Login</a>
    </div>

  </div>

  <!-- RIGHT IMAGE -->
  <div class="image-section">
    <img src="https://images.unsplash.com/photo-1554224154-22dec7ec8818">
    <div class="overlay">
      <h3>Control Your<br><span>Expenses</span></h3>
      <p>Plan budgets, track spending, and build smarter habits.</p>
    </div>
  </div>

</div>

</body>
</html>
