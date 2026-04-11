<%@ page import="java.util.List, com.userhub.User" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%
    if (!"admin".equals(session.getAttribute("role"))) {
        response.sendRedirect("dashboard");
        return;
    }

    List<User> users = (List<User>) request.getAttribute("users");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Users - UserHubPro</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css" rel="stylesheet">

<style>

body{
    font-family: 'Inter', sans-serif;
    background: #f6f7fb;
}

/* HEADER */
.header{
    background: white;
    padding: 18px 25px;
    border-radius: 16px;
    box-shadow: 0 10px 30px rgba(0,0,0,0.05);
    display:flex;
    justify-content:space-between;
    align-items:center;
    margin-bottom:25px;
}

.title{
    font-size:22px;
    font-weight:700;
    color:#111;
}

/* BUTTONS */
.btn-soft{
    border-radius:12px;
    padding:8px 14px;
    font-weight:500;
}

/* CARD */
.card-box{
    background:white;
    border-radius:16px;
    box-shadow:0 10px 30px rgba(0,0,0,0.05);
    padding:20px;
}

/* TABLE */
.table thead{
    background:#f1f3f9;
    color:#555;
    font-size:13px;
}

.table tbody tr:hover{
    background:#f9fafc;
}

/* USER */
.avatar{
    width:40px;
    height:40px;
    border-radius:50%;
}

/* BADGES */
.badge-role{
    padding:6px 10px;
    border-radius:10px;
    font-size:12px;
}

.admin{
    background:#e0d4ff;
    color:#6f42c1;
}

.user{
    background:#d1f7e7;
    color:#198754;
}

/* ACTIONS */
.action-btn{
    border:none;
    padding:6px 10px;
    border-radius:10px;
    font-size:13px;
    margin-right:5px;
    transition:0.2s;
}

.action-btn:hover{
    transform:scale(1.05);
}

.edit{
    background:#fff3cd;
    color:#856404;
}

.delete{
    background:#f8d7da;
    color:#842029;
}

/* ANIMATION */
.fade-in{
    animation:fadeIn .6s ease;
}

@keyframes fadeIn{
    from{opacity:0; transform:translateY(10px);}
    to{opacity:1; transform:translateY(0);}
}

</style>
</head>

<body>

<div class="container mt-4 fade-in">

    <!-- HEADER -->
    <div class="header">

        <div>
            <div class="title">👥 Users Management</div>
            <small class="text-muted">Admin dashboard / user list</small>
        </div>

        <div class="d-flex gap-2">

            <!-- CREATE USER BUTTON -->
            <a href="create-user.jsp" class="btn btn-success btn-soft">
                <i class="fas fa-user-plus me-1"></i> Create User
            </a>

            <a href="dashboard" class="btn btn-outline-secondary btn-soft">
                Dashboard
            </a>

            <a href="logout" class="btn btn-danger btn-soft">
                Logout
            </a>

        </div>

    </div>

    <!-- TABLE -->
    <div class="card-box">

        <table class="table align-middle">

            <thead>
                <tr>
                    <th>ID</th>
                    <th>User</th>
                    <th>Email</th>
                    <th>Role</th>
                    <th>Profile</th>
                    <th>Actions</th>
                </tr>
            </thead>

            <tbody>

            <%
                if (users != null) {
                    for (User u : users) {
            %>

            <tr>

                <td>#<%= u.getId() %></td>

                <td>
                    <strong><%= u.getName() %></strong>
                </td>

                <td class="text-muted"><%= u.getEmail() %></td>

                <td>
                    <% if("admin".equals(u.getRole())) { %>
                        <span class="badge-role admin">Admin</span>
                    <% } else { %>
                        <span class="badge-role user">User</span>
                    <% } %>
                </td>

                <td>
                    <%
                        if (u.getProfileImage() != null && !u.getProfileImage().isEmpty()) {
                    %>
                        <img src="assets/images/<%= u.getProfileImage() %>" class="avatar">
                    <%
                        } else {
                    %>
                        <i class="fas fa-user-circle fa-2x text-muted"></i>
                    <%
                        }
                    %>
                </td>

                <td>
                    <a href="edit-user?id=<%= u.getId() %>" class="action-btn edit">
                        <i class="fas fa-pen"></i>
                    </a>

                    <a href="delete-user?id=<%= u.getId() %>"
                       class="action-btn delete"
                       onclick="return confirm('Delete user?')">
                        <i class="fas fa-trash"></i>
                    </a>
                </td>

            </tr>

            <%
                    }
                }
            %>

            </tbody>

        </table>

    </div>

</div>

</body>
</html>