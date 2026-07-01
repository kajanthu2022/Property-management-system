<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Register</title>
    <link rel="stylesheet" type="text/css" href="css/register.css">
    <script>
        function setRole(role) {
            document.getElementById('role').value = role;
            document.getElementById('userTab').classList.remove('active');
            document.getElementById('sellerTab').classList.remove('active');
            if (role === 'user') {
                document.getElementById('userTab').classList.add('active');
            } else {
                document.getElementById('sellerTab').classList.add('active');
            }
        }
        window.onload = function () {
            setRole('user');
        };
    </script>
</head>
<body>
<div class="container">
    <h1>Register</h1>

    <div class="tab-container">
        <button id="userTab" class="tab-button active" onclick="setRole('user')">User Register</button>
        <button id="sellerTab" class="tab-button" onclick="setRole('seller')">Seller Register</button>
    </div>

    <%
        String error = request.getParameter("error");
        if (error != null && !error.isEmpty()) {
    %>
    <div class="error-message"><%= error %></div>
    <%
        }
    %>

    <form action="register" method="post">
        <input type="hidden" name="role" id="role" value="user">

        <label for="firstname">First Name:</label>
        <input type="text" id="firstname" name="firstName" placeholder="Enter your first name" required>

        <label for="lastname">Last Name:</label>
        <input type="text" id="lastname" name="lastName" placeholder="Enter your last name" required>

        <label for="email">Email:</label>
        <input type="email" id="email" name="email" placeholder="Enter your email" required>

        <label for="password">Password:</label>
        <input type="password" id="password" name="password" placeholder="Enter your password" required>

        <label for="confirmPassword">Confirm Password:</label>
        <input type="password" id="confirmPassword" name="confirmPassword" placeholder="Confirm your password" required>

        <div class="remember-me">
            <input type="checkbox" name="rememberMe" id="rememberMe">
            <label for="rememberMe">Remember Me</label>
        </div>

        <input type="submit" value="Register" class="submit-btn">
    </form>

    <form action="login.jsp" method="get" class="login-form">
        <input type="submit" value="Already have an account? Login" class="login-btn">
    </form>
</div>
</body>
</html>
