
<%@ page import="com.library.dto.Book" %>
<%@ page import="java.util.List" %>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Collection Books</title>
<link rel="stylesheet" href="css/listbooks.css">
</head>

<body>

<div class="page-container">

    <header class="page-header">

        <a href="explore.jsp" class="back-link">
            <i data-lucide="arrow-left"></i>
            Back to Collections
        </a>

        <div class="header-content">
            <span class="eyebrow">THE ROYAL LIBRARY</span>
            <h1>Collection Books</h1>
            <p>Explore the books available in this collection.</p>
        </div>

    </header>

    <section class="books-section">

        <div class="section-heading">
            <div>
                <span class="eyebrow">YOUR SELECTED COLLECTION</span>
                <h2>Available Books</h2>
            </div>
        </div>

        <%
        List<Book> list = (List<Book>)request.getAttribute("list");

        if(list != null && !list.isEmpty()) {
        %>

        <div class="table-container">

            <table class="books-table">

                <thead>
                    <tr>
                        <th>Book ID</th>
                        <th>Book Title</th>
                        <th>Author</th>
                        <th>Category</th>
                        <th>ISBN</th>
                        <th>Availability</th>
                    </tr>
                </thead>

                <tbody>

                    <% for(Book b : list) { %>

                    <tr>
                        <td class="book-id">#<%=b.getBookId()%></td>

                        <td class="book-title">
                            <%=b.getTitle()%>
                        </td>

                        <td><%=b.getAuthor()%></td>

                        <td>
                            <span class="category-badge">
                                <%=b.getCategory()%>
                            </span>
                        </td>

                        <td class="isbn"><%=b.getIsbn()%></td>

                        <td>
                            <% if(b.getAvailableCopies() > 0) { %>
                                <span class="status available">
                                    <span class="status-dot"></span>
                                    Available
                                </span>
                            <% } else { %>
                                <span class="status unavailable">
                                    <span class="status-dot"></span>
                                    Out of Stock
                                </span>
                            <% } %>
                        </td>
                    </tr>

                    <% } %>

                </tbody>

            </table>

        </div>

        <% } else { %>

        <div class="empty-state">
            <i data-lucide="book-open"></i>
            <h3>No Books Found</h3>
            <p>There are currently no books available in this collection.</p>
            <a href="explore.jsp" class="return-button">
                Explore Other Collections
            </a>
        </div>

        <% } %>

    </section>

</div>

<script src="https://unpkg.com/lucide@latest"></script>
<script>
    lucide.createIcons();
</script>

</body>
</html>
