<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Registration Page</title>

<style>
body {
    margin: 0;
    height: 100vh;
    background: linear-gradient(135deg, #667eea, #764ba2);
    display: flex;
    justify-content: center;
    align-items: center;
    font-family: "Segoe UI", Arial, sans-serif;
}

.container {
    background: #ffffff;
    padding: 45px 55px;
    border-radius: 12px;
    width: 380px;
    box-shadow: 0 10px 25px rgba(0,0,0,0.25);
}

h1 {
    text-align: center;
    margin-bottom: 30px;
    font-weight: 600;
    background: linear-gradient(135deg, #43cea2, #185a9d);
    -webkit-background-clip: text;
    -webkit-text-fill-color: transparent;
}

input {
    width: 100%;
    padding: 12px;
    font-size: 15px;
    margin-bottom: 18px;
    border-radius: 6px;
    border: 1px solid #ccc;
    outline: none;
}

input:focus {
    border-color: #43cea2;
    box-shadow: 0 0 5px rgba(67,206,162,0.6);
}

button {
    width: 100%;
    padding: 12px;
    font-size: 17px;
    font-weight: 600;
    border: none;
    border-radius: 8px;
    cursor: pointer;
    color: #ffffff;
    background: linear-gradient(135deg, #43cea2, #185a9d);
    transition: 0.3s;
}

button:hover {
    transform: translateY(-2px);
    box-shadow: 0 6px 15px rgba(0,0,0,0.3);
}
</style>

</head>
<body>

<div class="container">
<form action="saveEmployee">

<h1>Register Employee</h1>

<input type="number" placeholder="ID" name="id" required>
<input type="text" placeholder="Name" name="name" required>
<input type="email" placeholder="Email" name="email" required>
<input type="number" placeholder="Contact" name="contact" required>
<input type="text" placeholder="Department" name="department" required>

<button type="submit">Submit</button><br><br>


</form>
<a href="/"><button>Back</button></a>
</div>

</body>
</html>

