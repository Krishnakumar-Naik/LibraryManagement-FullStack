<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<link rel="stylesheet" type="text/css" href="css/style.css">
<link rel="stylesheet" type="text/css" href="css/notify.css">
</head>


<body>

<div class="notification-container">

    <% if(request.getAttribute("success") != null) { %>
        <div class="notification success">
            <span class="notification-message">
                <%=request.getAttribute("success")%>
            </span>
            <button class="notification-close" onclick="this.parentElement.remove()">&times;</button>
        </div>
    <% } %>

    <% if(request.getAttribute("password") != null) { %>
        <div class="notification fail">
            <span class="notification-message">
                <%=request.getAttribute("password")%>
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




<div class="container">

<fieldset>
<legend>Sign-in</legend>
<%-- <% if(request.getAttribute("fail")!=null){ %>
<%=request.getAttribute("fail") %>
<%} %>

<% if(request.getAttribute("password")!=null){ %>
<%=request.getAttribute("password") %>
<%} %> --%>
<br>

<form action="signup" method="post">
<label>Name:</label><br>
<input type="text" name="name" placeholder="Enter Name"> <br>
<label>Email:</label><br>
<input type="email" name="email" placeholder="Enter Email"><br>
<label>Password:</label><br>
<input type="password" name="password" placeholder="Enter Password"> <br>
<label>Confirm Password:</label><br>
<input type="password" name="confirm" placeholder="Confirm Password"> <br>
<input type="submit" value="Signup" id="btn"><br>
<a href="login.jsp" id="navigation-text">Already have account?</a>
</form>
</fieldset>
</div>

</body>
</html>