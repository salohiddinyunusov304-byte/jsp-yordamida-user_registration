<%@ page import="uz.pdp.jakarta_ee_jsp.entity.User" %>
<%@ page import="uz.pdp.jakarta_ee_jsp.db.DB" %>
<%@ page import="java.util.List" %>
<%@ page import="java.text.SimpleDateFormat" %><%--
  Created by IntelliJ IDEA.
  User: salohiddinyunusov
  Date: 13/11/25
  Time: 12:32 PM
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Table Users</title>
  <link rel="stylesheet" href="css/users.css">
</head>
<body>
<div class="container">
  <%
    List<User> users = DB.users;
    int totalUsers = users.size();
    int activeUsers = 0;
    int newThisWeek = 0;

    // Calculate stats
    long weekAgo = System.currentTimeMillis() - (7 * 24 * 60 * 60 * 1000);
    for (User user : users) {
      // Simple logic for active users (you can modify based on your criteria)
      if (user.getFirstName() != null && !user.getFirstName().isEmpty()) {
        activeUsers++;
      }

      // Check if user created in the last week
      if (user.getCreatedAt() != null && user.getCreatedAt().getTime() > weekAgo) {
        newThisWeek++;
      }
    }
    int inactiveUsers = totalUsers - activeUsers;
  %>

  <div class="stats">
    <div class="stat-card">
      <i class="fas fa-users"></i>
      <h3 id="totalUsers"><%= totalUsers %></h3>
      <p>Total Users</p>
    </div>
    <div class="stat-card">
      <i class="fas fa-user-check"></i>
      <h3 id="activeUsers"><%= activeUsers %></h3>
      <p>Active Users</p>
    </div>
    <div class="stat-card">
      <i class="fas fa-user-clock"></i>
      <h3 id="inactiveUsers"><%= inactiveUsers %></h3>
      <p>Inactive Users</p>
    </div>
    <div class="stat-card">
      <i class="fas fa-calendar-day"></i>
      <h3 id="newThisWeek"><%= newThisWeek %></h3>
      <p>New This Week</p>
    </div>
  </div>

  <div class="header">
    <h1><i class="fas fa-users-cog"></i> User Management</h1>
    <div class="header-actions">
      <button class="btn btn-secondary" onclick="window.location.href='succusss.jsp'">
        <i class="fas fa-download"></i> Back
      </button>
      <button class="btn btn-primary" onclick="window.location.href='registr.jsp'">
        <i class="fas fa-plus"></i> Add New User
      </button>

    </div>
  </div>

  <div class="table-container">
    <table>
      <thead>
      <tr>
        <th>User <i class="fas fa-sort"></i></th>
        <th>Username <i class="fas fa-sort"></i></th>
        <th>Email <i class="fas fa-sort"></i></th>
        <th>Password <i class="fas fa-sort"></i></th>
        <th>Created At <i class="fas fa-sort"></i></th>
        <th>Status <i class="fas fa-sort"></i></th>
        <th>Actions</th>
      </tr>
      </thead>
      <tbody>
      <%
        SimpleDateFormat dateFormat = new SimpleDateFormat("yyyy-MM-dd HH:mm");
        for (User user : users) {
          String firstName = user.getFirstName() != null ? user.getFirstName() : "";
          String lastName = user.getLastName() != null ? user.getLastName() : "";
          String username = user.getUsername() != null ? user.getUsername() : "";
          String email = user.getEmail() != null ? user.getEmail() : "";
          String password = user.getPassword() != null ? user.getPassword() : "";
          String createdAt = user.getCreatedAt() != null ? dateFormat.format(user.getCreatedAt()) : "N/A";

          String avatarText = "";
          if (!firstName.isEmpty() && !lastName.isEmpty()) {
            avatarText = String.valueOf(firstName.charAt(0)) + String.valueOf(lastName.charAt(0));
          } else if (!firstName.isEmpty()) {
            avatarText = String.valueOf(firstName.charAt(0));
          } else if (!username.isEmpty()) {
            avatarText = String.valueOf(username.charAt(0));
          } else {
            avatarText = "U";
          }

          boolean isActive = user.getFirstName() != null && !user.getFirstName().isEmpty();
      %>
      <tr>
        <td>
          <div class="user-info">
            <div class="user-avatar"><%= avatarText %></div>
            <div class="user-details">
              <h4><%= firstName %> <%= lastName %></h4>
              <p>ID: <%= user.getId() != null ? user.getId().toString().substring(0, 8) : "N/A" %></p>
            </div>
          </div>
        </td>
        <td><%= username %></td>
        <td class="email-cell"><%= email %></td>
        <td class="password-cell" data-password="<%= password %>">••••••••</td>
        <td><%= createdAt %></td>
        <td>
                    <span class="status-badge <%= isActive ? "status-active" : "status-inactive" %>">
                        <%= isActive ? "Active" : "Inactive" %>
                    </span>
        </td>
        <td>
          <div class="actions">
            <button class="action-btn edit-btn" title="Edit" onclick="editUser('<%= user.getId() %>')">
              <i class="fas fa-edit"></i>
            </button>
            <button class="action-btn delete-btn" title="Delete" onclick="deleteUser('<%= user.getId() %>', '<%= firstName %> <%= lastName %>')">
              <i class="fas fa-trash"></i>
            </button>
          </div>
        </td>
      </tr>
      <%
        }
      %>
      </tbody>
    </table>
  </div>

  <div class="pagination">
    <button class="pagination-btn"><i class="fas fa-chevron-left"></i></button>
    <button class="pagination-btn active">1</button>
    <button class="pagination-btn">2</button>
    <button class="pagination-btn">3</button>
    <button class="pagination-btn"><i class="fas fa-chevron-right"></i></button>
  </div>
</div>

<script>
  document.querySelectorAll('th').forEach(header => {
    header.addEventListener('click', () => {
      const table = header.closest('table');
      const tbody = table.querySelector('tbody');
      const rows = Array.from(tbody.querySelectorAll('tr'));
      const columnIndex = Array.from(header.parentNode.children).indexOf(header);

      rows.sort((a, b) => {
        const aText = a.children[columnIndex].textContent.trim();
        const bText = b.children[columnIndex].textContent.trim();

        if (!isNaN(aText) && !isNaN(bText)) {
          return aText - bText;
        }

        return aText.localeCompare(bText);
      });


      rows.forEach(row => tbody.removeChild(row));


      rows.forEach(row => tbody.appendChild(row));
    });
  });

  // Password visibility toggle
  document.querySelectorAll('.password-cell').forEach(cell => {
    cell.addEventListener('click', function() {
      const actualPassword = this.getAttribute('data-password');
      if (this.textContent === '••••••••') {
        this.textContent = actualPassword;
        this.style.color = '#333';
      } else {
        this.textContent = '••••••••';
        this.style.color = '#777';
      }
    });
  });


  function editUser(userId) {
    alert('Edit user with ID: ' + userId);
    // Redirect to edit page or open modal
    // window.location.href = '/edit-user?id=' + userId;
  }

  function deleteUser(userId, userName) {
    if (confirm(`Are you sure you want to delete ${userName}?`)) {
      alert(`User ${userName} deleted successfully!`);
      // Send delete request to server
      // fetch('/delete-user?id=' + userId, {method: 'DELETE'})
      // .then(response => location.reload());
    }
  }

  function exportUsers() {
    alert('Exporting users data...');
    // Implement export functionality
  }

  function addNewUser() {
    alert('Redirecting to add new user page...');
    // window.location.href = '/add-user';
  }

  // Update total users count
  document.getElementById('totalUsers').textContent = <%= totalUsers %>;
</script>
</body>
</html>