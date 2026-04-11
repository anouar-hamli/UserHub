<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="com.userhub.User" %>

<%
    User loggedUser = (User) session.getAttribute("loggedUser");
    if (loggedUser == null) {
        response.sendRedirect("login");
        return;
    }

    int totalUsers = (int) request.getAttribute("totalUsers");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>UserHubPro - Dashboard</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css" rel="stylesheet">

<style>

body{
    font-family: 'Inter', sans-serif;
    background:#f6f7fb;
}

/* SIDEBAR */
.sidebar{
    width:250px;
    height:100vh;
    position:fixed;
    left:0;
    top:0;
    background:white;
    border-right:1px solid #eee;
    padding:20px;
}

.brand{
    font-weight:700;
    font-size:20px;
    margin-bottom:25px;
    color:#111;
}

.nav-link{
    display:block;
    padding:10px 12px;
    margin-bottom:8px;
    border-radius:12px;
    color:#555;
    text-decoration:none;
    transition:0.2s;
}

.nav-link:hover{
    background:#f1f3f9;
    color:#111;
    transform:translateX(3px);
}

/* MAIN */
.main{
    margin-left:250px;
    padding:25px;
}

/* HEADER */
.header{
    background:white;
    padding:18px;
    border-radius:16px;
    box-shadow:0 10px 25px rgba(0,0,0,0.05);
    display:flex;
    justify-content:space-between;
    align-items:center;
    margin-bottom:25px;
}

.title{
    font-size:22px;
    font-weight:700;
}

.user-box{
    display:flex;
    align-items:center;
    gap:10px;
}

.avatar{
    width:42px;
    height:42px;
    border-radius:50%;
    background:#e9ecef;
    display:flex;
    align-items:center;
    justify-content:center;
    font-weight:700;
}

/* CARDS */
.card-box{
    background:white;
    border-radius:16px;
    padding:20px;
    box-shadow:0 10px 25px rgba(0,0,0,0.05);
    transition:0.2s;
}

.card-box:hover{
    transform:translateY(-5px);
}

.icon{
    font-size:22px;
    color:#6f42c1;
}

/* QUICK ACTIONS (NEW PROFESSIONAL STYLE) */
.action-card{
    background:white;
    border-radius:16px;
    padding:20px;
    text-align:center;
    box-shadow:0 8px 20px rgba(0,0,0,0.05);
    transition:0.25s;
    border:1px solid #eee;
    height:100%;
}

.action-card:hover{
    transform:translateY(-6px);
    box-shadow:0 15px 30px rgba(0,0,0,0.08);
    border-color:#ddd;
}

.action-icon{
    font-size:26px;
    color:#6f42c1;
    margin-bottom:10px;
}

/* BUTTON */
.btn-logout{
    background:#dc3545;
    border:none;
    border-radius:12px;
    padding:10px;
    color:white;
    width:100%;
}

.btn-logout:hover{
    transform:scale(1.03);
}

/* PROFILE ICON */
.profile-icon{
    cursor:pointer;
    margin-left:8px;
    color:#555;
}
.profile-icon:hover{
    color:#000;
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

<!-- SIDEBAR -->
<div class="sidebar">

    <div class="brand">UserHubPro</div>

    <a href="dashboard" class="nav-link">
        <i class="fas fa-home me-2"></i> Dashboard
    </a>

    <a href="users" class="nav-link">
        <i class="fas fa-users me-2"></i> Users
    </a>

    <div class="mt-4">
        <a href="logout" class="btn btn-logout">
            <i class="fas fa-sign-out-alt me-2"></i> Logout
        </a>
    </div>

</div>

<!-- MAIN -->
<div class="main fade-in">

<!-- HEADER -->
<div class="header">

    <div>
        <div class="title">Dashboard</div>
        <small class="text-muted">
            Welcome back, <%= loggedUser.getName() %>
        </small>
    </div>

    <div class="user-box">

        <!-- CLICKABLE AVATAR ONLY -->
        <a href="#" data-bs-toggle="modal" data-bs-target="#profileModal" class="avatar-link">
            <div class="avatar">
                <i class="fas fa-user"></i>
            </div>
        </a>

        <div>
            <small class="text-muted"><%= loggedUser.getRole() %></small>
        </div>

    </div>

</div>
<!-- STATS -->
<div class="row g-4">

    <div class="col-md-4">
        <div class="card-box">
            <div class="icon"><i class="fas fa-users"></i></div>
            <h3 class="mt-2"><%= totalUsers %></h3>
            <p class="text-muted">Total Users</p>
        </div>
    </div>

    <div class="col-md-4">
        <div class="card-box">
            <div class="icon"><i class="fas fa-shield-alt"></i></div>
            <h3 class="mt-2">Secure</h3>
            <p class="text-muted">System Status</p>
        </div>
    </div>

    <div class="col-md-4">
        <div class="card-box">
            <div class="icon"><i class="fas fa-chart-line"></i></div>
            <h3 class="mt-2">Active</h3>
            <p class="text-muted">Performance</p>
        </div>
    </div>

</div>

<!-- QUICK ACTIONS -->
<div class="row mt-4">

    <div class="col-12">

        <div class="card-box">

            <h5 class="mb-3">⚡ Quick Actions</h5>
            <p class="text-muted">Shortcuts to manage system faster</p>

            <div class="row g-3">

                <div class="col-md-3">
                    <a href="users" class="text-decoration-none text-dark">
                        <div class="action-card">
                            <div class="action-icon"><i class="fas fa-users"></i></div>
                            <div>View Users</div>
                        </div>
                    </a>
                </div>

                <div class="col-md-3">
                    <a href="create-user.jsp" class="text-decoration-none text-dark">
                        <div class="action-card">
                            <div class="action-icon"><i class="fas fa-user-plus"></i></div>
                            <div>Add User</div>
                        </div>
                    </a>
                </div>

                <div class="col-md-3">
                    <a href="export-users" class="text-decoration-none text-dark">
                        <div class="action-card">
                            <div class="action-icon"><i class="fas fa-file-export"></i></div>
                            <div>Export Data</div>
                        </div>
                    </a>
                </div>

                <div class="col-md-3">
                    <a href="dashboard" class="text-decoration-none text-dark">
                        <div class="action-card">
                            <div class="action-icon"><i class="fas fa-sync"></i></div>
                            <div>Refresh</div>
                        </div>
                    </a>
                </div>

            </div>

        </div>

    </div>

</div>

</div>

<!-- PROFILE MODAL -->
<div class="modal fade" id="profileModal" tabindex="-1">
  <div class="modal-dialog modal-dialog-centered">
    <div class="modal-content">

      <div class="modal-header">
        <h5 class="modal-title">My Profile</h5>
        <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
      </div>

      <div class="modal-body text-center">

        <form action="profile" method="post" enctype="multipart/form-data">

            <input type="text" name="name"
                   class="form-control mb-2"
                   value="<%= loggedUser.getName() %>" required>

            <input type="email" name="email"
                   class="form-control mb-2"
                   value="<%= loggedUser.getEmail() %>" required>

            <input type="file" name="profileImage"
                   class="form-control mb-3">

            <button type="submit" class="btn btn-primary w-100">
                Update Profile
            </button>

        </form>

      </div>

    </div>
  </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>