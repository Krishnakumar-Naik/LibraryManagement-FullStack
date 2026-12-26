<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<%if(request.getAttribute("fail")!=null){ %>
<%=request.getAttribute("fail") %>
<%} %>
<div id = "add">
<form action="addmember" method="post">
	<label>Member Name: </label>
	<input type="text" name = "name" placeholder="Enter Member Name"><br>
	<label>Email: </label>
	<input type="email" name = "email" placeholder="Enter Member Email"><br>
	<label>Phone: </label>
	<input type="tel" name = "phone" placeholder="Enter Phone Number"><br>
	<label>Address: </label>
	<input type="text" name = "address" placeholder="Enter Member Address"><br>
	<input type="submit" value="Add Member">
</form>
</div>
</body>
</html>