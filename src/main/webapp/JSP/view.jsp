<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>View Page</title>
<style>
/* Page background */
body {
     margin: 0;
        padding: 0;
        font-family: Arial, sans-serif;
        background: #f5f7fa;
}

/* Main card */
.container {
    background: #ffffff;
    padding: 35px 40px;
    border-radius: 12px;
    width: 90%;
    max-width: 1100px;
    box-shadow: 0 8px 20px rgba(0,0,0,0.15);
}

/* Success heading */
h1 {
    margin: 0 0 25px 0;
    font-size: 28px;
    font-weight: 600;
    text-align: center;
    background: linear-gradient(135deg, #43cea2, #185a9d);
    -webkit-background-clip: text;
    -webkit-text-fill-color: transparent;
}

/* Table */
table {
    width: 100%;
    border-collapse: collapse;
    background: #ffffff;
    
}

/* Header */
th {
    background: #185a9d;
    color: #ffffff;
    padding: 14px;
    font-size: 15px;
    text-transform: uppercase;
}

/* Cells */
td {
    padding: 12px;
    text-align: center;
    border-bottom: 1px solid #e0e0e0;
    font-size: 14px;
}

/* Row hover */
tr:hover {
    background-color: #f1f6ff;
}

/* Radio */
input[type="radio"] {
    transform: scale(1.2);
}

/* Buttons */
button {
    padding: 7px 14px;
    font-size: 13px;
    font-weight: 600;
    border: none;
    border-radius: 6px;
    cursor: pointer;
    transition: 0.3s;
}

/* Edit button */
.edit-btn {
    background-color: #ffc107;
    color: #000;
}

/* Delete button */
.delete-btn {
    background-color: #dc3545;
    color: #fff;
}

button:hover {
    opacity: 0.85;
}

.top-bar {
    width: 100%;
    display: flex;
    justify-content: flex-end; /* pushes button to right */
   /* padding: 15px 30px;*/
}

</style>

<script type="text/javascript">
function deleteData(){
	alert("deleteData() method calling");
	document.fn.action="delete";
    document.fn.method="post";
    document.fn.submit();
}

function editData(){
	alert("editData() method calling");
    document.fn.action="edit";
    document.fn.method="post";
    document.fn.submit();
}
</script>
</head>

<body>
<div class="top-bar">
<a href="/"><button>Back</button></a>
</div>
<h1>Registration Success</h1>

<form name="fn">
<table border="2px">
<tr>
<th>Select</th>
<th>ID</th>
<th>Name</th>
<th>Email</th>
<th>Contact</th>
<th>Department</th>
<th colspan="2">Action</th>
</tr>

<c:forEach items="${data}" var="epdata">
<tr>
<td>
<input type="radio" name="id" value="${epdata.id}" required>
</td>
<td>${epdata.id}</td>
<td>${epdata.name}</td>
<td>${epdata.email}</td>
<td>${epdata.contact}</td>
<td>${epdata.department}</td>

<td>
<button type="button" onclick="editData()">EDIT</button>
</td>

<td>
<button type="button" onclick="deleteData()">DELETE</button>
</td>
</tr>
</c:forEach>

</table>

</form>

</body>
</html>
