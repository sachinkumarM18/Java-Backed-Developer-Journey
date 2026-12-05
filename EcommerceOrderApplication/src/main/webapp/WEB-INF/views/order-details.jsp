
<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<%@ page isELIgnored="false"%>

<!DOCTYPE html>
<html>
<head>
<title>Order Details</title>
</head>
<body>

	<h1>Order Details</h1>

	<h3>${message}</h3>

	<p>Order ID: ${order.orderId}</p>
	<p>Customer Name: ${order.customerName}</p>
	<p>Product Name: ${order.productName}</p>
	<p>Quantity: ${order.productQuantity}</p>
	<p>Order Date: ${order.orderDate}</p>
	<p>Current Status: ${order.orderStatus}</p>
	<br>

	<a href="${pageContext.request.contextPath}/track-order"> Search
		Another Order </a>
	<br>
	<br>

	<a href="${pageContext.request.contextPath}/">Back to Home</a>

</body>
</html>