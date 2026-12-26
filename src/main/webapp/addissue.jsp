<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<center><h1>Issue Book</h1></center>
<form action="addissue" method="post">
	<label>Book Id: </label>
	<input type="number" name="bookid" placeholder="Enter Book ID">
	<label>Member Id: </label>
	<input type="number" name="memberid" placeholder="Enter Member ID">
	<input type="submit" value="Issue Book">
</form>
</body>
</html>