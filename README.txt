ONLINE SHOPPING CART MANAGEMENT SYSTEM
=====================================

Technology:
- Java 17
- JSP and Jakarta Servlets 6
- Java Collection Framework (ArrayList, HashMap)
- JDBC
- MySQL
- Apache Tomcat 10.1+

SETUP
1. Create a MySQL database named shopping_cart.
2. Create the products table:
   CREATE TABLE products (
     product_id INT PRIMARY KEY,
     product_name VARCHAR(100),
     price DECIMAL(10,2),
     description VARCHAR(255),
     image VARCHAR(255)
   );
3. Insert sample products:
   INSERT INTO products VALUES
   (101,'Laptop',50000,'Dell Laptop','laptop.jpg'),
   (102,'Mobile',20000,'Smartphone','mobile.jpg'),
   (103,'Headphones',1500,'Wireless Headphones','headphones.jpg'),
   (104,'Keyboard',1000,'Mechanical Keyboard','keyboard.jpg'),
   (105,'Mouse',500,'Wireless Mouse','mouse.jpg');
4. Edit DBConnection.java and set your MySQL username/password.
5. Import this folder as an Existing Maven Project in Eclipse.
6. Use JDK 17 and Apache Tomcat 10.1.
7. Run Maven -> Update Project, then Run on Server.
8. Open: http://localhost:8080/OnlineShoppingCart/

NOTES
- Product listing and session-based cart operations are implemented.
- checkout.jsp is a placeholder. Saving orders into MySQL, login/registration,
  authentication, and receipt generation are not implemented yet.
- The sample uses Jakarta Servlet packages, so use Tomcat 10.1+, not Tomcat 9.
- Do not deploy with the sample database password unchanged.
