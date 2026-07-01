<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.example.demo.models.Property" %>
<%@ page import="java.util.*" %>
<%
    String sellerEmail = (String) session.getAttribute("email");
    if (sellerEmail == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Seller Dashboard</title>
    <link rel="stylesheet" href="./css/seller-dashboard.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
</head>
<body>

<div class="top-bar">
    <div class="top-nav-tabs">
        <a href="seller-dashboard">Dashboard</a>
        <a href="seller-bookings.jsp">Bookings</a>
        <a href="viewinquiries.jsp">Messages</a>
        <a href="all-comments.jsp">Reviews</a>
    </div>
    <div class="top-bar-right">
        <div class="account-dropdown">
            <i class="fas fa-user-circle account-icon" onclick="toggleDropdown()"></i>
            <div id="accountMenu" class="dropdown-content">
                <a href="updateprofile.jsp">Update Profile</a>
                <form action="delete-Profile" method="post" onsubmit="return confirm('Delete your account?');">
                    <input type="hidden" name="email" value="<%= sellerEmail %>">
                    <input type="hidden" name="role" value="seller">
                    <input type="submit" value="Delete Profile" class="dropdown-link-button">
                </form>
            </div>
        </div>
        <div class="user-info">Logged in as: <%= sellerEmail %></div>
        <form action="login.jsp" method="post">
            <input type="submit" value="Logout" class="logout-btn">
        </form>
    </div>
</div>

<div class="add-property">
    <a href="add-property.jsp" class="add-btn">+ Add New Property</a>
</div>

<div class="property-container">
    <%
        List<Property> properties = (List<Property>) request.getAttribute("properties");
        if (properties != null && !properties.isEmpty()) {
            for (Property property : properties) {
    %>
    <div class="property-card">
        <img src="images/<%= property.getImageFileName() != null ? property.getImageFileName() : "default.jpg" %>" alt="Property Image" class="property-image">
        <div class="property-info">
            <h3><%= property.getTitle() %></h3>
            <p><strong>Location:</strong> <%= property.getLocation() %></p>
            <p><strong>Type:</strong> <%= property.getType() %></p>
            <p><strong>Price:</strong> Rs.<%= property.getPrice() %></p>
            <p><strong>Radius:</strong> <%= property.getRadius() %> ft</p>
            <p><strong>Description:</strong> <%= property.getDescription() %></p>
            <p><strong>Booked By:</strong> <%= property.getBookedBy() != null && !property.getBookedBy().isEmpty() ? property.getBookedBy() : "Not Booked" %></p>

            <div class="actions">
                <form action="view-property.jsp" method="get">
                    <input type="hidden" name="id" value="<%= property.getId() %>">
                    <input type="submit" value="View Details" class="view-btn">
                </form>

                <form action="editproperty.jsp" method="get">
                    <input type="hidden" name="id" value="<%= property.getId() %>">
                    <input type="submit" value="Edit" class="edit-btn">
                </form>

                <form action="delete-property" method="post" onsubmit="return confirm('Are you sure you want to delete this property?');">
                    <input type="hidden" name="id" value="<%= property.getId() %>">
                    <input type="submit" value="Delete" class="delete-btn">
                </form>
            </div>
        </div>
    </div>
    <%
        }
    } else {
    %>
    <p class="no-properties">No properties found. <a href="add-property.jsp">Add a new property</a>.</p>
    <%
        }
    %>
</div>

<script>
    function toggleDropdown() {
        document.getElementById("accountMenu").classList.toggle("show-dropdown");
    }

    window.onclick = function(event) {
        if (!event.target.matches('.account-icon')) {
            const dropdown = document.getElementById("accountMenu");
            if (dropdown && dropdown.classList.contains('show-dropdown')) {
                dropdown.classList.remove('show-dropdown');
            }
        }
    }
</script>

</body>
</html>
