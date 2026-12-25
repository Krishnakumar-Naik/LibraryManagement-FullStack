<%@page import="java.util.ArrayList"%>
<%@page import="com.library.dto.Book"%>
<%@page import="java.util.List"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<%if(request.getAttribute("success")!=null){ %>
<%=request.getAttribute("success") %>
<%} %>
<%if(request.getAttribute("fail")!=null){ %>
<%=request.getAttribute("fail") %>
<%} %>
<% List<Book> list = new ArrayList();%>
<%if(request.getAttribute("list")!=null){ %>
<%list = (List)request.getAttribute("list"); %>
<%} %>
<nav>
<a href="">View book</a>
<a href="addbook.jsp">Add book</a>
</nav>

<div id="search">
	<form action="search">
		<input type="search" name = "name" placeholder="Search book by title" ><input type="submit" value="search">
	</form>
</div>
<div id="viewBook">
	<table>
		<tr>
			<th>Book Id</th>
			<th>Book Title</th>
			<th>Book Author</th>
			<th>Book Category</th>
			<th>Book ISBN</th>
			<th>Total Copies</th>
			<th>Available Copies</th>
		</tr>
		<%for(Book b: list) {%>
		<tr>
		<td><%=b.getBookId() %></td>
		<td><%=b.getTitle() %></td>
		<td><%=b.getAuthor() %></td>
		<td><%=b.getCategory() %></td>
		<td><%=b.getIsbn() %></td>
		<td><%=b.getTotalCopies() %></td>
		<td><%=b.getAvailableCopies() %></td>
		<td><a href = "delete?isbn=<%=b.getIsbn()%>">Remove</a></td>
		<td><a href = "update?id=<%=b.getBookId()%> ">Update</a></td>
		</tr>
		<%} %>
	</table>
</div>

</body>
</html>