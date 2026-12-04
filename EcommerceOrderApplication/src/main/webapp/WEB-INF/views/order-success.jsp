
<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<%@ page isELIgnored="false"%>


<!DOCTYPE html>
<html>
<head>
<title>Order Successful</title>
</head>
<body>

	<h1>Order Placed Successfully!</h1>

	<h2>Your Order Details</h2>

	<p>Order ID: ${order.orderId}</p>
	<p>Customer Name: ${order.customerName}</p>
	<p>Product Name: ${order.productName}</p>
	<p>Quantity: ${order.productQuantity}</p>
	<p>Order Date: ${order.orderDate}</p>
	<p>Order Status: ${order.orderStatus}</p>

	<h3>${order.message}</h3>

	<a href="${pageContext.request.contextPath}/track-order"> Track
		Your Order </a>

	<br>
	<br>

	<a href="${pageContext.request.contextPath}/"> Back to Home </a>

</body>
</html>
