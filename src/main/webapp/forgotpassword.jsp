<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Forgot password</title>
<link rel="stylesheet" type="text/css" href="style.css">
</head>


<body>

<div class="container">

<fieldset>
<legend>Forgot-Password</legend>
<br>
<% if(request.getAttribute("success")!=null){ %>
<%=request.getAttribute("success") %>
<% } %>

<% if(request.getAttribute("fail")!=null){ %>
<%=request.getAttribute("fail") %>
<% } %>
<form action="forgot" method="post">
<label>Phone:</label><br>
<input type="tel" name="phone" placeholder="Enter Phone"> <br>
<label>Email:</label><br>
<input type="email" name="email" placeholder="Enter Email"><br>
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