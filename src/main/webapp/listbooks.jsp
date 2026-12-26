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
<a href="explore.jsp">Back</a>
<%if(request.getAttribute("list")!=null) {%>
<%List<Book> list = (List)request.getAttribute("list"); %>
<table>
<thead>
<th>Book Id</th>
<th>Title</th>
<th>Author</th>
<th>Category</th>
<th>ISBN</th>
<th>Availability</th>
</thead>
<%for(Book b: list){ %>
<tr>
<td><%=b.getBookId() %></td>
<td><%=b.getTitle() %></td>
<td><%=b.getAuthor() %></td>
<td><%=b.getCategory() %></td>
<td><%=b.getIsbn() %></td>
<%if (b.getAvailableCopies()>0) {%>
<td>Available</td>
<%}else{ %>
<td>Out Of Stock</td>
<%} %>
</tr>
<%} %>
</table>
<%} %>
</body>
</html>