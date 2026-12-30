<%@ page import="java.util.*" %>
<%@ page import="com.shopping.model.Product" %>
<%@ page import="com.shopping.dao.ProductDAO" %>
<%
    Map<Integer, Integer> cart = (Map<Integer, Integer>) session.getAttribute("cart");
    if (cart == null) cart = new HashMap<Integer, Integer>();
    List<Product> products = new ProductDAO().getAllProducts();
    double total = 0.0;
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>My Cart - ShopEase</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<nav>
    <h2>ShopEase</h2>
    <div>
        <a href="${pageContext.request.contextPath}/products">Continue Shopping</a>
        <a href="${pageContext.request.contextPath}/cart.jsp">My Cart</a>
    </div>
</nav>
<main>
    <h1>My Shopping Cart</h1>
    <table>
        <tr><th>Product</th><th>Price</th><th>Quantity</th><th>Amount</th><th>Action</th></tr>
        <% for (Product p : products) {
            Integer quantity = cart.get(p.getId());
            if (quantity != null) {
                double amount = p.getPrice() * quantity;
                total += amount;
        %>
        <tr>
            <td><%= p.getName() %></td>
            <td>Rs. <%= String.format("%.2f", p.getPrice()) %></td>
            <td>
                <form class="inline-form" action="${pageContext.request.contextPath}/cart" method="post">
                    <input type="hidden" name="id" value="<%= p.getId() %>">
                    <input type="hidden" name="action" value="update">
                    <input type="number" name="quantity" value="<%= quantity %>" min="0" required>
                    <button type="submit">Update</button>
                </form>
            </td>
            <td>Rs. <%= String.format("%.2f", amount) %></td>
            <td>
                <form action="${pageContext.request.contextPath}/cart" method="post">
                    <input type="hidden" name="id" value="<%= p.getId() %>">
                    <input type="hidden" name="action" value="remove">
                    <button class="danger" type="submit">Remove</button>
                </form>
            </td>
        </tr>
        <% } } %>
    </table>
    <h2 class="total">Total: Rs. <%= String.format("%.2f", total) %></h2>
    <% if (!cart.isEmpty()) { %>
        <a class="btn" href="${pageContext.request.contextPath}/checkout.jsp">Proceed to Checkout</a>
    <% } else { %>
        <p>Your cart is empty.</p>
    <% } %>
</main>
</body>
</html>
