<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="jakarta.servlet.http.*, jakarta.servlet.*, java.util.*" %>
<%@ include file="header.jsp" %>
<%
    String propertyId = request.getParameter("propertyId");
    String userEmail = (String) session.getAttribute("email");
    String role = (String) session.getAttribute("role");

    if (propertyId == null || userEmail == null || role == null) {
%>
<p>Error: Missing property ID, user information, or role.</p>
<%
        return;
    }

    String dashboardPage = role.equals("seller") ? "sellerdashboard.jsp" : "userdashboard.jsp";


    String propertyTitle = "Sample Property Title for ID " + propertyId;
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Add Comment</title>
    <link rel="stylesheet" href="css/addreview.css">
</head>
<body>

<div class="comment-form-container">

    <!-- Top Header for Review System -->
    <div class="review-system-header">
        <h1>Real Estate Review System</h1>
    </div>

    <!-- Property Title Display -->
    <div class="property-title">

    </div>

    <h2>Leave a Comment</h2>

    <form action="SubmitReviewServlet" method="post" class="comment-form">

        <label for="userEmail">Your Email:</label>
        <input type="text" id="userEmail" name="userEmail" value="<%= userEmail %>" readonly>

        <label for="propertyId">Property ID:</label>
        <input type="text" id="propertyId" name="propertyId" value="<%= propertyId %>" readonly>

        <label for="reviewType">Review Type:</label>
        <select name="reviewType" id="reviewType" required>
            <option value="property">Property</option>
            <option value="seller">Seller</option>
        </select>

        <label for="reviewText">Your Comment:</label>
        <textarea name="reviewText" id="reviewText" placeholder="Write your comment here..." required></textarea>

        <label>Rating:</label>
        <div class="rating">
            <input type="radio" name="rating" id="star5" value="5"><label for="star5">★</label>
            <input type="radio" name="rating" id="star4" value="4"><label for="star4">★</label>
            <input type="radio" name="rating" id="star3" value="3"><label for="star3">★</label>
            <input type="radio" name="rating" id="star2" value="2"><label for="star2">★</label>
            <input type="radio" name="rating" id="star1" value="1"><label for="star1">★</label>
        </div>

        <input type="submit" value="Submit review">

    </form>

    <%
        String success = request.getParameter("success");
        String error = request.getParameter("error");
        if ("1".equals(success)) {
    %>
    <div class="message success">Comment submitted successfully!</div>
    <%
    } else if (error != null) {
    %>
    <div class="message error">Error: <%= error %></div>
    <%
        }
    %>

    <div class="back-container">
        <a href="<%= dashboardPage %>" class="back-btn">← Back to Dashboard</a>
    </div>
</div>

</body>
</html>
