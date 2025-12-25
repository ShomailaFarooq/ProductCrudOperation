<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>
<script>
function validateData(){
	return true;
}
</script>
</head>
<body>
<%@ include file="header.html" %>
<form action="addProduct" method="get" onsubmit="return validateData()">
Product Id <input type="text" name="pid">
Product Name <input type="text" name="pname">
Product Qty <input type="text" name="qty">
Product Price<input type="text" name="price">
Product mfg <input type="date" name="pmfg">
Product Type: <input type="radio" name="type" id="type1" value="perishable"><label for="type1">Perishable</label>
Product Type: <input type="radio" name="type" id="type2" value="nonperishable"><label for="type2">Non Perishable</label>
<button type="submit" name="btn">Add Product</button>
<%@ include file="footer.html" %>
</form>
</body>
</html>