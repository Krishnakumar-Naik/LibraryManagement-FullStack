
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
<link rel="stylesheet" type="text/css" href="css/notify.css">

</head>

<body>

<div class="container">

    <div class="page-header">

        <div class="heading">
            <h1>Manage Books</h1>
            <p>Explore, organize and maintain your library collection.</p>
        </div>

        <div class="header-actions">

        

        <button type="button" class="add-btn" id="openAddModal">
            + Add New Book
        </button>
        <a href="dashboard.jsp" class="back-btn">
            ← Dashboard
        </a>

    </div>

    </div>
    
    
<div class="notification-container">

    <% if(request.getAttribute("success") != null) { %>
        <div class="notification success">
            <span class="notification-message">
                <%=request.getAttribute("success")%>
            </span>
            <button class="notification-close" onclick="this.parentElement.remove()">&times;</button>
        </div>
    <% } %>

    <% if(request.getAttribute("fail") != null) { %>
        <div class="notification fail">
            <span class="notification-message">
                <%=request.getAttribute("fail")%>
            </span>
            <button class="notification-close" onclick="this.parentElement.remove()">&times;</button>
        </div>
    <% } %>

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
    

    <%-- <% if(request.getAttribute("success") != null) { %>

        <div class="message success">
            <%= request.getAttribute("success") %>
        </div>

    <% } %>

    <% if(request.getAttribute("fail") != null) { %>

        <div class="message fail">
            <%= request.getAttribute("fail") %>
        </div>

    <% } %> --%>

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


<!-- ---------------------------------------------------------------------------------------------------------------------------------------------------- -->

<div class="modal-overlay" id="addBookModal">

    <div class="modal-card">

        <div class="modal-header">

            <div>
                <h2>Add New Book</h2>
                <p>Enter the details to add a book to your collection.</p>
            </div>

            <button type="button" class="close-modal" id="closeAddModal">
                &times;
            </button>

        </div>

        <% if(request.getAttribute("fail") != null) { %>

            <div class="message fail">
                <%= request.getAttribute("fail") %>
            </div>

        <% } %>

        <form action="addbook" method="post" id="addBookForm">

            <div class="form-grid">

                <div class="form-group">
                    <label>Book Title</label>
                    <input type="text"
                           name="name"
                           placeholder="Enter book title"
                           required>
                </div>

                <div class="form-group">
                    <label>Author Name</label>
                    <input type="text"
                           name="author"
                           placeholder="Enter author name"
                           required>
                </div>

                <div class="form-group">
                    <label>Category</label>
                    <input type="text"
                           name="category"
                           placeholder="Enter category"
                           required>
                </div>

                <div class="form-group">
                    <label>ISBN</label>
                    <input type="text"
                           name="isbn"
                           placeholder="Enter book ISBN"
                           required>
                </div>

                <div class="form-group">
                    <label>Total Copies</label>
                    <input type="number"
                           name="totalcopies"
                           id="totalCopies"
                           placeholder="Enter total copies"
                           min="1"
                           required>
                </div>

                <div class="form-group">
                    <label>Available Copies</label>
                    <input type="number"
                           name="availablecopies"
                           id="availableCopies"
                           placeholder="Enter available copies"
                           min="0"
                           required>
                </div>

            </div>

            <div class="modal-actions">

                <button type="button"
                        class="cancel-btn"
                        id="cancelAddModal">
                    Cancel
                </button>

                <button type="submit" class="submit-btn">
                    + Add Book
                </button>

            </div>

        </form>

    </div>

</div>

<!-- ---------------------------------------------------------------------------------------------------------------------------------------------------- -->

<%
Book updateBook = (Book) session.getAttribute("Book");
%>

<% if(updateBook != null) { %>

<div class="modal-overlay" id="updateBookModal">

    <div class="modal-card">

        <div class="modal-header">

            <div>
                <h2>Update Book</h2>
                <p>Modify the details of your selected book.</p>
            </div>

                   
                   <a href="cancelupdate" class="close-modal" id="closeUpdateModal">&times;</a>

        </div>

        
<div class="notification-container">


    <% if(request.getAttribute("fail") != null) { %>
        <div class="notification fail">
            <span class="notification-message">
                <%=request.getAttribute("fail")%>
            </span>
            <button class="notification-close" onclick="this.parentElement.remove()">&times;</button>
        </div>
    <% } %>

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


        <form action="updatebook" method="post" id="updateBookForm">

            <div class="form-grid">

                <div class="form-group">
                    <label>Book Title</label>
                    <input type="text" name="title"
                           value="<%= updateBook.getTitle() %>" required>
                </div>

                <div class="form-group">
                    <label>Author Name</label>
                    <input type="text" name="Author"
                           value="<%= updateBook.getAuthor() %>" required>
                </div>

                <div class="form-group">
                    <label>Category</label>
                    <input type="text" name="Cat"
                           value="<%= updateBook.getCategory() %>" required>
                </div>

                <div class="form-group">
                    <label>ISBN</label>
                    <input type="text" name="Isbn"
                           value="<%= updateBook.getIsbn() %>" required>
                </div>

                <div class="form-group">
                    <label>Total Copies</label>
                    <input type="number" name="Tcop"
                           id="updateTotalCopies"
                           value="<%= updateBook.getTotalCopies() %>"
                           min="1" required>
                </div>

                <div class="form-group">
                    <label>Available Copies</label>
                    <input type="number" name="Acop"
                           id="updateAvailableCopies"
                           value="<%= updateBook.getAvailableCopies() %>"
                           min="0" required>
                </div>

            </div>

            <div class="modal-actions">

               
                <a href="cancelupdate" class="cancel-btn" id="cancelUpdateModal">Cancel</a>

                <button type="submit" class="submit-btn">
                    Save Changes
                </button>

            </div>

        </form>

    </div>

</div>

<% } %>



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

/*---------------------------------------------------------------------------------------------------------------------------------------------------- */

const addModal = document.getElementById("addBookModal");

const openModalBtn = document.getElementById("openAddModal");
const closeModalBtn = document.getElementById("closeAddModal");
const cancelModalBtn = document.getElementById("cancelAddModal");

function openAddModal() {
    addModal.classList.add("active");
    document.body.classList.add("modal-open");
}

function closeAddModal() {
    addModal.classList.remove("active");
    document.body.classList.remove("modal-open");
}

openModalBtn.addEventListener("click", openAddModal);

closeModalBtn.addEventListener("click", closeAddModal);

cancelModalBtn.addEventListener("click", closeAddModal);

addModal.addEventListener("click", function(event) {
    if(event.target === addModal) {
        closeAddModal();
    }
});

document.addEventListener("keydown", function(event) {
    if(event.key === "Escape") {
        closeAddModal();
    }
});

const addBookForm = document.getElementById("addBookForm");

addBookForm.addEventListener("submit", function(event) {

    const total = Number(document.getElementById("totalCopies").value);
    const available = Number(document.getElementById("availableCopies").value);

    if(available > total) {
        event.preventDefault();
        alert("Available copies cannot be greater than total copies.");
    }

});


<!-- ---------------------------------------------------------------------------------------------------------------------------------------------------- -->



const updateModal = document.getElementById("updateBookModal");

if(updateModal) {

    const closeUpdateBtn = document.getElementById("closeUpdateModal");
    const cancelUpdateBtn = document.getElementById("cancelUpdateModal");

    function closeUpdateModal() {
        updateModal.classList.remove("active");
        document.body.classList.remove("modal-open");
    }

    closeUpdateBtn.addEventListener("click", closeUpdateModal);

    cancelUpdateBtn.addEventListener("click", closeUpdateModal);

    updateModal.addEventListener("click", function(event) {
        if(event.target === updateModal) {
            closeUpdateModal();
        }
    });

    document.addEventListener("keydown", function(event) {
        if(event.key === "Escape") {
            closeUpdateModal();
        }
    });

    const updateForm = document.getElementById("updateBookForm");

    updateForm.addEventListener("submit", function(event) {

        const total = Number(document.getElementById("updateTotalCopies").value);
        const available = Number(document.getElementById("updateAvailableCopies").value);

        if(available > total) {
            event.preventDefault();
            alert("Available copies cannot be greater than total copies.");
        }

    });

    updateModal.classList.add("active");
    document.body.classList.add("modal-open");
}


</script>

</body>
</html>
