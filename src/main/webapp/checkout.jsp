
<!DOCTYPE html>
<html>
<head>
    <title>Checkout - ShopEase</title>
    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/style.css">
</head>

<body>

<nav>
    <h2>ShopEase</h2>
    <a href="cart.jsp">Back to Cart</a>
</nav>

<main class="checkout">

    <h1>Customer Checkout</h1>

    <form action="${pageContext.request.contextPath}/placeOrder"
          method="post">

        <label>Customer Name</label>
        <input type="text"
               name="customerName"
               placeholder="Enter your name"
               maxlength="100"
               required>

        <label>Email Address</label>
        <input type="email"
               name="customerEmail"
               placeholder="Enter your email"
               maxlength="100"
               required>

        <label>Delivery Address</label>
        <textarea name="customerAddress"
                  placeholder="Enter your address"
                  maxlength="255"
                  required></textarea>

        <button type="submit">
            Place Order
        </button>

    </form>

</main>

</body>
</html>

