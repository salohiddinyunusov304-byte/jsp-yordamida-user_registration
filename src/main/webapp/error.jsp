<%@ page import="uz.pdp.jakarta_ee_jsp.entity.User" %>
<%@ page import="java.util.Optional" %>
<%@ page import="uz.pdp.jakarta_ee_jsp.db.DB" %>
<%@ page import="java.util.Date" %><%--
  Created by IntelliJ IDEA.
  User: salohiddinyunusov
  Date: 13/11/25
  Time: 10:41 AM
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Error Page</title>
  <link rel="stylesheet" href="css/error.css">
</head>
<body>
<div class="container">

  <%
    String email = request.getParameter("email");
    String password = request.getParameter("password");
  %>

  <div class="header">
    <div class="error-icon">
      <i class="fas fa-exclamation-triangle"></i>
    </div>
    <h1>Login Failed!</h1>
    <p>The email or password you entered is incorrect</p>
  </div>

  <div class="content">
    <div class="error-details">
      <h3>
        <i class="fas fa-bug"></i>
        Error Details
      </h3>
      <div class="error-info">
        <div class="error-field">
          <span class="field-name">Email Address:</span>
          <span class="field-value" id="errorEmail"><%= email%></span>
        </div>
        <div class="error-field">
          <span class="field-name">Password:</span>
          <span class="field-value" id="errorPassword"><%= password%></span>
        </div>
        <div class="error-field">
          <span class="field-name">Error Code:</span>
          <span class="field-value">ERR_AUTH_001</span>
        </div>
        <div class="error-field">
          <span class="field-name">Time:</span>
          <span class="field-value" id="errorTime"><%= new Date()%></span>
        </div>
      </div>
    </div>

    <div class="suggestions">
      <h3>
        <i class="fas fa-lightbulb"></i>
        Suggestions
      </h3>
      <ul>
        <li>
          <i class="fas fa-check"></i>
          Check if your email address is correct
        </li>
        <li>
          <i class="fas fa-check"></i>
          Make sure your password is entered correctly
        </li>
        <li>
          <i class="fas fa-check"></i>
          Try resetting your password if you've forgotten it
        </li>
        <li>
          <i class="fas fa-check"></i>
          Contact support if you continue having issues
        </li>
      </ul>
    </div>

    <div class="actions">
      <button class="action-btn primary" id="tryAgainBtn" onclick="window.location.href='login.jsp'">
        <i class="fas fa-redo"></i> Try again
      </button>
      <button class="action-btn secondary" id="forgotPasswordBtn">
        <i class="fas fa-key"></i>
        Forgot Password?
      </button>
      <button class="action-btn secondary" id="supportBtn">
        <i class="fas fa-headset"></i>
        Contact Support
      </button>
    </div>
  </div>

  <div class="footer">
    <p>Need help? <a href="#">Visit our help center</a> or <a href="#">contact customer support</a></p>
  </div>
</div>

<%--<script>--%>
<%--  // Set current time for error--%>
<%--  document.getElementById('errorTime').textContent = new Date().toLocaleString();--%>

<%--  // Try again button - redirect to login page--%>
<%--  document.getElementById('tryAgainBtn').addEventListener('click', function() {--%>
<%--    // Show loading state--%>
<%--    this.innerHTML = '<i class="fas fa-spinner fa-spin"></i> Redirecting...';--%>
<%--    this.disabled = true;--%>

<%--    // Simulate redirect--%>
<%--    setTimeout(() => {--%>
<%--      alert('Redirecting to login page...');--%>
<%--      // In a real application, you would redirect to login page--%>
<%--      // window.location.href = '/login';--%>
<%--    }, 1000);--%>
<%--  });--%>

<%--  // Forgot password button--%>
<%--  document.getElementById('forgotPasswordBtn').addEventListener('click', function() {--%>
<%--    const email = prompt('Please enter your email address to reset your password:');--%>
<%--    if (email) {--%>
<%--      alert(`Password reset instructions have been sent to ${email}`);--%>
<%--    }--%>
<%--  });--%>

<%--  // Support button--%>
<%--  document.getElementById('supportBtn').addEventListener('click', function() {--%>
<%--    alert('Our support team will contact you shortly. Please check your email.');--%>
<%--  });--%>

<%--  // Simulate error data (in a real app, this would come from your backend)--%>
<%--  document.addEventListener('DOMContentLoaded', function() {--%>
<%--    const errorData = {--%>
<%--      email: 'userexample.com', // Missing @ symbol--%>
<%--      password: 'wrongpass123'--%>
<%--    };--%>

<%--    document.getElementById('errorEmail').textContent = errorData.email;--%>
<%--  });--%>

<%--  // Add hover effects to buttons--%>
<%--  document.querySelectorAll('.action-btn').forEach(btn => {--%>
<%--    btn.addEventListener('mouseenter', function() {--%>
<%--      this.style.transform = 'translateY(-2px)';--%>
<%--    });--%>

<%--    btn.addEventListener('mouseleave', function() {--%>
<%--      this.style.transform = 'translateY(0)';--%>
<%--    });--%>
<%--  });--%>

<%--  // Add click effect to buttons--%>
<%--  document.querySelectorAll('.action-btn').forEach(btn => {--%>
<%--    btn.addEventListener('mousedown', function() {--%>
<%--      this.style.transform = 'translateY(0)';--%>
<%--    });--%>

<%--    btn.addEventListener('mouseup', function() {--%>
<%--      this.style.transform = 'translateY(-2px)';--%>
<%--    });--%>
<%--  });--%>
<%--</script>--%>
</body>
</html>
