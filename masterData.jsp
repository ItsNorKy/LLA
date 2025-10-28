<%@ page import="java.sql.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    if (session.getAttribute("user") == null) {
        response.sendRedirect("login.jsp"); return;
    }
%>
<%@ include file="/includes/header.jsp" %>
<%@ include file="/includes/navbar.jsp" %>

<div class="container">
  <h2>Master Data - Materials</h2>
  <table class="table">
    <thead><tr><th>Code</th><th>Name</th><th>Unit</th></tr></thead>
    <tbody>
    <% try (Connection c = util.DBConnection.getConnection();
           PreparedStatement ps = c.prepareStatement("SELECT code,name,unit FROM materials ORDER BY name");
           ResultSet rs = ps.executeQuery()) {
         while (rs.next()) {
    %>
      <tr>
        <td><%= rs.getString("code") %></td>
        <td><%= rs.getString("name") %></td>
        <td><%= rs.getString("unit") %></td>
      </tr>
    <%  }
       } catch (Exception e) { e.printStackTrace(); } %>
    </tbody>
  </table>
</div>

<%@ include file="/includes/footer.jsp" %>
