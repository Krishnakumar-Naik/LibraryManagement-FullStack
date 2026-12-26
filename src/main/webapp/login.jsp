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



<div class="container">

<fieldset>
<legend>Login-in</legend>

<%-- <% if(request.getAttribute("success")!=null){ %>
<%=request.getAttribute("success") %>
<%} %>

<% if(request.getAttribute("fail")!=null) {%>
<%=request.getAttribute("fail") %>
<%} %> --%>
<br>
<form action="login" method="post">
<label>Email:</label><br>
<input type="text" name="mail" placeholder="Enter Email"> <br>
<label>Password:</label><br>
<input type="password" name="pass" placeholder="Enter Password"> <br>
<input type="submit" value="Login" id="btn"><br>
<a href="signup.jsp" id="navigation-text" >Don't have account?</a><br>
<a href="forgotpassword.jsp">Forgot password?</a>

</form>
</fieldset>
</div>

</body>
</html>