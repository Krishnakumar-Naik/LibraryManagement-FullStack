<%@page import="com.library.dto.Member"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<%Member m = (Member)session.getAttribute("member"); %>
<%if(request.getAttribute("fail")!=null) {%>
<%=request.getAttribute("fail") %>
<%} %>

<form action="updatemember" method="post">
	<label>Name: </label>
	<input type = "text" name = "name" value="<%=m.getName()%>"><br>
	<label>Email: </label>
	<input type = "email" name = "email" value="<%=m.getEmail()%>"><br>
	<label>Phone: </label>
	<input type = "tel" name = "phone" value="<%=m.getPhone()%>"><br>
	<label>Address: </label>
	<input type = "text" name = "address" value="<%=m.getAddress()%>"><br>
	<input type="submit" value="Update">
</form>
</body>
</html>