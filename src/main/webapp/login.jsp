<%--
  Created by IntelliJ IDEA.
  User: salohiddinyunusov
  Date: 13/11/25
  Time: 10:08 AM
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login in</title>
  <link rel="stylesheet" href="css/login.css">
</head>
<body>
<body>
<div class="container">
  <div class="left-panel">
    <h2>Welcome Back!</h2>
    <p>Sign in to your account to continue your journey with us.</p>
    <ul class="features">
      <li><i class="fas fa-check-circle"></i> Access your personalized dashboard</li>
      <li><i class="fas fa-check-circle"></i> Continue where you left off</li>
      <li><i class="fas fa-check-circle"></i> Stay updated with new features</li>
    </ul>
  </div>

  <div class="right-panel">
    <h1>Sign In</h1>
    <form id="login-form" action="/login" method="post">
      <div class="form-group">
        <label for="email">Email</label>
        <div class="input-with-icon">
          <i class="fas fa-envelope"></i>
          <input type="email" id="email" name="email" placeholder="Enter your email" required>
        </div>
        <div class="error" id="emailError">Please enter a valid email address</div>
      </div>

      <div class="form-group">
        <label for="password">Password</label>
        <div class="input-with-icon">
          <i class="fas fa-lock"></i>
          <input type="password" id="password" name="password" placeholder="Enter your password" required>
        </div>
        <div class="error" id="passwordError">Please enter your password</div>
      </div>

      <div class="options">
        <div class="remember-me">
          <input type="checkbox" id="remember">
          <label for="remember">Remember me</label>
        </div>
        <a href="#" class="forgot-password">Forgot password?</a>
      </div>

      <button type="submit" class="submit-btn">Sign In</button>

      <div class="divider">
        <span>Or sign in with</span>
      </div>

      <div class="social-login">
        <button class="social-btn facebook">
          <i class="fab fa-facebook-f"></i>
        </button>
        <button class="social-btn google">
          <i class="fab fa-google"></i>
        </button>
        <button class="social-btn twitter">
          <i class="fab fa-twitter"></i>
        </button>
      </div>

      <div class="register-link">
        Don't have an account? <a href="registr.jsp">Create one</a>
      </div>
    </form>
  </div>
</div>

<%--<script>--%>
<%--  document.getElementById('login-form').addEventListener('submit', function(e) {--%>
<%--    e.preventDefault();--%>

<%--    // Reset errors--%>
<%--    document.querySelectorAll('.error').forEach(error => {--%>
<%--      error.style.display = 'none';--%>
<%--    });--%>

<%--    let isValid = true;--%>

<%--    // Validate email--%>
<%--    const email = document.getElementById('email').value.trim();--%>
<%--    const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;--%>
<%--    if (!emailRegex.test(email)) {--%>
<%--      document.getElementById('emailError').style.display = 'block';--%>
<%--      isValid = false;--%>
<%--    }--%>

<%--    // Validate password--%>
<%--    const password = document.getElementById('password').value;--%>
<%--    if (password === '') {--%>
<%--      document.getElementById('passwordError').style.display = 'block';--%>
<%--      isValid = false;--%>
<%--    }--%>

<%--    if (isValid) {--%>
<%--      // Show loading state--%>
<%--      const submitBtn = document.querySelector('.submit-btn');--%>
<%--      const originalText = submitBtn.textContent;--%>
<%--      submitBtn.textContent = 'Signing In...';--%>
<%--      submitBtn.disabled = true;--%>

<%--      // Simulate API call--%>
<%--      setTimeout(() => {--%>
<%--        alert('Login successful!');--%>
<%--        submitBtn.textContent = originalText;--%>
<%--        submitBtn.disabled = false;--%>

<%--        // In a real application, you would redirect to dashboard here--%>
<%--        // window.location.href = '/dashboard';--%>
<%--      }, 1500);--%>
<%--    }--%>
<%--  });--%>

<%--  // Add hover effects to social buttons--%>
<%--  document.querySelectorAll('.social-btn').forEach(btn => {--%>
<%--    btn.addEventListener('mouseenter', function() {--%>
<%--      this.style.transform = 'translateY(-3px)';--%>
<%--    });--%>

<%--    btn.addEventListener('mouseleave', function() {--%>
<%--      this.style.transform = 'translateY(0)';--%>
<%--    });--%>

<%--    // Add click handlers for social buttons--%>
<%--    btn.addEventListener('click', function() {--%>
<%--      const platform = this.classList.contains('facebook') ? 'Facebook' :--%>
<%--              this.classList.contains('google') ? 'Google' : 'Twitter';--%>
<%--      alert(`Sign in with ${platform} would be implemented here`);--%>
<%--    });--%>
<%--  });--%>

<%--  // Forgot password handler--%>
<%--  document.querySelector('.forgot-password').addEventListener('click', function(e) {--%>
<%--    e.preventDefault();--%>
<%--    const email = prompt('Please enter your email to reset your password:');--%>
<%--    if (email) {--%>
<%--      alert(`Password reset instructions would be sent to ${email}`);--%>
<%--    }--%>
<%--  });--%>
<%--</script>--%>
</body>
</body>
</html>
