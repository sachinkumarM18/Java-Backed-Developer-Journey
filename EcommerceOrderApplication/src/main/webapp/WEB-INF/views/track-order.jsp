<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<%@ page isELIgnored="false"%>

<!DOCTYPE html>
<html>
<head>
<title>Track Your Order</title>
</head>
<body>

	<h1>Track Your Order</h1>

	<h2>Search by Order ID</h2>

	<form action="${pageContext.request.contextPath}/track-order"
		method="post">

		<label>Enter Order ID:</label> <input type="text" name="orderId"
			placeholder="Example: ORD7A91BC23" required> <br> <br>

		<button type="submit">Search Order</button>
		<br> <br>

	</form>

	<a href="${pageContext.request.contextPath}/">Back to Home</a>

</body>
</html>

