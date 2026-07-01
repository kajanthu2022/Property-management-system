<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.example.demo.models.Property" %>
<%@ page import="com.example.demo.service.PropertyManager" %>
<%@ page import="com.example.demo.service.MediaService" %>
<%@ page import="com.example.demo.models.Media" %>
<%@ page import="java.util.*" %>
<%@ page import="com.example.demo.models.Comment" %>
<%@ page import="com.example.demo.service.CommentManager" %>
<%@ include file="header.jsp" %>

<!DOCTYPE html>
<html>
<head>
    <title>View Property Details</title>
    <link rel="stylesheet" href="css/view.css">

</head>
<body>

<%
    String propertyId = request.getParameter("id");
    PropertyManager propertyManager = new PropertyManager();
    Property selectedProperty = null;
    List<Media> mediaList = new ArrayList<>();

    try {
        selectedProperty = propertyManager.findPropertyById(propertyId);


        MediaService mediaService = new MediaService();
        mediaList = mediaService.getMediaByPropertyId(Integer.parseInt(propertyId));
    } catch (Exception e) {
        out.println("<p style='color:red;'>Error loading property details.</p>");
    }

    if (selectedProperty == null) {
%>
<h2>Property not found.</h2>
<a href="seller-dashboard.jsp" class="back-btn">Back to Dashboard</a>
</body>
</html>
<%
        return;
    }
%>

<div class="property-details-container">

    <img src="images/<%= selectedProperty.getImageFileName() != null ? selectedProperty.getImageFileName() : "default.jpg" %>" alt="Property Image">

    <h2><%= selectedProperty.getTitle() %></h2>

    <p><strong>Location:</strong> <%= selectedProperty.getLocation() %></p>
    <p><strong>Type:</strong> <%= selectedProperty.getType() %></p>
    <p><strong>Price:</strong> $<%= selectedProperty.getPrice() %></p>
    <p><strong>Radius:</strong> <%= selectedProperty.getRadius() %> ft</p>
    <p><strong>Description:</strong> <%= selectedProperty.getDescription() %></p>

    <div class="small-box">
        <p><strong>Seller Phone:</strong> <%= selectedProperty.getSellerPhone() != null ? selectedProperty.getSellerPhone() : "Not provided" %></p>
        <p><strong>Booked By:</strong> <%= selectedProperty.getBookedBy() != null && !selectedProperty.getBookedBy().isEmpty() ? selectedProperty.getBookedBy() : "Not Booked" %></p>
    </div>

    <!-- Comments Section -->
    <%
        List<Comment> comments = new ArrayList<>();
        if (propertyId != null && !propertyId.isEmpty()) {
            comments = CommentManager.getCommentsByPropertyId(propertyId);
        }
    %>

    <div class="small-box">
        <h3>User Comments</h3>
        <%
            if (comments != null && !comments.isEmpty()) {
                for (Comment comment : comments) {
        %>
        <div class="comment-box">
            <p><strong><%= comment.getUserEmail() %>:</strong> <%= comment.getText() %></p>
        </div>
        <%
            }
        } else {
        %>
        <p>No comments available.</p>
        <%
            }
        %>
    </div>

    <!-- Media Section -->
    <div class="small-box">
        <h3>Additional Media:</h3>
        <div class="media-preview" style="display: flex; flex-wrap: wrap; gap: 20px;">
            <%
                if (mediaList != null && !mediaList.isEmpty()) {
                    for (Media media : mediaList) {
                        String fileName = media.getUrl().substring(media.getUrl().lastIndexOf('/') + 1).toLowerCase();
                        String filePath = media.getUrl();

                        if (fileName.endsWith(".mp4") || fileName.endsWith(".webm") || fileName.endsWith(".ogg")) {
            %>
            <div class="media-item" style="flex: 1 1 300px;">
                <video controls width="100%" style="max-width: 320px;">
                    <source src="<%= filePath %>" type="video/mp4">
                    Your browser does not support the video tag.
                </video>
            </div>
            <%
            } else if (fileName.endsWith(".jpg") || fileName.endsWith(".jpeg") ||
                    fileName.endsWith(".png") || fileName.endsWith(".gif")) {
            %>
            <div class="media-item" style="flex: 1 1 300px;">
                <img src="<%= filePath %>" alt="Media" style="max-width: 320px; height: auto; border: 1px solid #ccc; padding: 5px;">
            </div>
            <%
            } else {
            %>
            <div class="media-item" style="flex: 1 1 300px;">
                <p>Unsupported file format: <%= fileName %></p>
            </div>
            <%
                    }
                }
            } else {
            %>
            <p>No additional media available for this property.</p>
            <%
                }
            %>
        </div>
    </div>

    <!-- Booking Info Link -->
    <a href="seller-bookings.jsp?id=<%= selectedProperty.getId() %>" class="booking-info-btn">View Booking Information</a>

    <!-- Back Button -->
    <a href="seller-dashboard" class="back-btn">← Back to Dashboard</a>
</div>

</body>
</html>
