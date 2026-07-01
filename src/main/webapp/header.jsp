
<link rel="stylesheet" href=".css/header.css">

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
  String sellerEmail = (String) session.getAttribute("email");
  if (sellerEmail == null) {
    response.sendRedirect("login.jsp");
    return;
  }
%>
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
<div class="top-bar">
  <link rel="stylesheet" href="css/header.css">

  <h2></h2>
  <div style="display: flex; align-items: center;">
    <div class="account-dropdown">
      <i class="fas fa-user-circle account-icon" onclick="toggleDropdown()"></i>
      <div id="accountMenu" class="dropdown-content">
        <a href="../../updateprofile.jsp">Update Profile</a>
        <form action="/delete-user" method="post" onsubmit="return confirm('Delete your account?');">
          <input type="hidden" name="email" value="<%= sellerEmail %>">
          <input type="hidden" name="role" value="seller">
          <input type="submit" value="Delete Profile" style="border:none; background:none; padding:0; font: inherit; cursor:pointer; color:#000;">
        </form>
      </div>
    </div>
    <div style="color:white; margin-left:15px;">Logged in as: <%= sellerEmail %></div>
    <form action="login.jsp" method="post" style="margin-left: 15px;">
      <input type="submit" value="Logout" class="logout-btn">
    </form>
  </div>
</div>
