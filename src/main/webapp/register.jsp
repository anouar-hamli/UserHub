<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>UserHubPro - Register</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>
        body {
            margin: 0;
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            overflow: hidden;
            background: linear-gradient(-45deg, #0d6efd, #6f42c1, #20c997, #0dcaf0);
            background-size: 400% 400%;
            animation: gradientMove 10s ease infinite;
            font-family: Arial, sans-serif;
        }

        @keyframes gradientMove {
            0% { background-position: 0% 50%; }
            50% { background-position: 100% 50%; }
            100% { background-position: 0% 50%; }
        }

        /* floating shapes */
        .blob {
            position: absolute;
            width: 300px;
            height: 300px;
            background: rgba(255,255,255,0.15);
            border-radius: 50%;
            filter: blur(40px);
            animation: float 8s infinite ease-in-out;
        }

        .blob1 { top: -50px; left: -50px; }
        .blob2 { bottom: -80px; right: -60px; animation-delay: 2s; }

        @keyframes float {
            0% { transform: translateY(0px); }
            50% { transform: translateY(40px); }
            100% { transform: translateY(0px); }
        }

        /* glass card */
        .glass {
            width: 100%;
            max-width: 420px;
            padding: 35px;
            border-radius: 20px;
            background: rgba(255,255,255,0.15);
            backdrop-filter: blur(15px);
            box-shadow: 0 20px 50px rgba(0,0,0,0.2);
            animation: fadeIn 1s ease;
            z-index: 10;
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(30px); }
            to { opacity: 1; transform: translateY(0); }
        }

        .title {
            font-weight: bold;
            color: white;
            text-align: center;
            margin-bottom: 5px;
        }

        .subtitle {
            color: rgba(255,255,255,0.8);
            text-align: center;
            margin-bottom: 25px;
            font-size: 14px;
        }

        label {
            color: white;
            font-size: 14px;
        }

        .form-control {
            border-radius: 12px;
            border: none;
            padding: 12px;
        }

        .form-control:focus {
            box-shadow: 0 0 12px rgba(255,255,255,0.4);
        }

        .btn-custom {
            background: white;
            color: #0d6efd;
            font-weight: bold;
            border-radius: 12px;
            padding: 12px;
            transition: 0.3s;
        }

        .btn-custom:hover {
            transform: scale(1.05);
            box-shadow: 0 10px 25px rgba(0,0,0,0.2);
        }

        .link {
            color: white;
            text-align: center;
            display: block;
            margin-top: 15px;
        }

        .alert {
            border-radius: 12px;
        }
    </style>
</head>

<body>

<!-- animated background shapes -->
<div class="blob blob1"></div>
<div class="blob blob2"></div>

<div class="glass">

    <h2 class="title">UserHubPro</h2>
    <p class="subtitle">Create your account</p>

    <% if(request.getAttribute("error") != null) { %>
        <div class="alert alert-danger"><%= request.getAttribute("error") %></div>
    <% } %>

    <form action="register" method="post">

        <div class="mb-3">
            <label>Full Name</label>
            <input type="text" name="name" class="form-control" required>
        </div>

        <div class="mb-3">
            <label>Email</label>
            <input type="email" name="email" class="form-control" required>
        </div>

        <div class="mb-3">
            <label>Password</label>
            <input type="password" name="password" class="form-control" required>
        </div>

        <button type="submit" class="btn btn-custom w-100">
            Create Account
        </button>
    </form>

    <a href="login" class="link">Already have an account? Login</a>

</div>

</body>
</html>