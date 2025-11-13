<%@ page import="uz.pdp.jakarta_ee_jsp.db.DB" %>
<%@ page import="uz.pdp.jakarta_ee_jsp.entity.User" %>
<%@ page import="java.util.stream.Stream" %>
<%@ page import="java.util.Optional" %>
<%@ page import="java.util.List" %><%--
  Created by IntelliJ IDEA.
  User: salohiddinyunusov
  Date: 13/11/25
  Time: 10:35 AM
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Success</title>
    <link rel="stylesheet" href="css/success.css">
</head>
<body>
<div class="container">

    <%
        String email = request.getParameter("email");
        Optional<User> optionalUser = DB.users.stream().filter(user -> user.getEmail().equals(email)).findFirst();
        User user = new User();
        if (optionalUser.isPresent()){
            user = optionalUser.get();
        }
    %>

    <div class="header">
        <div class="success-icon">
            <i class="fas fa-check-circle"></i>
        </div>
        <h1>Login Successful!</h1>
        <p>Welcome back to your account</p>
    </div>

    <div class="content">
        <h2 style="color: #333; text-align: center; margin-bottom: 10px;">Your Profile Information</h2>
        <p style="text-align: center; color: #777; margin-bottom: 30px;">Here are your account details</p>

        <div class="user-info">
            <div class="info-card">
                <h3>First Name</h3>
                <p id="firstName"><%= user.getFirstName()%></p>
            </div>

            <div class="info-card">
                <h3>Last Name</h3>
                <p id="lastName"><%= user.getLastName()%></p>
            </div>

            <div class="info-card">
                <h3>Email Address</h3>
                <p id="email"><%= user.getEmail()%></p>
            </div>

            <div class="info-card">
                <h3>Password</h3>
                <div class="password-display">
                    <span id="password"><%= user.getPassword() %></span>
                    <button class="toggle-password" id="togglePassword">
                        <i class="fas fa-eye"></i>
                    </button>
                </div>
            </div>

            <div class="info-card">
                <h3>Registration date</h3>
                <p id="createdAt"> <%= user.getCreatedAt()%></p>
            </div>
        </div>

        <div class="stats">
            <div class="stat-card">
                <i class="fas fa-calendar-check"></i>
                <h3>128</h3>
                <p>Days Active</p>
            </div>

            <div class="stat-card">
                <i class="fas fa-tasks"></i>
                <h3>24</h3>
                <p>Completed Tasks</p>
            </div>

            <div class="stat-card">
                <i class="fas fa-award"></i>
                <h3>5</h3>
                <p>Achievements</p>
            </div>
        </div>

        <div class="actions">
            <button class="action-btn primary" onclick="window.location.href='users.jsp'">
                <i class="fas fa-user-edit"></i> Show All Users
            </button>
            <button class="action-btn secondary" onclick="window.location.href='delete.jsp'">
                <i class="fas fa-cog"></i> Delete User
            </button>
            <button class="action-btn secondary" onclick="window.location.href='update.jsp'">
                <i class="fas fa-sign-out-alt"></i> Update User
            </button>
        </div>
    </div>

    <div class="footer">
        <p>Last login: <span id="lastLogin"><%= user.getCreatedAt()%></span> | Account created: <span id="accountCreated"><%= user.getCreatedAt()%></span></p>
    </div>
</div>

<%--<script>--%>
<%--    // Toggle password visibility--%>
<%--    document.getElementById('togglePassword').addEventListener('click', function() {--%>
<%--        const passwordElement = document.getElementById('password');--%>
<%--        const icon = this.querySelector('i');--%>

<%--        if (passwordElement.textContent === '••••••••') {--%>
<%--            passwordElement.textContent = 'password123';--%>
<%--            icon.classList.remove('fa-eye');--%>
<%--            icon.classList.add('fa-eye-slash');--%>
<%--        } else {--%>
<%--            passwordElement.textContent = '••••••••';--%>
<%--            icon.classList.remove('fa-eye-slash');--%>
<%--            icon.classList.add('fa-eye');--%>
<%--        }--%>
<%--    });--%>

<%--    // Logout button handler--%>
<%--    document.getElementById('logoutBtn').addEventListener('click', function() {--%>
<%--        if (confirm('Are you sure you want to log out?')) {--%>
<%--            alert('You have been logged out successfully.');--%>
<%--            // In a real application, you would redirect to login page here--%>
<%--            // window.location.href = '/login';--%>
<%--        }--%>
<%--    });--%>

<%--    // Simulate loading user data (in a real app, this would come from an API)--%>
<%--    document.addEventListener('DOMContentLoaded', function() {--%>
<%--        // These values would typically come from your backend or session storage--%>
<%--        const userData = {--%>
<%--            firstName: 'John',--%>
<%--            lastName: 'Doe',--%>
<%--            email: 'john.doe@example.com',--%>
<%--            password: 'password123',--%>
<%--            lastLogin: 'Today at 14:30',--%>
<%--            accountCreated: 'January 15, 2023'--%>
<%--        };--%>

<%--        // Populate the user data--%>
<%--        document.getElementById('firstName').textContent = userData.firstName;--%>
<%--        document.getElementById('lastName').textContent = userData.lastName;--%>
<%--        document.getElementById('email').textContent = userData.email;--%>
<%--        document.getElementById('lastLogin').textContent = userData.lastLogin;--%>
<%--        document.getElementById('accountCreated').textContent = userData.accountCreated;--%>
<%--    });--%>

<%--    // Add hover effects to action buttons--%>
<%--    document.querySelectorAll('.action-btn').forEach(btn => {--%>
<%--        btn.addEventListener('mouseenter', function() {--%>
<%--            this.style.transform = 'translateY(-2px)';--%>
<%--        });--%>

<%--        btn.addEventListener('mouseleave', function() {--%>
<%--            this.style.transform = 'translateY(0)';--%>
<%--        });--%>
<%--    });--%>
<%--</script>--%>
</body>
</html>
