<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Login</title>
  <link rel="stylesheet" type="text/css" href="css/login.css"> <!-- Link to external CSS -->
  <script>
    function setRole(role) {
      document.getElementById('role').value = role;

      // Change active tab
      document.getElementById('userTab').classList.remove('active');
      document.getElementById('sellerTab').classList.remove('active');
      if (role === 'user') {
        document.getElementById('userTab').classList.add('active');
      } else {
        document.getElementById('sellerTab').classList.add('active');
      }
    }

    window.onload = function () {
      setRole('user'); // Default to user on page load
    };
  </script>
</head>
<body>
<div class="form-container">
  <h1>Login</h1>

  <!-- Tab Container for Switching between User and Seller Role -->
  <div class="tab-container">
    <button id="userTab" class="tab-button active" onclick="setRole('user')">User Login</button>
    <button id="sellerTab" class="tab-button" onclick="setRole('seller')">Seller Login</button>
  </div>

  <!-- Show error if exists -->
  <%
    String error = request.getParameter("error");
    if (error != null && !error.isEmpty()) {
  %>
  <div class="error"><%= error %></div>
  <%
    }
  %>

  <!-- Login Form -->
  <form action="login" method="post">
    <input type="hidden" name="role" id="role" value="user"> <!-- Default role is 'user' -->

    <label for="email">Email:</label>
    <input type="email" id="email" name="email" placeholder="Enter your email" required>

    <label for="password">Password:</label>
    <input type="password" id="password" name="password" placeholder="Enter your password" required>

    <!-- Remember Me checkbox -->
    <div class="remember-me">
      <input type="checkbox" name="rememberMe" id="rememberMe">
      <label for="rememberMe">Remember Me</label>
    </div>

    <input type="submit" value="Login" class="submit-btn">
  </form>

  <!-- Register Button -->
  <form action="register.jsp" method="get" class="register-form">
    <input type="submit" value="Don't have an account? Register" class="register-btn">
  </form>
</div>
</body>
</html>
