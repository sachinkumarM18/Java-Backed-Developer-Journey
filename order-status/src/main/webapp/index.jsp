
<!DOCTYPE html>
<html>
<head>
<title>Order Status</title>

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
	font-size: 14px;
	color: #bfdbfe;
}

.container {
	width: 400px;
	margin: 100px auto;
	background: white;
	padding: 35px;
	border-radius: 12px;
	box-shadow: 0 5px 20px rgba(0, 0, 0, 0.08);
}

h3 {
	text-align: center;
	color: #172554;
	margin-top: 0;
	margin-bottom: 10px;
}

p {
	text-align: center;
	color: #64748b;
	font-size: 14px;
	margin-bottom: 25px;
}

label {
	display: block;
	margin-bottom: 8px;
	font-weight: bold;
	color: #334155;
}

input {
	width: 100%;
	padding: 13px;
	border: 1px solid #cbd5e1;
	border-radius: 7px;
	font-size: 15px;
	margin-bottom: 18px;
}

input:focus {
	outline: none;
	border-color: #2563eb;
}

button {
	width: 100%;
	padding: 13px;
	background: #2563eb;
	color: white;
	border: none;
	border-radius: 7px;
	font-size: 15px;
	cursor: pointer;
}

button:hover {
	background: #1d4ed8;
}

#message {
	text-align: center;
	margin-top: 15px;
	font-size: 14px;
	color: #dc2626;
}
</style>
</head>

<body>

	<header>
		<h2>Order Management System</h2>
		<span>Track Your Order</span>
	</header>

	<div class="container">

		<h3>Check Order Status</h3>
		<p>Enter your Order ID to check your order details.</p>

		<form id="orderForm" action="orderStatus" method="get">

			<label>Order ID</label> <input type="text" name="orderId"
				id="orderId" placeholder="Enter your Order ID">

			<button type="submit">Check Order Status</button>

			<div id="message"></div>

		</form>

	</div>

	<script>
		$("#orderForm").on("submit", function(event) {

			let orderId = $("#orderId").val().trim();

			if (orderId === "") {
				event.preventDefault();
				$("#message").text("Please enter your Order ID.");
			} else {
				$("#message").text("");
			}

		});
	</script>

</body>
</html>
