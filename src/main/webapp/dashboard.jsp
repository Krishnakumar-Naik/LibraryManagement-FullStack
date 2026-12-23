<%@page import="com.library.dao.IssueDaoImp"%>
<%@page import="com.library.dao.IssueDao"%>
<%@page import="com.library.dao.MemberDaoImp"%>
<%@page import="com.library.dao.MemberDao"%>
<%@page import="com.library.dao.BookDaoImp"%>
<%@page import="com.library.dao.BookDao"%>
<%@page import="com.library.dto.Book"%>
<%@page import="com.library.dto.Admin"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<%Book b = new Book(); %>
<%BookDao bd = new BookDaoImp(); %>
<%MemberDao md = new MemberDaoImp(); %>
<%IssueDao id = new IssueDaoImp(); %>


<%=session.getId() %>
<%Admin a = null;
if(session.getAttribute("admin")!=null){ %>
	<% a = (Admin)session.getAttribute("admin");
	
	out.println("Session ID: " + session.getId());
	out.println("<br>Is New Session: " + session.isNew());
	out.println("<br>Admin Exists: " + (a != null));
	out.println("<br>Request URI: " + request.getRequestURI());
	%>
<%} %>

<center><h1>Hello, <%=a.getName()%></h1></center>
<a href="viewprofile.jsp">View Profile</a>
<div id = "book-card">
	<p>Total Books: <%=bd.getTotalBookCount() %>
	<p>Total Available Copies: <%=bd.getTotalAvailableCopies() %><br>
	<a href="bookmanage.jsp">Book</a>
</div>

<div id = "member-card">
	<p>Total members: <%=md.getTotalMemberCount() %><br>
	<a href="membermanage.jsp">Member</a>
</div>

<div id = "issue-card">
	<p>Total Issued books: <%=id.getTotalIssueCount()%><br>
	<p>Total Returns: <%=id.getTotalReturnCount() %><br>
	<p>Currently Issued: <%=id.getCurrentlyIssueCount() %><br>
	<p>Overdue Issues: <%=id.getTotalDueCount() %><br>
	<a href="issuemanage.jsp">Issue & Return</a>
</div>


<div id="explore-card">
	<a href="explore.jsp">Explore Category</a>
</div>



<a href="logout">Logout</a>

</body>
</html>