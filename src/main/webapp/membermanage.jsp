<%@page import="com.library.dto.Member"%>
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
<%List<Member> list = (List)request.getAttribute("list"); %>

<nav>
<a href="">View Members</a>
<a href="addmember.jsp">Add Member</a>
</nav>

<div id="search">
	<form action="searchmember">
		<input type="search" name = "name" placeholder="Search book by title" ><input type="submit" value="search">
	</form>
</div>
<div id = "viewmembers">
<table>
<tr>
<th>Id</th>
<th>Name</th>
<th>Email</th>
<th>Phone</th>
<th>Adress</th>
<th>Registration Date</th>
<th>Actions</th>
</tr>
<%for(Member m:list){ %>

<tr>
<td><%=m.getMemberId() %></td>
<td><%=m.getName() %></td>
<td><%=m.getEmail() %></td>
<td><%=m.getPhone() %></td>
<td><%=m.getAddress() %></td>
<td><%=m.getDate() %></td>
<td><a href = "deletemember?id=<%=m.getMemberId()%>">Remove</a></td>
<td><a href = "updatemember?id=<%=m.getMemberId()%> ">Update</a></td>
</tr>
<%} %>
</table>
</div>
</body>
</html>