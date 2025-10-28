BTL-Nhom10 - JSP/Tomcat project scaffold


What's included:
- database.sql: schema + a sample admin user (email: admin@example.com / password: admin123)
- minimal Java sources (DBConnection, PasswordUtil, UserDAO, AuthServlet, User model)
- JSP pages: login.jsp, index.jsp, purchaseOrders.jsp, distribution.jsp, reconciliation.jsp, masterData.jsp

How to run:
1. Import this project into your IDE as a Dynamic Web Project or build with your preferred method.
2. Make sure MySQL is running. Import database.sql into phpMyAdmin or via mysql CLI.
3. Place JDBC driver (mysql-connector-java) into project's lib / Tomcat lib.
4. Deploy to Tomcat and open http://localhost:8080/BTL-Nhom10/login.jsp

Default DB connection: jdbc:mysql://localhost:3306/btl_nhom10 (user=root, empty password)

Notes: This is a scaffold converted from your React app. Full CRUD servlets/DAOs for purchase orders, distributions, reconciliation are left as placeholders and can be implemented following the patterns in UserDAO/AuthServlet.
