<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%


    // Get the session attributes
    String email = (String) session.getAttribute("email");
    String role = (String) session.getAttribute("role");

    // Redirect to login if session attributes are not found
    if (email == null || role == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    // Retrieve the user's first name and last name from the session
    String firstName = (String) session.getAttribute("firstName");
    String lastName = (String) session.getAttribute("lastName");
%>


<!DOCTYPE html>
<html>
<head>
    <title>Update Profile</title>
    <link rel="stylesheet" href="css/update-profile.css">
</head>
<body>
<div class="update-form">
    <h2>Update Profile</h2>

    <!-- Display error message if available -->
    <% if (request.getAttribute("error") != null) { %>
    <div class="error-msg"><%= request.getAttribute("error") %></div>
    <% } %>

    <!-- Profile update form -->
    <form action="updateProfileServlet" method="post">
        <label for="email">Email (cannot change):</label>
        <!-- Email is read-only -->
        <input type="text" id="email" name="email" value="<%= email %>" readonly>

        <label for="firstName">First Name:</label>
        <input type="text" id="firstName" name="firstName" value="<%= firstName != null ? firstName : "" %>" required>

        <label for="lastName">Last Name:</label>
        <input type="text" id="lastName" name="lastName" value="<%= lastName != null ? lastName : "" %>" required>

        <label for="newPassword">New Password:</label>
        <input type="password" id="newPassword" name="newPassword" required>

        <input type="submit" value="Update Profile">
    </form>
</div>
</body>
</html>
