<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>
</head>
<body>
<%@ include file="header.html" %>
<%
        Product p=(Product)request.getAttribute("product");
%>
<form action="updateProduct" method="get">
Product Id <input type="text" name="pid" value="<%= p.getPid() %>" readonly>
Product Name <input type="text" name="pname" value="<%= p.getPname() %>">
Product Qty <input type="text" name="qty" value="<%= p.getQty() %>">
Product Price<input type="text" name="price" value="<%= p.getPrice() %>">
Product mfg <input type="date" name="pmfg" value="<%= p.getMfg() %>">
Product Type: 
<%
   if(p.getType().equals("perishable")){%>
    
%>
<input type="radio" name="type" id="type1" value="perishable"><label for="type1">Perishable</label>
Product Type: <input type="radio" name="type" id="type2" value="nonperishable"><label for="type2">Non Perishable</label>
<button type="submit" name="btn">Add Product</button>
<%@ include file="footer.html" %>
</form>

</body>
</html>