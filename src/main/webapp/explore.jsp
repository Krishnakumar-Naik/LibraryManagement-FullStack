
<%@ page import="com.library.dto.Book" %>
<%@ page import="java.util.List" %>
<%@ page import="java.util.Map" %>
<%@ page import="java.net.URLEncoder" %>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Explore Library</title>
<link rel="stylesheet" href="css/explore.css">
</head>
<body>

<div class="page-container">

    <header class="top-header">
        <a href="dashboard.jsp" class="back-link">← Dashboard</a>
        <div class="header-title">
            <span class="eyebrow">THE ROYAL LIBRARY</span>
            <h1>Explore Collections</h1>
            <p>Discover stories, knowledge and timeless collections.</p>
        </div>
    </header>

    <% if(request.getAttribute("fail") != null) { %>
        <div class="error-message">
            <%=request.getAttribute("fail")%>
        </div>
    <% } %>

    <section class="collection-section">
        <div class="section-heading">
            <div>
                <span class="eyebrow">BROWSE BY GENRE</span>
                <h2>Library Collections</h2>
            </div>
            <p>Select a category to discover its books.</p>
        </div>

        <div class="category-grid">

            <%
            Map<String, Integer> map =
                (Map<String, Integer>) session.getAttribute("map");

            if(map != null && !map.isEmpty()) {
                for(Map.Entry<String, Integer> entry : map.entrySet()) {

                    String category = entry.getKey();
                    String lowerCategory = category.toLowerCase();
                    String icon = "book-open";

                    if(lowerCategory.contains("action")) {
                        icon = "swords";
                    } else if(lowerCategory.contains("comedy")) {
                        icon = "drama";
                    } else if(lowerCategory.contains("mystery")) {
                        icon = "search";
                    } else if(lowerCategory.contains("romance")) {
                        icon = "heart";
                    } else if(lowerCategory.contains("horror")) {
                        icon = "ghost";
                    } else if(lowerCategory.contains("science")) {
                        icon = "orbit";
                    } else if(lowerCategory.contains("history")) {
                        icon = "landmark";
                    } else if(lowerCategory.contains("fantasy")) {
                        icon = "wand-sparkles";
                    } else if(lowerCategory.contains("suspense") || lowerCategory.contains("crime")) {
                        icon = "scan-search";
                    } else if(lowerCategory.contains("adventure")) {
                        icon = "compass";
                    } else if(lowerCategory.contains("fantasy")) {
                        icon = "wand-sparkles";
                    } else if(lowerCategory.contains("sad")) {
                        icon = "cloud-rain";
                    } else if(lowerCategory.contains("programming")) {
                        icon = "code-xml";
                    } else if(lowerCategory.contains("database")) {
                        icon = "database";
                    } else if(lowerCategory.contains("funny")) {
                        icon = "laugh";
                    }
            %>

            <a href="listbooks?category=<%=URLEncoder.encode(category, "UTF-8")%>"
               class="category-card">

                <div class="category-icon">
                    <i data-lucide="<%=icon%>"></i>
                </div>

                <h3><%=category%></h3>

                <span class="category-explore">
                    Explore Collection
                    <i data-lucide="arrow-up-right"></i>
                </span>

            </a>

            <%
                }
            } else {
            %>

            <div class="empty-state">
                <i data-lucide="book-open"></i>
                <h3>No Collections Available</h3>
                <p>Add books to start building your library collections.</p>
            </div>

            <% } %>

        </div>
    </section>

</div>

<script src="https://unpkg.com/lucide@latest"></script>
<script>
    lucide.createIcons();
</script>

</body>
</html>
