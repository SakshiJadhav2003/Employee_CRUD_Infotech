<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>



<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>loginsuccess page</title>
<script type="text/javascript">
function deleteData(){
	alert("deleteData() method calling");
	document.fn.action="delete";
	document.fn.submit();
}
function editData(){
	alert("editData() method calling");
	document.fn.action="edit";
	document.fn.submit();
	
}
</script>
</head>
<body>
<h1>Login Successful</h1>
<form name="fn">
<table border="2px">
<tr>
<th>Select</th>
<th>Roll No</th>
<th>Name</th>
<th>Email</th>
<th>Contact</th>
<th>Marks</th>
<th>Username</th>
<th colspan="2">Action</th>
</tr>
<c:forEach items="${data}" var="st">
<tr>
<td><input type="radio" name="rollno" value="${st.rollno}"></td>
<td>${st.rollno}</td>
<td>${st.sname}</td>
<td>${st.email}</td>
<td>${st.contact}</td>
<td>${st.marks}</td>
<td>${st.username}</td>
<td><button onclick="editData()">EDIT</button></td>
<td><button onclick="deleteData()">DELETE</button></td>
</tr>
</c:forEach>
</table>
</form>
</body>
</html>