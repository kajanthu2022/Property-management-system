<%@ page import="java.util.*, java.io.*" %>
<%@ include file="header.jsp" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>View Inquiries</title>
    <style>
        body {
            background-color: #e8f5e9;
            font-family: Arial, sans-serif;
        }
        h1 {
            color: #2e7d32;
        }
        table {
            width: 95%;
            margin: 20px auto;
            border-collapse: collapse;
            background-color: #ffffff;
        }
        th, td {
            border: 1px solid #81c784;
            padding: 10px;
            text-align: left;
            vertical-align: top;
        }
        th {
            background-color: #66bb6a;
            color: white;
        }
        tr:nth-child(even) {
            background-color: #f1f8e9;
        }
        textarea {
            width: 100%;
            height: 60px;
            resize: none;
        }
        .send-btn {
            background-color: #2e7d32;
            color: white;
            padding: 6px 12px;
            border: none;
            cursor: pointer;
            margin-top: 5px;
        }
        .send-btn:hover {
            background-color: #1b5e20;
        }
        .back-btn {
            background-color: #81c784;
            color: white;
            padding: 10px 15px;
            border: none;
            cursor: pointer;
            text-decoration: none;
            display: inline-block;
            margin-top: 20px;
        }
        .back-btn:hover {
            background-color: #66bb6a;
        }
    </style>
</head>
<body>
<h1 align="center">All Inquiries</h1>

<%
    String message = request.getParameter("message");
    if (message != null) {
%>
<p style="color: green; text-align: center;"><%= message %></p>
<%
    }
%>

<table>
    <tr>
        <th>Property ID</th>
        <th>User Name</th>
        <th>Email</th>
        <th>Message</th>
        <th>Status</th>
        <th>Reply</th>
    </tr>
    <%
        String filePath = "inquiries.txt"; // adjust to full path if needed
        File file = new File(filePath);
        if (file.exists()) {
            BufferedReader reader = new BufferedReader(new FileReader(file));
            String line;
            String propertyId = "", userName = "", email = "", messageText = "";
            while ((line = reader.readLine()) != null) {
                if (line.startsWith("Property ID:")) {
                    propertyId = line.substring(12).trim();
                } else if (line.startsWith("User Name:")) {
                    userName = line.substring(10).trim();
                } else if (line.startsWith("Email:")) {
                    email = line.substring(6).trim();
                } else if (line.startsWith("Message:")) {
                    messageText = line.substring(8).trim();
                } else if (line.startsWith("----")) {
    %>
    <tr>
        <td><%= propertyId %></td>
        <td><%= userName %></td>
        <td><%= email %></td>
        <td><%= messageText %></td>
        <td>Pending</td>
        <td>
            <form action="ReplyInquiryServlet" method="post">
                <input type="hidden" name="propertyId" value="<%= propertyId %>">
                <input type="hidden" name="userName" value="<%= userName %>">
                <input type="hidden" name="email" value="<%= email %>">
                <textarea name="reply" placeholder="Enter reply..." required></textarea><br>
                <button type="submit" class="send-btn">Send</button>
            </form>
        </td>
    </tr>
    <%
            }
        }
        reader.close();
    } else {
    %>
    <tr><td colspan="6" style="text-align:center;">No inquiries found.</td></tr>
    <%
        }
    %>
</table>

<a href="seller-dashboard" class="back-btn">Back to Dashboard</a> <!-- Link to dashboard -->

</body>
</html>
