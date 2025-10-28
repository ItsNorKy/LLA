<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    if (session.getAttribute("user") == null) {
        response.sendRedirect("login.jsp"); return;
    }
%>
<%@ include file="/includes/header.jsp" %>
<%@ include file="/includes/navbar.jsp" %>

<div class="container">
  <h2>Reconciliation</h2>
  <p>Reconciliation page placeholder. The logic from your React code can be implemented in a servlet that aggregates ordered/distributed/inventory.</p>
</div>

<%@ include file="/includes/footer.jsp" %>
