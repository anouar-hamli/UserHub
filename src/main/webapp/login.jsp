<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Login - UserHubPro</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css" rel="stylesheet">

<style>
@import url('https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap');

:root{
    --primary:#6f42c1;
    --primary-dark:#4f2d91;
}

*{
    transition: all .3s ease;
}

body{
    font-family:'Inter',sans-serif;
    overflow:hidden;
    height:100vh;
    background: linear-gradient(135deg,#0f0c29,#302b63,#24243e);
}

/* LEFT SIDE */
.left-panel{
    flex:1;
    height:100vh;
    position:relative;
    overflow:hidden;
    background: linear-gradient(rgba(111,66,193,0.75), rgba(15,12,41,0.85));
}

.left-panel::before{
    content:'';
    position:absolute;
    inset:0;
    background:url('https://images.unsplash.com/photo-1550751827-4bd374c3f58b?auto=format&fit=crop&w=1920&q=80') center/cover no-repeat;
    filter:brightness(0.7) contrast(1.2);
    animation: zoom 20s ease-in-out infinite;
}

@keyframes zoom{
    0%,100%{transform:scale(1.05);}
    50%{transform:scale(1.1);}
}

.overlay-content{
    position:absolute;
    bottom:60px;
    left:60px;
    color:white;
    max-width:380px;
}

/* RIGHT PANEL */
.right-panel{
    flex:1;
    height:100vh;
    display:flex;
    align-items:center;
    justify-content:center;
    background: rgba(255,255,255,0.05);
    backdrop-filter: blur(20px);
}

.glass-card{
    width:100%;
    max-width:430px;
    background: rgba(255,255,255,0.08);
    border:1px solid rgba(255,255,255,0.15);
    backdrop-filter: blur(25px);
    border-radius:24px;
    padding:2.5rem;
    box-shadow:0 25px 60px rgba(0,0,0,0.5);
    animation: slide 1s ease;
}

@keyframes slide{
    from{opacity:0; transform:translateX(100px);}
    to{opacity:1; transform:translateX(0);}
}

.brand-header .logo{
    width:70px;
    height:70px;
    background: linear-gradient(135deg,var(--primary),#20c997);
    border-radius:18px;
    display:flex;
    align-items:center;
    justify-content:center;
    color:white;
    font-size:1.8rem;
    margin:auto;
    box-shadow:0 10px 30px rgba(111,66,193,0.5);
}

.form-control{
    border-radius:14px;
    border:none;
    background: rgba(255,255,255,0.1);
    color:white;
}

.form-control::placeholder{
    color:rgba(255,255,255,0.6);
}

.form-control:focus{
    box-shadow:0 0 15px rgba(111,66,193,0.6);
    background: rgba(255,255,255,0.15);
}

.btn-login{
    background: linear-gradient(135deg,var(--primary),var(--primary-dark));
    border:none;
    border-radius:14px;
    padding:12px;
    font-weight:600;
}

.btn-login:hover{
    transform:translateY(-3px);
    box-shadow:0 15px 30px rgba(111,66,193,0.4);
}

.link-register{
    color:#bfa3ff;
}

.link-register:hover{
    color:white;
}

label{
    color:white;
}

.text-muted{
    color:rgba(255,255,255,0.6)!important;
}

</style>
</head>

<body>

<div class="main-container d-flex">

    <!-- LEFT -->
    <div class="left-panel d-none d-lg-block">
        <div class="overlay-content">
            <h1>Welcome Back</h1>
            <p>Secure access to your UserHubPro dashboard with next-gen authentication system.</p>
        </div>
    </div>

    <!-- RIGHT -->
    <div class="right-panel">

        <div class="glass-card">

            <div class="brand-header text-center mb-4">
                <div class="logo">
                    <i class="fas fa-user-shield"></i>
                </div>
                <h3 class="mt-3 text-white">UserHubPro</h3>
                <p class="text-muted">Login to your account</p>
            </div>

            <% if(request.getParameter("registered") != null) { %>
                <div class="alert alert-success">Account created successfully!</div>
            <% } %>

            <% if(request.getAttribute("error") != null) { %>
                <div class="alert alert-danger"><%= request.getAttribute("error") %></div>
            <% } %>

            <form action="login" method="post">

                <div class="mb-3">
                    <label>Email</label>
                    <input type="email" name="email" class="form-control" required>
                </div>

                <div class="mb-3">
                    <label>Password</label>
                    <input type="password" name="password" class="form-control" required>
                </div>

                <button class="btn btn-login w-100 text-white">
                    Sign In
                </button>

            </form>

            <p class="text-center mt-3 text-white">
                No account? <a href="register" class="link-register">Create one</a>
            </p>

        </div>

    </div>

</div>

</body>
</html>	