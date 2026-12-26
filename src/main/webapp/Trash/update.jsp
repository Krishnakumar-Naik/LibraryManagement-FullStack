<%@page import="com.library.dto.Book"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<style>

</style>
</head>
<body>
<%Book b=null; %>
<%if(session.getAttribute("Book")!=null){ %>
<% b=(Book)session.getAttribute("Book"); %>
<%} %>


<%if(request.getAttribute("Fail")!=null){ %>
<%=request.getAttribute("Fail") %>
<%} %>


<center>
<form action="updatebook" method="post">
<label>Title</label>
<input type="text" name="title" value="<%=b.getTitle() %>"><br>
<label>Author</label>
<input type="text" name="Author" value="<%=b.getAuthor() %>"><br>
<label>Category</label>
<input type="text" name="Cat" value="<%=b.getCategory() %>"><br>
<label>ISBN</label>
<input type="text" name="Isbn" value="<%=b.getIsbn() %>"><br>
<label>Total Copies</label>
<input type="text" name="Tcop" value="<%=b.getTotalCopies() %>"><br>
<label>Available Copies</label>
<input type="text" name="Acop" value="<%=b.getAvailableCopies() %>"><br>
<input type="submit" value="Update">



</form>
</center>

</body>
</html>