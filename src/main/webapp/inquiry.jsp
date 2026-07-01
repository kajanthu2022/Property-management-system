<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
  String propertyId = request.getParameter("propertyId");
  String userEmail = (String) session.getAttribute("email");
  String userName = (String) session.getAttribute("firstName"); // Store this at login
%>
%>
<!DOCTYPE html>
<html>
<head>
  <title>Inquiry Form</title>
  <link rel="stylesheet" href="css/style.css">
  <style>
    body {
      background-color: #e8f5e9; /* light green background */
      font-family: Arial, sans-serif;
    }

    .inquiry-form-container {
      max-width: 600px;
      margin: 50px auto;
      background-color: #a5d6a7; /* green card */
      padding: 30px;
      border-radius: 10px;
      box-shadow: 0 0 10px rgba(0,128,0,0.3);
      color: #1b5e20; /* dark green text */
    }

    .inquiry-form-container h2 {
      text-align: center;
      margin-bottom: 20px;
      color: #2e7d32;
    }

    .inquiry-form-container label {
      font-weight: bold;
      color: #1b5e20;
    }

    .inquiry-form-container input,
    .inquiry-form-container textarea {
      width: 100%;
      padding: 10px;
      margin: 8px 0 16px;
      border-radius: 5px;
      border: 1px solid #66bb6a;
      background-color: #e8f5e9;
      color: #1b5e20;
    }

    .inquiry-form-container input[readonly] {
      background-color: #c8e6c9;
    }

    .inquiry-form-container textarea {
      resize: none;
    }

    .inquiry-form-container button {
      background-color: #388e3c;
      color: white;
      padding: 12px 20px;
      border: none;
      border-radius: 5px;
      cursor: pointer;
      font-weight: bold;
    }

    .inquiry-form-container button:hover {
      background-color: #2e7d32;
    }

    .back-link {
      display: block;
      margin-top: 20px;
      text-align: center;
      text-decoration: none;
      color: #2e7d32;
      font-weight: bold;
    }

    .back-link:hover {
      text-decoration: underline;
    }
  </style>
</head>
<body>

<div class="inquiry-form-container">
  <h2>Send Inquiry</h2>
  <form action="inquiry" method="post">

    <!-- Hidden fields -->
    <input type="hidden" name="propertyId" value="<%= propertyId %>">
    <input type="hidden" name="userEmail" value="<%= userEmail %>">
    <input type="hidden" name="userName" value="<%= userName %>">

    <!-- Display fields -->
    <label>Property ID:</label>
    <input type="text" value="<%= propertyId %>" readonly>

    <label>User Name:</label>
    <input type="text" value="<%= userName != null ? userName : "Unknown" %>" readonly>

    <label>Logged-in Email:</label>
    <input type="text" value="<%= userEmail != null ? userEmail : "Not Logged In" %>" readonly>

    <!-- Message Box -->
    <label for="message">Your Message:</label>
    <textarea name="message" id="message" rows="5" placeholder="Write your inquiry..." required></textarea>

    <button type="submit">📨 Submit Inquiry</button>
  </form>
  <a href="user-dashboard" class="back-link">← Back to Dashboard</a>
</div>

</body>
</html>