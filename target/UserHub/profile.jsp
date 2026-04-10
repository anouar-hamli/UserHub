<%@ page import="com.userhub.User" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    User loggedUser = (User) session.getAttribute("loggedUser");
    if(loggedUser == null) response.sendRedirect("login");
%>
<!DOCTYPE html>
<html>
<head>
    <title>My Profile</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
    <nav class="navbar navbar-dark bg-dark">
        <div class="container"><a class="navbar-brand" href="dashboard">UserHubPro</a></div>
    </nav>
    <div class="container mt-4" style="max-width: 600px;">
        <div class="card">
            <div class="card-header bg-primary text-white">Edit Profile</div>
            <div class="card-body text-center">
                <% if(loggedUser.getProfileImage() != null) { %>
                    <img src="assets/images/<%= loggedUser.getProfileImage() %>" width="120" height="120" class="rounded-circle mb-3">
                <% } else { %>
                    <img src="https://via.placeholder.com/120" class="rounded-circle mb-3">
                <% } %>
                <form action="profile" method="post" enctype="multipart/form-data">
                    <div class="mb-3">
                        <label>Full Name</label>
                        <input type="text" name="name" class="form-control" value="<%= loggedUser.getName() %>" required>
                    </div>
                    <div class="mb-3">
                        <label>Email</label>
                        <input type="email" name="email" class="form-control" value="<%= loggedUser.getEmail() %>" required>
                    </div>
                    <div class="mb-3">
                        <label>Profile Image</label>
                        <input type="file" name="profileImage" class="form-control" accept="image/*">
                    </div>
                    <button type="submit" class="btn btn-success">Update Profile</button>
                    <a href="dashboard" class="btn btn-secondary">Back</a>
                </form>
            </div>
        </div>
    </div>
</body>
</html>