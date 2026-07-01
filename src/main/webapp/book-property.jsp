<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.example.demo.service.PropertyManager" %>
<%@ page import="com.example.demo.models.Property" %>

<%
    String propertyId = request.getParameter("propertyId");
    Property property = PropertyManager.findPropertyById(propertyId);

    // Retrieve logged-in user's info from session
    String firstName = (String) session.getAttribute("firstName");
    String lastName = (String) session.getAttribute("lastName");
    String userEmail = (String) session.getAttribute("email");

    // Get seller email from the property
    String sellerEmail = property != null ? property.getSellerEmail() : null;

    // Get any message from session (like error or success)
    String msg = null;
    if (session.getAttribute("msg") != null) {
        msg = (String) session.getAttribute("msg");
        session.removeAttribute("msg");
    }
%>

<% if (property != null && userEmail != null) { %>
<!DOCTYPE html>
<html>
<head>
    <title>Book Property</title>
    <link rel="stylesheet" href="css/book-property.css" />
</head>
<body>
<h1>Book Property: <%= property.getTitle() %></h1>

<% if (msg != null) { %>
<div style="color: red; margin-bottom: 10px;"><%= msg %></div>
<% } %>

<form method="post" action="add-booking">
    <input type="hidden" name="propertyId" value="<%= property.getId() %>">
    <input type="hidden" name="userEmail" value="<%= userEmail %>">
    <input type="hidden" name="sellerEmail" value="<%= sellerEmail != null ? sellerEmail : "" %>">

    <label for="firstName">First Name:</label><br>
    <input type="text" id="firstName" name="firstName" value="<%= firstName != null ? firstName : "" %>" required><br><br>

    <label for="lastName">Last Name:</label><br>
    <input type="text" id="lastName" name="lastName" value="<%= lastName != null ? lastName : "" %>" required><br><br>

    <label for="userEmailDisplay">Your Email:</label><br>
    <input type="email" id="userEmailDisplay" value="<%= userEmail %>" readonly><br><br>

    <label for="sellerEmailDisplay">Seller Email:</label><br>
    <input type="email" id="sellerEmailDisplay" value="<%= sellerEmail != null ? sellerEmail : "" %>" readonly><br><br>

    <label for="phoneNumber">Phone Number:</label><br>
    <input type="tel" id="phoneNumber" name="phoneNumber" placeholder="Enter your phone number" required autocomplete="off"><br><br>

    <input type="submit" value="Confirm Booking" style="margin-top: 15px;">
</form>
</body>
</html>
<% } else { %>
<h2>Property not found or user not logged in.</h2>
<% } %>
