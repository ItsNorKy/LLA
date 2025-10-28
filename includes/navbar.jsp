<%@ page import="model.User" %>
<%
    User user = (User) session.getAttribute("user");
%>
<div class="navbar">
  <div class="brand">BTL-Nhom10</div>
  <div class="nav-links">
    <a href="index.jsp">Dashboard</a>
    <a href="purchaseOrders.jsp">Purchase Orders</a>
    <a href="distribution.jsp">Distribution</a>
    <a href="reconciliation.jsp">Reconciliation</a>
    <a href="masterData.jsp">Master Data</a>
  </div>
  <div class="nav-user">
    <% if (user != null) { %>
      <span><%= user.getFullName() %> (<%= user.getRole() %>)</span>
      <form method="post" action="auth" style="display:inline">
        <input type="hidden" name="action" value="logout"/>
        <button type="submit">Logout</button>
      </form>
    <% } else { %>
      <a href="login.jsp">Login</a>
    <% } %>
  </div>
</div>
<hr/>
