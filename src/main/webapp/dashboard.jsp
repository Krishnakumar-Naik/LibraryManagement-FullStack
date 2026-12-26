
<%@ page import="com.library.dao.IssueDaoImp" %>
<%@ page import="com.library.dao.IssueDao" %>
<%@ page import="com.library.dao.MemberDaoImp" %>
<%@ page import="com.library.dao.MemberDao" %>
<%@ page import="com.library.dao.BookDaoImp" %>
<%@ page import="com.library.dao.BookDao" %>
<%@ page import="com.library.dto.Book" %>
<%@ page import="com.library.dto.Admin" %>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Library Dashboard</title>
    <link rel="stylesheet" href="css/dashboard.css">
<link rel="stylesheet" type="text/css" href="css/notify.css">
</head>
<body>
<%session.removeAttribute("map"); %>
<div class="notification-container">

    <% if(request.getAttribute("success") != null) { %>
        <div class="notification success">
            <span class="notification-message">
                <%=request.getAttribute("success")%>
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




    <%Book b = new Book(); %>
    <%BookDao bd = new BookDaoImp(); %>
    <%MemberDao md = new MemberDaoImp(); %>
    <%IssueDao id = new IssueDaoImp(); %>
    <%Admin a = null; %>

    <%-- <%if(request.getAttribute("success")!=null){ %>
        <%=request.getAttribute("success") %>
    <%} %> --%>

    <%if(session.getAttribute("admin")!=null){
        a = (Admin)session.getAttribute("admin");
    } %>

    
<header class="welcome-section">
    <div>
        <span class="eyebrow">THE LIBRARY MANAGEMENT SYSTEM</span>
        <h1>Welcome back, <%=a.getName()%></h1>
        <p>Your library, beautifully organized.</p>
    </div>

    <a href="#" class="profile-link">
        <svg viewBox="0 0 24 24" fill="none" stroke="currentColor"
             stroke-width="1.7" stroke-linecap="round" stroke-linejoin="round">
            <circle cx="12" cy="8" r="4"/>
            <path d="M5 21v-2a7 7 0 0 1 14 0v2"/>
        </svg>
    </a>
</header>


    

<div class="stats-grid">

    <div id="book-card" class="stat-card">
        <div class="card-top">
            <span class="card-label">BOOK COLLECTION</span>
            <div class="card-icon">
                <svg viewBox="0 0 24 24" fill="none" stroke="currentColor"
                     stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round">
                    <path d="M12 7v14"/>
                    <path d="M3 5.5A2.5 2.5 0 0 1 5.5 3H12v18H5.5A2.5 2.5 0 0 0 3 23Z"/>
                    <path d="M21 5.5A2.5 2.5 0 0 0 18.5 3H12v18h6.5a2.5 2.5 0 0 1 2.5 2Z"/>
                    <path d="M6 7h3M6 11h3M15 7h3M15 11h3"/>
                </svg>
            </div>
        </div>

        <h2 class="main-stat"><%=bd.getTotalBookCount() %></h2>
        <p class="stat-description">Total Books</p>

        <div class="book-details">
        <div class="secondary-stat">
            <span>Total Copies</span>
            <strong><%=bd.getTotalCopies() %></strong>
        </div>

        <div class="secondary-stat">
            <span>Available Copies</span>
            <strong><%=bd.getTotalAvailableCopies() %></strong>
        </div>
    </div>

        <a href="bookmanage" class="card-link">Manage Books →</a>
    </div>

    <div id="member-card" class="stat-card">

    <div class="card-top">
        <span class="card-label">MEMBERSHIP</span>

        <div class="card-icon">
            <svg viewBox="0 0 24 24" fill="none"
                 stroke="currentColor" stroke-width="1.5"
                 stroke-linecap="round" stroke-linejoin="round">
                <circle cx="9" cy="7" r="4"/>
                <path d="M2 21v-2a7 7 0 0 1 14 0v2"/>
                <path d="M17 4.5a4 4 0 0 1 0 7.5"/>
                <path d="M20 14a5 5 0 0 1 2 4v3"/>
            </svg>
        </div>
    </div>

    <h2 class="main-stat"><%=md.getTotalMemberCount() %></h2>

    <p class="stat-description">Registered Members</p>

    <div class="member-info">
        <div class="member-info-title">
            <svg viewBox="0 0 24 24" fill="none"
                 stroke="currentColor" stroke-width="1.6"
                 stroke-linecap="round" stroke-linejoin="round">
                <rect x="3" y="4" width="18" height="16" rx="2"/>
                <circle cx="9" cy="10" r="2.5"/>
                <path d="M5.5 16a3.5 3.5 0 0 1 7 0"/>
                <path d="M15 9h3M15 13h3"/>
            </svg>

            <strong>Member Directory</strong>
        </div>

        <p>View, register and manage your library readers.</p>
    </div>

    <a href="membermanage" class="card-link">Manage Members →</a>

</div>

    <div id="issue-card" class="stat-card">
        <div class="card-top">
            <span class="card-label">BOOK CIRCULATION</span>
            <div class="card-icon">
                <svg viewBox="0 0 24 24" fill="none" stroke="currentColor"
                     stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round">
                    <path d="M4 4h13v16H4a2 2 0 0 1-2-2V6a2 2 0 0 1 2-2Z"/>
                    <path d="M7 8h7M7 12h7"/>
                    <path d="M17 8h4l-2-2"/>
                    <path d="M21 8l-2 2"/>
                    <path d="M7 17h4"/>
                </svg>
            </div>
        </div>

        <h2 class="main-stat"><%=id.getTotalIssueCount()%></h2>
        <p class="stat-description">Total Issued Books</p>

        <div class="issue-details">
            <div>
                <strong><%=id.getTotalReturnCount() %></strong>
                <span>Returns</span>
            </div>

            <div>
                <strong><%=id.getCurrentlyIssueCount() %></strong>
                <span>Currently Issued</span>
            </div>

            <div>
                <strong><%=id.getTotalDueCount() %></strong>
                <span>Overdue</span>
            </div>
        </div>

        <a href="issuemanage" class="card-link">Manage Issues →</a>
    </div>

</div>



    
<div id="explore-card">

    <div class="explore-content">
        <span class="explore-eyebrow">DISCOVER THE COLLECTION</span>
        <h2>Explore the Library</h2>
        <p>Every book holds a story waiting to be discovered.</p>
        <a href="explore">Explore Categories →</a>
    </div>

    <div class="explore-illustration">
        <svg viewBox="0 0 240 190" fill="none"
             xmlns="http://www.w3.org/2000/svg">

            <path d="M22 163H218" stroke="#D6B77F"
                  stroke-width="3" stroke-linecap="round"/>

            <path d="M35 163V57H67V163"
                  fill="#A77B45" stroke="#D6B77F" stroke-width="2"/>
            <path d="M42 65H60M42 73H60M42 81H60"
                  stroke="#EBD8B6" stroke-width="2"/>

            <path d="M73 163V35H108V163"
                  fill="#795438" stroke="#D6B77F" stroke-width="2"/>
            <path d="M81 47H100M81 56H100M81 65H100"
                  stroke="#EBD8B6" stroke-width="2"/>

            <path d="M114 163V68H146V163"
                  fill="#B58A51" stroke="#D6B77F" stroke-width="2"/>
            <path d="M121 78H139M121 87H139"
                  stroke="#F0DFBD" stroke-width="2"/>

            <path d="M152 163V48H188V163"
                  fill="#63452B" stroke="#D6B77F" stroke-width="2"/>
            <path d="M160 59H180M160 68H180M160 77H180"
                  stroke="#EBD8B6" stroke-width="2"/>

            <path d="M25 163V175H215V163"
                  stroke="#D6B77F" stroke-width="3"/>

            <path d="M30 177H210"
                  stroke="#D6B77F" stroke-width="2"/>

            <path d="M95 24L105 14L115 24"
                  stroke="#D6B77F" stroke-width="2"
                  stroke-linecap="round" stroke-linejoin="round"/>

            <path d="M105 14V5"
                  stroke="#D6B77F" stroke-width="2"
                  stroke-linecap="round"/>

            <circle cx="105" cy="4" r="3" fill="#D6B77F"/>

        </svg>
    </div>

</div>


    
<nav class="floating-nav">

    <a href="bookmanage" title="Books">
        <svg viewBox="0 0 24 24" fill="none" stroke="currentColor"
             stroke-width="1.7" stroke-linecap="round" stroke-linejoin="round">
            <path d="M4 19.5A2.5 2.5 0 0 1 6.5 17H20"/>
            <path d="M6.5 2H20v20H6.5A2.5 2.5 0 0 1 4 19.5v-15A2.5 2.5 0 0 1 6.5 2Z"/>
        </svg>
        <span>Books</span>
    </a>

    <a href="membermanage" title="Members">
        <svg viewBox="0 0 24 24" fill="none" stroke="currentColor"
             stroke-width="1.7" stroke-linecap="round" stroke-linejoin="round">
            <path d="M16 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"/>
            <circle cx="10" cy="7" r="4"/>
            <path d="M20 21v-2a4 4 0 0 0-3-3.87"/>
            <path d="M16 3.13a4 4 0 0 1 0 7.75"/>
        </svg>
        <span>Members</span>
    </a>

    <a href="issuemanage" title="Issue and Return">
        <svg viewBox="0 0 24 24" fill="none" stroke="currentColor"
             stroke-width="1.7" stroke-linecap="round" stroke-linejoin="round">
            <path d="M3 7h13l-3-3"/>
            <path d="M16 7l-3 3"/>
            <path d="M21 17H8l3 3"/>
            <path d="M8 17l3-3"/>
        </svg>
        <span>Issue & Return</span>
    </a>

    <a href="explore" title="Explore">
        <svg viewBox="0 0 24 24" fill="none" stroke="currentColor"
             stroke-width="1.7" stroke-linecap="round" stroke-linejoin="round">
            <circle cx="12" cy="12" r="10"/>
            <path d="m16.2 7.8-2.7 5.7-5.7 2.7 2.7-5.7 5.7-2.7Z"/>
        </svg>
        <span>Explore</span>
    </a>

    <a href="logout" class="logout-link" title="Logout">
        <svg viewBox="0 0 24 24" fill="none" stroke="currentColor"
             stroke-width="1.7" stroke-linecap="round" stroke-linejoin="round">
            <path d="M10 17l5-5-5-5"/>
            <path d="M15 12H3"/>
            <path d="M12 3h6a2 2 0 0 1 2 2v14a2 2 0 0 1-2 2h-6"/>
        </svg>
        <span>Logout</span>
    </a>

</nav>


</body>
</html>
