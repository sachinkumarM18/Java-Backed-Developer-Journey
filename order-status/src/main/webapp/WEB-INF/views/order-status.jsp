
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ page isELIgnored="false"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Order Details</title>

<script src="https://zeptojs.com/zepto.min.js"></script>

<style>
* {
	box-sizing: border-box;
}

body {
	margin: 0;
	font-family: Arial, sans-serif;
	background: #f1f5f9;
}

header {
	background: #172554;
	color: white;
	padding: 22px 40px;
	display: flex;
	justify-content: space-between;
	align-items: center;
}

header h2 {
	margin: 0;
	font-size: 23px;
}

header span {
	color: #bfdbfe;
	font-size: 14px;
}

.container {
	width: 450px;
	margin: 70px auto;
	background: white;
	padding: 30px;
	border-radius: 12px;
	box-shadow: 0 5px 20px rgba(0, 0, 0, 0.08);
}

h3 {
	color: #172554;
	text-align: center;
	margin-top: 0;
	margin-bottom: 25px;
}

.detail {
	display: flex;
	justify-content: space-between;
	padding: 15px 5px;
	border-bottom: 1px solid #e2e8f0;
	gap: 15px;
}

.label {
	color: #64748b;
	font-weight: bold;
}

.value {
	color: #1e293b;
	font-weight: 500;
	text-align: right;
	overflow-wrap: anywhere;
}

.message {
	margin-top: 20px;
	padding: 15px;
	background: #eff6ff;
	color: #1d4ed8;
	border-radius: 7px;
	text-align: center;
}

.back-btn {
	display: block;
	text-align: center;
	margin-top: 25px;
	padding: 12px;
	background: #2563eb;
	color: white;
	text-decoration: none;
	border-radius: 7px;
}

.back-btn:hover {
	background: #1d4ed8;
}
</style>
</head>

<body>

	<header>
		<h2>Order Management System</h2>
		<span>Order Information</span>
	</header>

	<div class="container">

		<h3>Order Details</h3>

		<div class="detail">
			<span class="label">Order ID</span> <span class="value">${orderResponse.orderId}</span>
		</div>

		<div class="detail">
			<span class="label">Order Number</span> <span class="value">${orderResponse.orderNumber}</span>
		</div>

		<div class="detail">
			<span class="label">Order Status</span> <span class="value"
				id="orderStatus"> ${orderResponse.orderStatus} </span>
		</div>

		<div class="detail">
			<span class="label">Payment Status</span> <span class="value"
				id="paymentStatus"> ${orderResponse.paymentStatus} </span>
		</div>

		<div class="message" id="orderMessage">${orderResponse.message}
		</div>

		<a href="orderStatus" class="back-btn">Check Another Order</a>

	</div>

	<script>
		$(document).ready(function() {

			let status = $("#orderStatus").text().trim();

			if (status.toLowerCase() === "delivered") {
				$("#orderStatus").css("color", "#16a34a");
			} else if (status.toLowerCase() === "cancelled") {
				$("#orderStatus").css("color", "#dc2626");
			} else {
				$("#orderStatus").css("color", "#2563eb");
			}

		});
	</script>

</body>
</html>
