<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    if (session.getAttribute("user") == null) {
        response.sendRedirect("login.jsp"); return;
    }
%>
<%@ include file="/includes/header.jsp" %>
<%@ include file="/includes/navbar.jsp" %>

<div class="container">
  <h2>Purchase Orders</h2>
  <p>This page is scaffolded from your React app. Implement CRUD via PurchaseOrderServlet and DAO.</p>
</div>

<%@ include file="/includes/footer.jsp" %>
