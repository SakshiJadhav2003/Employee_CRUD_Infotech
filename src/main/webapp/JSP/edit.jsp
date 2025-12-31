<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit Page</title>
<style>
    body {
        margin: 0;
        padding: 0;
        font-family: Arial, sans-serif;
        background: linear-gradient(135deg, #43cea2, #185a9d);
        height: 100vh;
        display: flex;
        justify-content: center;
        align-items: center;
    }

    form {
        background: white;
        padding: 30px 40px;
        border-radius: 12px;
        width: 380px;
        box-shadow: 0 10px 25px rgba(0,0,0,0.2);
    }

    h2 {
    
        text-align: center;
        margin-bottom: 25px;
        font-size: 28px;
        background: linear-gradient(135deg, #43cea2, #185a9d);
        -webkit-background-clip: text;
        -webkit-text-fill-color: transparent;
    }

    input[type="text"] {
        width: 100%;
        padding: 10px;
        margin-top: 5px;
        border-radius: 6px;
        border: 1px solid #ccc;
        font-size: 14px;
    }

    input[type="text"]:focus {
        outline: none;
        border-color: #185a9d;
        box-shadow: 0 0 5px rgba(24, 90, 157, 0.5);
    }

    input[type="submit"] {
        width: 100%;
        padding: 12px;
        margin-top: 20px;
        border: none;
        border-radius: 8px;
        background: linear-gradient(135deg, #43cea2, #185a9d);
        color: white;
        font-size: 16px;
        font-weight: bold;
        cursor: pointer;
    }

    input[type="submit"]:hover {
        opacity: 0.9;
    }
    
    .btn {
    display: block;
    width: 94%;
    padding: 12px;
    margin-top: 12px;
    text-align: center;
    text-decoration: none;
    border-radius: 8px;
    background: linear-gradient(135deg, #43cea2, #185a9d);
    color: white;
    font-size: 16px;
    font-weight: bold;
    cursor: pointer;
    transition: 0.3s;
}

.btn:hover {
    opacity: 0.9;
    transform: translateY(-1px);
}
    
    
</style>
</head>
<body>
<form action="update" method="post">
<h2>Edit Employee</h2>

    <input type="hidden" name="id" value="${emp.id}" />

    Name: <input type="text" name="name" value="${emp.name}" /><br><br>
    Email: <input type="text" name="email" value="${emp.email}" /><br><br>
    Contact: <input type="text" name="contact" value="${emp.contact}" /><br><br>
    Department: <input type="text" name="department" value="${emp.department}" /><br><br>

    <input type="submit" value="Update Employee" />
     <a href="viewEmployee" class="btn">Back</a>
</form>

</body>
</html>