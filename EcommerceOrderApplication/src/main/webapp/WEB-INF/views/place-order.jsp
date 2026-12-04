
<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>

<!DOCTYPE html>
<html>
<head>
<title>Place Your Order</title>
</head>
<body>

	<h1>E-Commerce Order System</h1>
	<h2>Place Your Order</h2>

	<form action="place-order" method="post">
		Customer Name : <input type="text" name="customerName"> <br>
		<br> Mobile Number : <input type="text" name="mobileNumber">
		<br> <br> Product Name : <input type="text"
			name="productName"> <br> <br> Product Quantity : <input
			type="text" name="productQuantity"><br> <br>
		deliveryAddress : <input type="text" name="deliveryAddress"> <br>
		<br> <input type="submit" value="Submit">
	</form>

</body>
</html>
