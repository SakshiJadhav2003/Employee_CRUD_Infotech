<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Home Page</title>
<style>
    body {
    margin: 0;
    height: 100vh;
    background: linear-gradient(135deg, #667eea, #764ba2);
    display: flex;
    justify-content: center;
    align-items: center;
    font-family: Arial, sans-serif;
}

.container {
    background: #ffffff;
    padding: 50px 60px;
    border-radius: 12px;
    box-shadow: 0 10px 25px rgba(0,0,0,0.25);
    text-align: center;
}

h1 {
    
    color:white ;
     font-size: 25px;
    margin-bottom: 30px;
    background: linear-gradient(135deg, #43cea2, #185a9d);
    
}

button {
    width: 260px;
    padding: 14px;
    margin: 15px 0;
    font-size: 18px;
    border: none;
    border-radius: 8px;
    cursor: pointer;
    color: white;
    background: linear-gradient(135deg, #43cea2, #185a9d);
    transition: 0.3s;
}

button:hover {
    transform: translateY(-3px);
    box-shadow: 0 8px 20px rgba(0,0,0,0.3);
}

a {
    text-decoration: none;
}
    
</style>
</head>
<body>
<div class="container">
<h1>Home page</h1>
<a href="register"><button>Register Employee</button></a>
<a href="viewEmployee"><button>View Employee Details</button></a>
</div>
</body>
</html>