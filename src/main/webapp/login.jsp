<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<link rel="stylesheet" type="text/css" href="style.css">
</head>

<body>



<div class="container">

<fieldset>
<legend>Login-in</legend>

<% if(request.getAttribute("success")!=null){ %>
<%=request.getAttribute("success") %>
<%} %>

<% if(request.getAttribute("fail")!=null) {%>
<%=request.getAttribute("fail") %>
<%} %>
<br>
<form action="login" method="post">
<label>Email:</label><br>
<input type="text" name="mail" placeholder="Enter Email"> <br>
<label>Password:</label><br>
<input type="password" name="pass" placeholder="Enter Password"> <br>
<input type="submit" value="Login" id="btn"><br>
<a href="signup.jsp" id="navigation-text" style="position: relative; top: 12px;left: 9px;font-size: 13px;">Don't have account?</a><br>
<a href="forgotpassword.jsp" style="position: relative; left: 162px; top: -8px;font-size: 13px;">Forgot password?</a>

</form>
</fieldset>
</div>

</body>
</html>