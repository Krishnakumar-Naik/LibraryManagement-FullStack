<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Forgot password</title>
<link rel="stylesheet" type="text/css" href="css/style.css">
<link rel="stylesheet" type="text/css" href="css/notify.css">

</head>


<body>

<div class="container">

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



<fieldset>
<legend>Forgot-Password</legend>
<br>
<%-- <% if(request.getAttribute("success")!=null){ %>
<%=request.getAttribute("success") %>
<% } %>

<% if(request.getAttribute("fail")!=null){ %>
<%=request.getAttribute("fail") %>
<% } %> --%>
<form action="forgot" method="post" style="margin-top:30px;">
<label>Email:</label><br>
<input type="email" name="mail" placeholder="Enter Email"><br>
<label>Password:</label><br>
<input type="password" name="password" placeholder="Enter new Password"> <br>
<label>Confirm Password:</label><br>
<input type="password" name="confirm" placeholder="Confirm Password"> <br>
<input type="submit" value="Reset" id="btn"><br>
<a href="login.jsp" id="navigation-text" style="position: relative; top: 12px;left: 90px;font-size: 13px;">Back to Login</a>
</form>
</fieldset>
</div>
</body>
</html>