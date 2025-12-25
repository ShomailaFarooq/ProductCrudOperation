<%@ page language="java" import="java.util.List,com.demo.beans.Product" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>
</head>
<body>
<%@ include file="header.html" %>
<form action="validate" method="post"> 
User name: <input type="text" name="uname" id="uname"><br/>
Password: <input type="password" name="pass" id="pass"><br/>
<button type="submit" name="btn">Login</button>
</form>
<%@ include file="footer.html" %>

</body>
</html>