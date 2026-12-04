
<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<%@ page isELIgnored="false"%>

<!DOCTYPE html>
<html>
<head>
<title>Track Your Order</title>
</head>
<body>

	<h1>Track Your Order</h1>

	<form action="${pageContext.request.contextPath}/track-order"
		method="post">

		<label>Enter Order ID:</label><br> <input type="text"
			name="orderId" placeholder="Example: ORD7A91BC23" required> <br>
		<br>

		<button type="submit">Track Order</button>

	</form>

	<h3>${message}</h3>

	<c:if test="${not empty order}">
		<h2>Order Details</h2>

		<p>Order ID: ${order.orderId}</p>
		<p>Customer Name: ${order.customerName}</p>
		<p>Product Name: ${order.productName}</p>
		<p>Quantity: ${order.productQuantity}</p>
		<p>Order Date: ${order.orderDate}</p>
		<p>Current Status: ${order.orderStatus}</p>
	</c:if>

	<br>

	<a href="${pageContext.request.contextPath}/"> Back to Home </a>

</body>
</html>
