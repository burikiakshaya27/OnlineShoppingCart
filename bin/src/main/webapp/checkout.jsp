<%@ page import="java.util.Map" %>
<%
    Map<Integer, Integer> cart = (Map<Integer, Integer>) session.getAttribute("cart");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Checkout - ShopEase</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<nav><h2>ShopEase</h2><a href="${pageContext.request.contextPath}/cart.jsp">Back to Cart</a></nav>
<main class="checkout">
    <h1>Checkout</h1>
    <% if (cart == null || cart.isEmpty()) { %>
        <p>Your cart is empty. Please add products before checkout.</p>
        <a class="btn" href="${pageContext.request.contextPath}/products">Browse Products</a>
    <% } else { %>
        <p>Your cart contains <%= cart.size() %> different product(s).</p>
        <p><strong>Demo checkout page:</strong> order saving to MySQL is not yet implemented.</p>
        <p>For the next step, implement an order servlet with a JDBC transaction that inserts into orders and order_details.</p>
        <a class="btn" href="${pageContext.request.contextPath}/cart.jsp">Return to Cart</a>
    <% } %>
</main>
</body>
</html>
