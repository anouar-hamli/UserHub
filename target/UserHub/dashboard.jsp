<%@ page import="com.userhub.User, com.userhub.UserDAO" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%
    User loggedUser = (User) session.getAttribute("loggedUser");
    if(loggedUser == null) response.sendRedirect("login");
    UserDAO userDAO = new UserDAO();
    int totalUsers = userDAO.getTotalUserCount();
%>
<!DOCTYPE html>
<html>
<head>
    <title>Dashboard - UserHubPro</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
    <nav class="navbar navbar-expand-lg navbar-dark bg-dark">
        <div class="container">
            <a class="navbar-brand" href="#">UserHubPro</a>
            <div class="collapse navbar-collapse">
                <ul class="navbar-nav ms-auto">
                    <li class="nav-item"><a class="nav-link" href="dashboard">Dashboard</a></li>
                    <% if("admin".equals(session.getAttribute("role"))) { %>
                        <li class="nav-item"><a class="nav-link" href="users">Manage Users</a></li>
                    <% } %>
                    <li class="nav-item"><a class="nav-link" href="profile">My Profile</a></li>
                    <li class="nav-item"><a class="nav-link" href="logout">Logout</a></li>
                </ul>
            </div>
        </div>
    </nav>

    <div class="container mt-4">
        <div class="row">
            <div class="col-md-6 offset-md-3">
                <div class="card text-center">
                    <div class="card-header bg-info text-white">
                        <h4>Welcome, <%= loggedUser.getName() %>!</h4>
                    </div>
                    <div class="card-body">
                        <p><strong>Email:</strong> <%= loggedUser.getEmail() %></p>
                        <p><strong>Role:</strong> <%= loggedUser.getRole().toUpperCase() %></p>
                        <p><strong>Total Users in System:</strong> <%= totalUsers %></p>
                        <hr>
                        <a href="profile" class="btn btn-primary">Edit My Profile</a>
                    </div>
                </div>
            </div>
        </div>
    </div>
</body>
</html>