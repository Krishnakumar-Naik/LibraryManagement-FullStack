
<%@ page import="java.util.ArrayList" %>
<%@ page import="com.library.dto.Book" %>
<%@ page import="java.util.List" %>

<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" %>

<%
    List<Book> list = new ArrayList<>();

    if(request.getAttribute("list") != null) {
        list = (List<Book>) request.getAttribute("list");
    }
%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">
<title>Manage Books | Royal Library</title>

<link rel="stylesheet" href="css/managebooks.css">

</head>

<body>

<div class="container">

    <div class="page-header">

        <div class="heading">
            <h1>Manage Books</h1>
            <p>Explore, organize and maintain your library collection.</p>
        </div>

        <a href="addbook.jsp" class="add-btn">
            + Add New Book
        </a>

    </div>

    <% if(request.getAttribute("success") != null) { %>

        <div class="message success">
            <%= request.getAttribute("success") %>
        </div>

    <% } %>

    <% if(request.getAttribute("fail") != null) { %>

        <div class="message fail">
            <%= request.getAttribute("fail") %>
        </div>

    <% } %>

    <div class="catalogue">

        <div class="toolbar">

            <div class="catalogue-title">
                <h2>📚 Book Catalogue</h2>
                <p><%= list.size() %> book records found</p>
            </div>

            <form action="search" method="get" class="search-form">

                <input type="search"
                       name="name"
                       placeholder="Search book by title..."
                       value="<%= request.getParameter("name") != null
                           ? request.getParameter("name") : "" %>">

                <input type="submit"
                       value="Search"
                       class="search-btn">

            </form>

        </div>

        <% if(!list.isEmpty()) { %>

        <div class="table-wrapper">

            <table>

                <thead>
                    <tr>
                        <th>Book ID</th>
                        <th>Book Title</th>
                        <th>Author</th>
                        <th>Category</th>
                        <th>ISBN</th>
                        <th>Total Copies</th>
                        <th>Available Copies</th>
                        <th>Status</th>
                        <th>Actions</th>
                    </tr>
                </thead>

                <tbody id="bookTableBody">

                    <% for(Book b : list) { %>

                    <tr>

                        <td><%= b.getBookId() %></td>

                        <td><%= b.getTitle() %></td>

                        <td><%= b.getAuthor() %></td>

                        <td><%= b.getCategory() %></td>

                        <td><%= b.getIsbn() %></td>

                        <td><%= b.getTotalCopies() %></td>

                        <td><%= b.getAvailableCopies() %></td>

                        <td>

                            <% if(b.getAvailableCopies() == 0) { %>

                                <span class="status status-out">
                                    Out of Stock
                                </span>

                            <% } else if(b.getAvailableCopies() <= 2) { %>

                                <span class="status status-limited">
                                    Limited Copies
                                </span>

                            <% } else { %>

                                <span class="status status-available">
                                    Available
                                </span>

                            <% } %>

                        </td>

                        <td>

                            <a class="action update-btn"
                               href="update?id=<%= b.getBookId() %>">
                                Update
                            </a>

                            <a class="action remove-btn"
                               href="delete?isbn=<%= b.getIsbn() %>"
                               onclick="return confirm('Are you sure you want to remove this book?');">
                                Remove
                            </a>

                        </td>

                    </tr>

                    <% } %>

                </tbody>

            </table>

        </div>

        <div class="pagination">

            <div class="pagination-info" id="paginationInfo"></div>

            <div class="pagination-controls">

                <button type="button" id="prevBtn">
                    Previous
                </button>

                <span class="page-number" id="pageNumber"></span>

                <button type="button" id="nextBtn">
                    Next
                </button>

            </div>

        </div>

        <% } else { %>

            <div class="empty-state">

                <div class="book-icon">📖</div>

                <h3>No Books Found</h3>

                <p>
                    Your catalogue is currently empty.
                    Add a new book to get started.
                </p>

            </div>

        <% } %>

    </div>

</div>

<script>

const rows = Array.from(
    document.querySelectorAll("#bookTableBody tr")
);

const rowsPerPage = 8;

let currentPage = 1;

const totalPages = Math.ceil(rows.length / rowsPerPage);

const prevBtn = document.getElementById("prevBtn");
const nextBtn = document.getElementById("nextBtn");
const pageNumber = document.getElementById("pageNumber");
const paginationInfo = document.getElementById("paginationInfo");

function displayPage() {

    const start = (currentPage - 1) * rowsPerPage;
    const end = Math.min(start + rowsPerPage, rows.length);

    rows.forEach((row, index) => {

        if(index >= start && index < end) {
            row.style.display = "";
        } else {
            row.style.display = "none";
        }

    });

    prevBtn.disabled = currentPage === 1;
    nextBtn.disabled = currentPage === totalPages;

    pageNumber.textContent =
        "Page " + currentPage + " of " + totalPages;

    paginationInfo.textContent =
        "Showing " + (start + 1) + " - " + end +
        " of " + rows.length + " books";

}

prevBtn.addEventListener("click", function() {

    if(currentPage > 1) {
        currentPage--;
        displayPage();
    }

});

nextBtn.addEventListener("click", function() {

    if(currentPage < totalPages) {
        currentPage++;
        displayPage();
    }

});

if(rows.length > 0) {
    displayPage();
}

</script>

</body>
</html>
