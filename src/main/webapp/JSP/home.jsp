<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Welcome | Dashboard</title>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap" rel="stylesheet">
    <style>
        body {
            margin: 0;
            padding: 0;
            background: linear-gradient(135deg, #7A30D6, #B54CF3);
            font-family: 'Poppins', sans-serif;
            display: flex;
            align-items: center;
            justify-content: center;
            height: 100vh;
            color: white;
        }

        .dashboard-container {
            text-align: center;
            background: rgba(255, 255, 255, 0.1);
            padding: 60px;
            border-radius: 16px;
            box-shadow: 0 8px 24px rgba(0,0,0,0.2);
        }

        .dashboard-container h1 {
            font-size: 36px;
            margin-bottom: 20px;
        }

        .dashboard-container p {
            font-size: 18px;
            margin-bottom: 40px;
        }

        .btn {
            display: inline-block;
            background: white;
            color: #7A30D6;
            padding: 12px 30px;
            margin: 10px;
            border-radius: 8px;
            text-decoration: none;
            font-weight: bold;
            transition: 0.3s ease;
            font-size: 16px;
        }

        .btn:hover {
            background: #f0e6ff;
            transform: scale(1.05);
        }
    </style>
<body>
<div class="dashboard-container">
        <h1>Welcome to Our Application</h1>
        <p>Start your journey by logging in or registering a new account.</p>
        <a href="login" class="btn">Admin Login</a>
        <a href="register" class="btn">Register</a>
        <a href="studentlogin" class="btn">Student Login</a>
        <a href="registeradmin" class="btn">Admin Registration</a>
    </div>
</body>
</html>