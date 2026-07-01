<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.example.demo.models.Review" %>
<%@ page import="com.example.demo.models.Property" %>
<%@ page import="com.example.demo.service.ReviewManager" %>
<%@ page import="com.example.demo.service.PropertyManager" %>
<%@ page import="java.util.List" %>
<%@ page import="java.util.ArrayList" %>
<%@ include file="header.jsp" %>

<!DOCTYPE html>
<html>
<head>
    <title>All Property Reviews</title>
    <link rel="stylesheet" href="css/allcomment.css">
</head>
<body>

<h2>All Reviews on Properties</h2>

<%
    List<Review> allReviews = new ArrayList<>();
    try {
        allReviews = ReviewManager.getAllReviews();
    } catch (Exception e) {
        out.print("<p class='error-msg'>Failed to load reviews.</p>");
    }

    PropertyManager propertyManager = new PropertyManager();
    boolean hasReviews = false;

    if (allReviews != null && !allReviews.isEmpty()) {
        for (Review review : allReviews) {

            if (!"property".equalsIgnoreCase(review.getReviewType())) {
                continue;
            }

            hasReviews = true;
            Property property = null;
            try {
                property = propertyManager.findPropertyById(review.getPropertyId());
            } catch (Exception e) {
                // Logging optional
            }
%>
<div class="comment-box">
    <form method="post" action="deleteReview" onsubmit="return confirm('Are you sure you want to delete this review?');">
        <input type="hidden" name="reviewId" value="<%= review.getId() %>">
        <button type="submit" class="delete-btn">Delete</button>
    </form>
    <p><strong>User:</strong> <%= review.getUserEmail() %></p>
    <p><strong>Property:</strong>
        <%
            if (property != null) {
        %>
        <a href="view-property.jsp?id=<%= property.getId() %>"><%= property.getTitle() %></a>
        <%
        } else {
        %>
        Property ID: <%= review.getPropertyId() %> (Not found)
        <%
            }
        %>
    </p>
    <p><strong>Review:</strong> <%= review.getText() %></p>
    <p><strong>Rating:</strong>
        <span class="stars">
        <%
            int rating = review.getRating();
            for (int i = 1; i <= 5; i++) {
                if (i <= rating) {
        %>
            <span class="filled">★</span>
        <%
        } else {
        %>
            <span>★</span>
        <%
                }
            }
        %>
        </span>
    </p>
    <p><strong>Date:</strong> <%= review.getTimestamp() %></p>
</div>
<%
        }
    }

    if (!hasReviews) {
%>
<p>No property reviews found.</p>
<%
    }
%>

<div style="text-align: center;">
    <a href="seller-dashboard" class="back-btn">← Back to Dashboard</a>
</div>

</body>
</html>
