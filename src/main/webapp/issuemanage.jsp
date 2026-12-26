
<%@ page import="com.library.dto.Member" %>
<%@ page import="com.library.dao.MemberDaoImp" %>
<%@ page import="com.library.dao.MemberDao" %>
<%@ page import="com.library.dto.Book" %>
<%@ page import="com.library.dao.BookDaoImp" %>
<%@ page import="com.library.dao.BookDao" %>
<%@ page import="com.library.dto.Issue" %>
<%@ page import="java.util.List" %>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Issue Management | Royal Library</title>
<link rel="stylesheet" href="css/issuemanage.css">
<link rel="stylesheet" href="css/notifications.css">
</head>
<body>

<%
List<Issue> list = null;
if(request.getAttribute("list") != null) {
    list = (List)request.getAttribute("list");
}

BookDao bd = new BookDaoImp();
MemberDao md = new MemberDaoImp();

Book b = null;
Member m = null;
%>

<div class="notification-container">
    <% if(request.getAttribute("success") != null) { %>
        <div class="notification success">
            <span class="notification-message"><%=request.getAttribute("success")%></span>
            <button class="notification-close" onclick="this.parentElement.remove()">&times;</button>
        </div>
    <% } %>

    <% if(request.getAttribute("fail") != null) { %>
        <div class="notification fail">
            <span class="notification-message"><%=request.getAttribute("fail")%></span>
            <button class="notification-close" onclick="this.parentElement.remove()">&times;</button>
        </div>
    <% } %>
</div>

<div class="container">

    <div class="page-header">
        <div class="heading">
            <h1>Issue Management</h1>
            <p>Keep track of issued books, due dates and returned records.</p>
        </div>

        <div class="header-actions">
            <a href="#addIssueModal" class="add-btn">+ Issue Book</a>
            <a href="dashboard.jsp" class="back-btn">← Dashboard</a>
        </div>
    </div>

    <div class="catalogue">

        <div class="toolbar">
            <div class="catalogue-title">
                <h2>Issue Records</h2>
                <p>Monitor and manage all library transactions.</p>
            </div>

            <%
String selectedFilter = (String)request.getAttribute("selectedFilter");
if(selectedFilter == null) {
    selectedFilter = request.getParameter("selection");
}
if(selectedFilter == null || selectedFilter.isEmpty()) {
    selectedFilter = "All";
}
%>

<form action="filter" method="post" class="filter-form">
    <label for="selection">Filter Records</label>
    <select name="selection" id="selection" onchange="this.form.submit()">
        <option value="All" <%=selectedFilter.equalsIgnoreCase("All") ? "selected" : ""%>>All Records</option>
        <option value="ISSUED" <%=selectedFilter.equalsIgnoreCase("ISSUED") ? "selected" : ""%>>Issued</option>
        <option value="RETURNED" <%=selectedFilter.equalsIgnoreCase("RETURNED") ? "selected" : ""%>>Returned</option>
    </select>
</form>
        </div>

        <div class="table-wrapper">
            <table>
                <thead>
                    <tr>
                        <th>Issue ID</th>
                        <th>Book ID</th>
                        <th>Book Name</th>
                        <th>Member ID</th>
                        <th>Member Name</th>
                        <th>Issue Date</th>
                        <th>Due Date</th>
                        <th>Return Date</th>
                        <th>Status</th>
                        <th>Action</th>
                    </tr>
                </thead>

                <tbody>
                    <% if(list != null && !list.isEmpty()) {
                        for(Issue i : list) {
                            b = bd.getBook(i.getBookId());
                            m = md.getMemberById(i.getMemberId());
                    %>
                    <tr>
                        <td><%=i.getIssueId()%></td>
                        <td><%=i.getBookId()%></td>
                        <td><%=b != null ? b.getTitle() : "Book not found"%></td>
                        <td><%=i.getMemberId()%></td>
                        <td><%=m != null ? m.getName() : "Member not found"%></td>
                        <td><%=i.getIssueDate()%></td>
                        <td><%=i.getDueDate()%></td>
                        <td><%=i.getReturnDate() != null ? i.getReturnDate() : "—"%></td>

                        <td>
                            <% if(i.getStatus().equals("RETURNED")) { %>
                                <span class="status status-returned">Returned</span>
                            <% } else { %>
                                <span class="status status-issued">Issued</span>
                            <% } %>
                        </td>

                        <td>
                            <% if(i.getStatus().equals("RETURNED")) { %>
                                <span class="returned-label">Returned ✔</span>
                            <% } else { %>
                                <a href="return?id=<%=i.getIssueId()%>&selection=<%=selectedFilter%>" class="return-btn">Mark as Return</a>
                            <% } %>
                        </td>
                    </tr>
                    <% } 
                    } else { %>
                    <tr>
                        <td colspan="10" class="empty-state">
                            <div class="empty-icon">📜</div>
                            <h3>No Issue Records Found</h3>
                            <p>There are currently no records to display.</p>
                        </td>
                    </tr>
                    <% } %>
                </tbody>
            </table>
        </div>

        <div class="table-footer">
            <span>Royal Library · Issue Register</span>
            <span>Manage your lending records with care.</span>
        </div>

    </div>
</div>

<script>
document.querySelectorAll('.notification').forEach(function(notification) {
    setTimeout(function() {
        notification.classList.add('hide');
        setTimeout(function() {
            notification.remove();
        }, 400);
    }, 4000);
});
</script>



<div class="modal-overlay" id="addIssueModal">
    <div class="modal-card">

        <div class="modal-header">
            <div>
                <h2>Issue a Book</h2>
                <p>Assign a book to a registered library member.</p>
            </div>
            <a href="#" class="close-modal">&times;</a>
        </div>

        <form action="addissue" method="post">

            <div class="form-group">
                <label for="bookid">Book ID</label>
                <input type="number" id="bookid" name="bookid"
                    placeholder="Enter Book ID" min="1" required>
            </div>

            <div class="form-group">
                <label for="memberid">Member ID</label>
                <input type="number" id="memberid" name="memberid"
                    placeholder="Enter Member ID" min="1" required>
            </div>

            <div class="modal-actions">
                <a href="#" class="cancel-btn">Cancel</a>
                <input type="submit" value="Issue Book" class="submit-btn">
            </div>

        </form>

    </div>
</div>



</body>
</html>
