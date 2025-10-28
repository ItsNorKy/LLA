<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    if (session.getAttribute("user") == null) {
        response.sendRedirect("login.jsp"); return;
    }
%>
<%@ include file="/includes/header.jsp" %>
<%@ include file="/includes/navbar.jsp" %>

<div class="container">
  <h2>Distribution</h2>
  <p>Distribution page placeholder. Implement DistributionServlet/DAO for full functionality.</p>
</div>

<%@ include file="/includes/footer.jsp" %>
