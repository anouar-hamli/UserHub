<%@ page import="com.userhub.User" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%
    if(!"admin".equals(session.getAttribute("role"))) response.sendRedirect("dashboard");
    User user = (User) request.getAttribute("editUser");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit User</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css" rel="stylesheet">

<style>

body{
    background: #f6f7fb;
    font-family: 'Inter', sans-serif;
}

.page-wrapper{
    min-height:100vh;
    display:flex;
    align-items:center;
    justify-content:center;
}

.card-box{
    width:100%;
    max-width:520px;
    background:white;
    border-radius:18px;
    box-shadow:0 10px 30px rgba(0,0,0,0.08);
    padding:25px;
    animation:fadeIn .5s ease;
}

@keyframes fadeIn{
    from{opacity:0; transform:translateY(10px);}
    to{opacity:1; transform:translateY(0);}
}

.header{
    text-align:center;
    margin-bottom:20px;
}

.header i{
    font-size:28px;
    color:#ffc107;
}

.form-control{
    border-radius:12px;
    padding:10px;
}

.btn-primary{
    border-radius:12px;
    padding:10px;
}

.btn-secondary{
    border-radius:12px;
    padding:10px;
}

</style>
</head>

<body>

<div class="page-wrapper">

    <div class="card-box">

        <div class="header">
            <i class="fas fa-user-pen"></i>
            <h4 class="mt-2">Edit User</h4>
            <small class="text-muted">Update user information</small>
        </div>

        <form action="edit-user" method="post">

            <input type="hidden" name="id" value="<%= user.getId() %>">

            <div class="mb-3">
                <label class="form-label">Name</label>
                <input type="text" name="name" class="form-control"
                       value="<%= user.getName() %>" required>
            </div>

            <div class="mb-3">
                <label class="form-label">Email</label>
                <input type="email" name="email" class="form-control"
                       value="<%= user.getEmail() %>" required>
            </div>

            <div class="mb-3">
                <label class="form-label">Role</label>
                <select name="role" class="form-control">
                    <option value="user" <%= user.getRole().equals("user") ? "selected" : "" %>>User</option>
                    <option value="admin" <%= user.getRole().equals("admin") ? "selected" : "" %>>Admin</option>
                </select>
            </div>

            <div class="d-flex gap-2">
                <button type="submit" class="btn btn-primary w-100">
                    Update User
                </button>

                <a href="users" class="btn btn-secondary w-100">
                    Cancel
                </a>
            </div>

        </form>

    </div>

</div>

</body>
</html>