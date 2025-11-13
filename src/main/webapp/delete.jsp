<%@ page import="uz.pdp.jakarta_ee_jsp.db.DB" %><%--
  Created by IntelliJ IDEA.
  User: salohiddinyunusov
  Date: 13/11/25
  Time: 2:29 PM
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Delete user</title>
    <link rel="stylesheet" href="css/delete.css">
</head>
<body>
<div class="user-table-container">
    <h2>All Users</h2>
    <table class="user-table">
        <thead>
        <tr>
            <th>ID</th>
            <th>First Name</th>
            <th>Last Name</th>
            <th>Email</th>
            <th>Action</th>
        </tr>
        </thead>
        <tbody>
        <%
            for (uz.pdp.jakarta_ee_jsp.entity.User user : DB.users) {
        %>
        <tr>
            <td><%= user.getId() %></td>
            <td><%= user.getFirstName() %></td>
            <td><%= user.getLastName() %></td>
            <td><%= user.getEmail() %></td>
            <td>
                <form action="delete" method="post" onsubmit="return confirm('Are you sure you want to delete this user?');">
                    <input type="hidden" name="id" value="<%= user.getId() %>">
                    <button type="submit" class="delete-btn">
                        <i class="fas fa-trash-alt"></i> Delete
                    </button>
                </form>
            </td>
        </tr>
        <%
            }
        %>
        </tbody>
    </table>

</div>

</body>
</html>
