<%@ page import="java.util.List" %>
<%@ page import="com.shopping.model.Product" %>
<%
    List<Product> products = (List<Product>) request.getAttribute("products");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Products - ShopEase</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<nav>
    <h2>ShopEase</h2>
    <div>
        <a href="${pageContext.request.contextPath}/index.jsp">Home</a>
        <a href="${pageContext.request.contextPath}/products">Products</a>
        <a href="${pageContext.request.contextPath}/cart.jsp">My Cart</a>
    </div>
</nav>
<main>
    <h1>Available Products</h1>
    <div class="products">
    <% if (products != null) {
        for (Product p : products) { %>
        <section class="product-card">
            <h3><%= p.getName() %></h3>
            <p><%= p.getDescription() %></p>
            <strong>Rs. <%= String.format("%.2f", p.getPrice()) %></strong>
            <form action="${pageContext.request.contextPath}/cart" method="post">
                <input type="hidden" name="id" value="<%= p.getId() %>">
                <input type="hidden" name="action" value="add">
                <label>Quantity
                    <input type="number" name="quantity" value="1" min="1" required>
                </label>
                <button type="submit">Add to Cart</button>
            </form>
        </section>
    <%  }
       } else { %>
        <p>No products found. Check your database connection and products table.</p>
    <% } %>
    </div>
</main>
</body>
</html>
