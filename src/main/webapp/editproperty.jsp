<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.example.demo.models.Property" %>
<%@ page import="com.example.demo.service.PropertyManager" %>
<%@ page import="java.util.*" %>
<%@ include file="header.jsp" %>

<%
    String propertyId = request.getParameter("id");
    PropertyManager propertyManager = new PropertyManager();
    Property selectedProperty = propertyManager.findPropertyById(propertyId);

    if (selectedProperty == null && propertyId != null) {
%>
<h2>Property not found.</h2>
<a href="seller-dashboard">Back to Dashboard</a>
<%
        return;
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title><%= (propertyId != null) ? "Edit Property" : "Create Property" %></title>
    <link rel="stylesheet" href="css/edit-property.css">
</head>
<body>

<div class="property-details-container">
    <h2><%= (propertyId != null) ? "Edit Property" : "Create Property" %></h2>

    <form action="<%= (propertyId != null) ? "update-property" : "create-property" %>" method="POST" enctype="multipart/form-data">
        <% if (propertyId != null) { %>
        <input type="hidden" name="id" value="<%= selectedProperty.getId() %>">
        <% } %>

        <label for="title">Property Title:</label>
        <input type="text" name="title" id="title" value="<%= (propertyId != null) ? selectedProperty.getTitle() : "" %>" required>

        <label for="location">Location:</label>
        <input type="text" name="location" id="location" value="<%= (propertyId != null) ? selectedProperty.getLocation() : "" %>" required>

        <label for="type">Property Type:</label>
        <select name="type" id="type" required>
            <option value="House" <%= (propertyId != null && "House".equals(selectedProperty.getType())) ? "selected" : "" %>>House</option>
            <option value="Apartment" <%= (propertyId != null && "Apartment".equals(selectedProperty.getType())) ? "selected" : "" %>>Apartment</option>
            <option value="Villa" <%= (propertyId != null && "Villa".equals(selectedProperty.getType())) ? "selected" : "" %>>Villa</option>
            <option value="Bungalow" <%= (propertyId != null && "Bungalow".equals(selectedProperty.getType())) ? "selected" : "" %>>Bungalow</option>
        </select>

        <label for="description">Description:</label>
        <textarea name="description" id="description" required><%= (propertyId != null) ? selectedProperty.getDescription() : "" %></textarea>

        <label for="price">Price ($):</label>
        <input type="number" name="price" id="price" value="<%= (propertyId != null) ? selectedProperty.getPrice() : "" %>" required step="0.01">

        <label for="radius">Radius (ft):</label>
        <input type="number" name="radius" id="radius" value="<%= (propertyId != null) ? selectedProperty.getRadius() : "" %>" required step="1">

        <label for="image">Image:</label>
        <input type="file" name="image" accept="image/*">

        <% if (propertyId != null && selectedProperty.getImageFileName() != null) { %>
        <div class="small-box">
            <p>Current Image:</p>
            <img src="images/<%= selectedProperty.getImageFileName() %>" alt="Property Image">
        </div>
        <% } %>

        <label for="phoneNumber">Seller's Phone Number:</label>
        <input type="text" name="phoneNumber" id="phoneNumber" value="<%= (propertyId != null) ? selectedProperty.getSellerPhone() : "" %>" required>

        <input type="submit" value="<%= (propertyId != null) ? "Update Property" : "Create Property" %>" class="submit-btn">
    </form>

    <a href="seller-dashboard" class="back-btn">← Back to Dashboard</a>
</div>

</body>
</html>
