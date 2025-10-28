<%@ page import="dao.UserDAO, java.sql.*, util.DBConnection" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    if (session.getAttribute("user") == null) {
        response.sendRedirect("login.jsp"); return;
    }
%>
<%@ include file="/includes/header.jsp" %>
<%@ include file="/includes/navbar.jsp" %>

<div class="container">
  <h2>Dashboard</h2>
  <div class="cards">
    <div class="card">
      <h3>Total Materials</h3>
      <p>
      <% int totalMaterials=0; 
         try (Connection c = util.DBConnection.getConnection();
              PreparedStatement ps = c.prepareStatement("SELECT COUNT(*) as cnt FROM materials");
              ResultSet rs = ps.executeQuery()) {
             if (rs.next()) totalMaterials = rs.getInt("cnt");
         } catch (Exception e) { e.printStackTrace(); }
      %>
      <%= totalMaterials %>
      </p>
    </div>
    <div class="card">
      <h3>Inventory Items</h3>
      <p>
      <% int invItems=0;
         try (Connection c = util.DBConnection.getConnection();
              PreparedStatement ps = c.prepareStatement("SELECT COUNT(*) as cnt FROM inventory"); 
              ResultSet rs = ps.executeQuery()) {
             if (rs.next()) invItems = rs.getInt("cnt");
         } catch (Exception e) { e.printStackTrace(); }
      %>
      <%= invItems %>
      </p>
    </div>
  </div>
</div>

<%@ include file="/includes/footer.jsp" %>
