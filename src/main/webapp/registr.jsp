<%--
  Created by IntelliJ IDEA.
  User: salohiddinyunusov
  Date: 13/11/25
  Time: 9:05 AM
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Registr Page</title>
    <link rel="stylesheet" href="css/registr.css">
</head>
<body>
<div class="container">
    <div class="left-panel">
        <h2>Join Our Community</h2>
        <p>Create an account to access exclusive features and personalized content.</p>
        <ul class="features">
            <li><i class="fas fa-check-circle"></i> Access to premium content</li>
            <li><i class="fas fa-check-circle"></i> Save your preferences</li>
            <li><i class="fas fa-check-circle"></i> Connect with other users</li>
            <li><i class="fas fa-check-circle"></i> Get personalized recommendations</li>
        </ul>
    </div>

    <div class="right-panel">
        <h1>Create Account</h1>
        <form id="registration-form" action="/registr" method="post">
            <div class="name-group">
                <div class="form-group">
                    <label for="firstName">First Name</label>
                    <input type="text" id="firstName" name="firstName" required>
                    <div class="error" id="firstNameError">Please enter your first name</div>
                </div>
                <div class="form-group">
                    <label for="lastName">Last Name</label>
                    <input type="text" id="lastName" name="lastName" required>
                    <div class="error" id="lastNameError">Please enter your last name</div>
                </div>
            </div>

            <div class="form-group">
                <label for="username">Username</label>
                <input type="text" id="username" name="username" required>
                <div class="error" id="usernameError">Please enter a username</div>
            </div>

            <div class="form-group">
                <label for="email">Email</label>
                <input type="email" id="email" name="email" required>
                <div class="error" id="emailError">Please enter a valid email address</div>
            </div>

            <div class="form-group">
                <label for="password">Password</label>
                <input type="password" id="password" name="password" required>
                <div class="password-requirements">Must be at least 8 characters with a mix of letters and numbers</div>
                <div class="error" id="passwordError">Password must be at least 8 characters with letters and numbers</div>
            </div>

            <div class="form-group">
                <label for="repassword">Confirm Password</label>
                <input type="password" id="repassword" name="repassword" required>
                <div class="error" id="repasswordError">Passwords do not match</div>
            </div>

            <button type="submit" class="submit-btn">Create Account</button>

            <div class="social-login">
                <div class="social-btn facebook">
                    <i class="fab fa-facebook-f"></i>
                </div>
                <div class="social-btn google">
                    <i class="fab fa-google"></i>
                </div>
                <div class="social-btn twitter">
                    <i class="fab fa-twitter"></i>
                </div>
            </div>

            <div class="login-link">
                Already have an account? <a href="login.jsp">Log in</a>
            </div>
        </form>
    </div>
</div>

<%--<script>--%>
<%--    document.getElementById('registration-form').addEventListener('submit', function(e) {--%>
<%--        e.preventDefault();--%>

<%--        // Reset errors--%>
<%--        document.querySelectorAll('.error').forEach(error => {--%>
<%--            error.style.display = 'none';--%>
<%--        });--%>

<%--        let isValid = true;--%>

<%--        // Validate first name--%>
<%--        const firstName = document.getElementById('firstName').value.trim();--%>
<%--        if (firstName === '') {--%>
<%--            document.getElementById('firstNameError').style.display = 'block';--%>
<%--            isValid = false;--%>
<%--        }--%>

<%--        // Validate last name--%>
<%--        const lastName = document.getElementById('lastName').value.trim();--%>
<%--        if (lastName === '') {--%>
<%--            document.getElementById('lastNameError').style.display = 'block';--%>
<%--            isValid = false;--%>
<%--        }--%>

<%--        // Validate username--%>
<%--        const username = document.getElementById('username').value.trim();--%>
<%--        if (username === '') {--%>
<%--            document.getElementById('usernameError').style.display = 'block';--%>
<%--            isValid = false;--%>
<%--        }--%>

<%--        // Validate email--%>
<%--        const email = document.getElementById('email').value.trim();--%>
<%--        const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;--%>
<%--        if (!emailRegex.test(email)) {--%>
<%--            document.getElementById('emailError').style.display = 'block';--%>
<%--            isValid = false;--%>
<%--        }--%>

<%--        // Validate password--%>
<%--        const password = document.getElementById('password').value;--%>
<%--        const passwordRegex = /^(?=.*[A-Za-z])(?=.*\d)[A-Za-z\d]{8,}$/;--%>
<%--        if (!passwordRegex.test(password)) {--%>
<%--            document.getElementById('passwordError').style.display = 'block';--%>
<%--            isValid = false;--%>
<%--        }--%>

<%--        // Validate confirm password--%>
<%--        const confirmPassword = document.getElementById('repassword').value;--%>
<%--        if (password !== confirmPassword) {--%>
<%--            document.getElementById('repasswordError').style.display = 'block';--%>
<%--            isValid = false;--%>
<%--        }--%>

<%--        if (isValid) {--%>
<%--            alert('Account created successfully!');--%>
<%--            // In a real application, you would submit the form to a server here--%>
<%--            // this.submit();--%>
<%--        }--%>
<%--    });--%>

<%--    // Add hover effects to social buttons--%>
<%--    document.querySelectorAll('.social-btn').forEach(btn => {--%>
<%--        btn.addEventListener('mouseenter', function() {--%>
<%--            this.style.transform = 'translateY(-3px)';--%>
<%--        });--%>

<%--        btn.addEventListener('mouseleave', function() {--%>
<%--            this.style.transform = 'translateY(0)';--%>
<%--        });--%>
<%--    });--%>
<%--</script>--%>
</body>
</html>
