<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit page</title>
<style>
  * {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
            font-family: 'Poppins', sans-serif;
        }

        body {
            height: 100vh;
            background-color: #7A30D6; /* Purple */
            display: flex;
            justify-content: center;
            align-items: center;
        }

        .container {
            display: flex;
            width: 800px;
            height: 600px;
            background: white;
            box-shadow: 0 0 15px rgba(0, 0, 0, 0.2);
            border-radius: 8px;
            overflow: hidden;
        }

        .form-section {
            flex: 1;
            padding: 40px;
            display: flex;
            flex-direction: column;
            justify-content: center;
        }

        .form-section h2 {
            margin-bottom: 20px;
            color: #333;
            border-bottom: 2px solid #7A30D6;
            display: inline-block;
        }

        .form-section input {
            border: none;
            border-bottom: 2px solid #7A30D6;
            margin-bottom: 20px;
            padding: 10px 5px;
            font-size: 16px;
            outline: none;
            width: 100%;
        }

        .form-section a {
            color: #7A30D6;
            text-decoration: none;
            font-size: 14px;
            margin-bottom: 20px;
        }

        .form-section button {
            background-color: #7A30D6;
            color: white;
            border: none;
            padding: 12px;
            border-radius: 8px;
            font-size: 16px;
            cursor: pointer;
        }

        .form-section p {
            margin-top: 20px;
            font-size: 14px;
        }

        .form-section p a {
            color: #7A30D6;
            text-decoration: none;
            font-weight: 500;
        }

        .image-section {
            flex: 1;
            background: url('https://images.unsplash.com/photo-1519389950473-47ba0277781c') no-repeat center center;
            background-size: cover;
            position: relative;
        }

        .image-section::after {
            content: "";
            position: absolute;
            background: rgba(122, 48, 214, 0.6);
            top: 0;
            left: 0;
            right: 0;
            bottom: 0;
        }

        .image-text {
            position: absolute;
            color: white;
            z-index: 1;
            bottom: 50px;
            left: 30px;
        }

        .image-text h1 {
            font-size: 24px;
            font-weight: 600;
        }

        .image-text p {
            font-size: 16px;
        }

    </style>
</head>
<body>
<h2>Update Data</h2>
<div class="container">
        <div class="form-section">
            <h2>Register</h2>
            <form action="update">
                <input type="number" placeholder="RollNo" name="rollno"  value=${st.rollno} required>
                <input type="text" placeholder="Full Name" name="sname" value=${st.sname} required>
                <input type="email" placeholder="Email" name="email" value=${st.email} required>
                <input type="number" placeholder="Contact" name="contact"value=${st.contact} required>
                <input type="number" placeholder="Marks" name="marks" value=${st.marks} required>
                <input type="text" placeholder="Username" name="username" value=${st.username} required>
                <input type="password" placeholder="Password" name="password" value=${st.password} required>
                
                <button type="submit">Update</button>
            </form>
</body>
</html>