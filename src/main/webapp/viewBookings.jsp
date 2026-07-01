<%@ page import="java.io.*, java.util.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>My Bookings</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f2f2f2;
            padding: 30px;
        }

        h2 {
            color: #333;
        }

        .back-button-container {
            margin-bottom: 20px;
        }

        .back-button-container a button {
            background-color: #3498db;
            color: white;
            border: none;
            padding: 10px 20px;
            cursor: pointer;
            border-radius: 5px;
            font-size: 14px;
        }

        .back-button-container a button:hover {
            background-color: #2980b9;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            background-color: #fff;
            box-shadow: 0 0 10px rgba(0,0,0,0.1);
        }

        th, td {
            padding: 12px;
            border: 1px solid #ccc;
        }

        th {
            background-color: #3498db;
            color: white;
        }

        tr:nth-child(even) {
            background-color: #f9f9f9;
        }

        .no-bookings {
            margin-top: 20px;
            background-color: #fff3cd;
            color: #856404;
            padding: 15px;
            border-radius: 5px;
        }

        .cancel-button {
            background-color: #e74c3c;
            color: white;
            border: none;
            padding: 8px 12px;
            cursor: pointer;
            border-radius: 4px;
        }

        .cancel-button:hover {
            background-color: #c0392b;
        }
    </style>
</head>
<body>

<div class="back-button-container">
    <a href="user-dashboard">
        <button>Back to Dashboard</button>
    </a>
</div>

<h2>My Bookings</h2>

<%
    String loggedInEmail = (String) session.getAttribute("email");

    if (loggedInEmail == null) {
        response.sendRedirect("login.jsp?error=Please+login+first");
        return;
    }

    final String BOOKING_FILE = "bookings.txt";
    String bookingFilePath = System.getProperty("catalina.home") + File.separator + "bin" + File.separator + BOOKING_FILE;
    File bookingFile = new File(bookingFilePath);

    if (!bookingFile.exists()) {
        bookingFile.createNewFile();
    }

    boolean hasBookings = false;
%>

<table>
    <thead>
    <tr>
        <th>Booking ID</th>
        <th>Property ID</th>
        <th>User Email</th>
        <th>Full Name</th>
        <th>Phone Number</th>
        <th>Booking Date & Time</th>
        <th>Action</th>
    </tr>
    </thead>
    <tbody>
    <%
        try (BufferedReader reader = new BufferedReader(new FileReader(bookingFile))) {
            String line;
            while ((line = reader.readLine()) != null) {
                String[] parts = line.split(",");
                if (parts.length == 7 && parts[2].trim().equalsIgnoreCase(loggedInEmail)) {
                    hasBookings = true;
    %>
    <tr>
        <td><%= parts[0] %></td>
        <td><%= parts[1] %></td>
        <td><%= parts[2] %></td>
        <td><%= parts[3] %> <%= parts[4] %></td>
        <td><%= parts[5] %></td>
        <td><%= parts[6] %></td>
        <td>
            <form action="cancelBooking" method="post" style="display:inline;">
                <input type="hidden" name="propertyId" value="<%= parts[1] %>">
                <button type="submit" class="cancel-button" onclick="return confirm('Are you sure you want to cancel this booking?');">Cancel</button>
            </form>
        </td>
    </tr>
    <%
                }
            }
        } catch (IOException e) {
            out.println("<tr><td colspan='7'>Error reading bookings file.</td></tr>");
            e.printStackTrace();
        }
    %>
    </tbody>
</table>

<%
    if (!hasBookings) {
%>
<div class="no-bookings">No bookings found for your account.</div>
<%
    }
%>

</body>
</html>
