<%@ page import="com.userhub.User" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    if(!"admin".equals(session.getAttribute("role"))) response.sendRedirect("dashboard");
    User user = (User) request.getAttribute("editUser");
%>
<!DOCTYPE html>
<html>
<head>
    <title>Edit User</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
    <div class="container mt-5" style="max-width: 500px;">
        <div class="card">
            <div class="card-header bg-warning">Edit User</div>
            <div class="card-body">
                <form action="edit-user" method="post">
                    <input type="hidden" name="id" value="<%= user.getId() %>">
                    <div class="mb-3">
                        <label>Name</label>
                        <input type="text" name="name" class="form-control" value="<%= user.getName() %>" required>
                    </div>
                    <div class="mb-3">
                        <label>Email</label>
                        <input type="email" name="email" class="form-control" value="<%= user.getEmail() %>" required>
                    </div>
                    <div class="mb-3">
                        <label>Role</label>
                        <select name="role" class="form-control">
                            <option value="user" <%= user.getRole().equals("user") ? "selected" : "" %>>User</option>
                            <option value="admin" <%= user.getRole().equals("admin") ? "selected" : "" %>>Admin</option>
                        </select>
                    </div>
                    <button type="submit" class="btn btn-primary">Update</button>
                    <a href="users" class="btn btn-secondary">Cancel</a>
                </form>
            </div>
        </div>
    </div>
</body>
</html>