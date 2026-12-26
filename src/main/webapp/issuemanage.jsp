<%@page import="com.library.dto.Member"%>
<%@page import="com.library.dao.MemberDaoImp"%>
<%@page import="com.library.dao.MemberDao"%>
<%@page import="com.library.dto.Book"%>
<%@page import="com.library.dao.BookDaoImp"%>
<%@page import="com.library.dao.BookDao"%>
<%@page import="com.library.dto.Issue"%>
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
<%List<Issue> list = null; %>
<%if(request.getAttribute("list")!=null){ %>
<%list = (List)request.getAttribute("list");} %>
<%if(request.getAttribute("fail")!=null){ %>
<%=request.getAttribute("fail") %>
<%} %>
<%BookDao bd = new BookDaoImp();
  MemberDao md=new MemberDaoImp();
%>
<%Book b=null;
  Member m=null;
%>

<nav>
<a href="addissue.jsp">Issue Book</a>
<a href="dashboard.jsp">Dashboard</a>
</nav>

<form action="filter" method="post">
<select name = "selection" onchange="this.form.submit()">
<option>---choose---</option>
	<option value = "All">All</option>
	<option value = "ISSUED">ISSUED</option>
	<option value = "RETURNED">RETURNED</option>
</select>
</form>

 <table>

                <thead>
                    <tr>
                        <th>Issue ID</th>
                        <th>Book Id</th>
                        <th>Book Name</th>
                        <th>Member Id</th>
                        <th>Member Name</th>
                        <th>Issue Date</th>
                        <th>Due Date</th>
                        <th>Return date</th>
                        <th>Status</th>
                        <th>Action</th>
                    </tr>
                </thead>

                <tbody>

                    <%for(Issue i:list){ %>

                    <tr>
                        <td><%=i.getIssueId() %></td>
                        <td><%=i.getBookId() %></td>
                        <%b=bd.getBook(i.getBookId()); %>
                        <td><%=b.getTitle() %></td>
                        <td><%=i.getMemberId() %></td>
                        <%m=md.getMemberById(i.getMemberId()); %>
                        <td><%=m.getName() %></td>
                        <td><%=i.getIssueDate() %></td>
                        <td><%=i.getDueDate()%></td>
                        <td><%=i.getReturnDate()%></td>
                        <td><%=i.getStatus()%></td>
                        
                        <%if(i.getStatus().equals("RETURNED")) {%>
                        <td>Returned ✔️</td>
                        <%}else{ %>
                           <td> <a href="return?id=<%=i.getIssueId()%>">Mark As Return</a>
                        </td>
                        <%} %>
                        

                     
                    </tr>

                    <%} %>

                </tbody>

            </table>
</body>
</html>