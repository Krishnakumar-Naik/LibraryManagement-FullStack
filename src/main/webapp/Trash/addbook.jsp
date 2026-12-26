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
<form action="addbook" method="post">
	<label>Book Title: </label>
	<input type="text" name = "name" placeholder="Enter Book Title"><br>
	<label>Author Name: </label>
	<input type="text" name = "author" placeholder="Enter Author Name"><br>
	<label>Category: </label>
	<input type="text" name = "category" placeholder="Enter Category"><br>
	<label>International Book Number(ISBN): </label>
	<input type="text" name = "isbn" placeholder="Enter Book ISBN"><br>
	<label>Total Copies: </label>
	<input type="number" name = "totalcopies" placeholder="Enter Total Copies"><br>
	<label>Available Copies: </label>
	<input type="number" name = "availablecopies" placeholder="Enter Available copies"><br>
	<input type="submit" value="Add Book">
</form>
</div>
</body>
</html>