
<%
Integer orderId = (Integer) session.getAttribute("orderId");
Double total = (Double) session.getAttribute("orderTotal");

if (orderId == null || total == null) {
    response.sendRedirect("index.jsp");
    return;
}
%>

<!DOCTYPE html>
<html>
<head>
    <title>Order Confirmation</title>
    <link rel="stylesheet" href="css/style.css">
</head>

<body>

<div class="checkout">

    <h1>Order Placed Successfully!</h1>

    <h2>Thank you for shopping with ShopEase.</h2>

    <hr>

    <p>Order ID: <strong><%= orderId %></strong></p>

    <p>Customer:
        <strong><%= session.getAttribute("customerName") %></strong>
    </p>

    <p>Email:
        <strong><%= session.getAttribute("customerEmail") %></strong>
    </p>

    <h2>Total Amount: Rs. <%= total %></h2>

    <p>Your order has been saved successfully.</p>

    <a href="products" class="btn">Continue Shopping</a>

</div>

</body>
</html>
