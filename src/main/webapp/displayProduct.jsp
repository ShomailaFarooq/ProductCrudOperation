<%@ page language="java" import="java.util.List,com.demo.beans.Product" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<% %>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>
<link rel="stylesheet" href="./css/mycss.css">
</head>
<body>
<%@ include file="header.html" %>
<table border="2">
<tr><th>Id</th><th>Name</th><th>Quantity</th><th>Price</th><th>MFG Date</th><th>Action</th></tr>
  <%
     List<Product> plist=(List<Product>)request.getAttribute("plist");
     for(Product p:plist){%>
    	 
    <tr>
    <td><%=p.getPid() %></td>
    <td><%=p.getPname() %></td>
    <td><%=p.getQty() %></td>
    <td><%=p.getPrice() %></td><td><%=p.getMfg() %></td>
    <td><a href="#">delete</a>/<a href="editProduct?pid=<%=p.getPid()%>">edit</a></td>
    </tr>	 
    	
    <%} %>
</table>
<a href="addproduct.jsp">Add Product</a>
<%@ include file="footer.html" %>

</body>
</html>