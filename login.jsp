<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ include file="/includes/header.jsp" %>
<div class="container">
  <h1>BTL-Nhom10 - Login</h1>
  <div class="auth-box">
    <form method="post" action="auth">
      <input type="hidden" name="action" value="login"/>
      <label>Email</label><br/>
      <input type="email" name="email" required/><br/>
      <label>Password</label><br/>
      <input type="password" name="password" required/><br/>
      <button type="submit">Sign In</button>
    </form>

    <hr/>

    <h3>Register</h3>
    <form method="post" action="auth">
      <input type="hidden" name="action" value="signup"/>
      <label>Full name</label><br/>
      <input type="text" name="full_name" required/><br/>
      <label>Email</label><br/>
      <input type="email" name="email" required/><br/>
      <label>Password</label><br/>
      <input type="password" name="password" required/><br/>
      <label>Role</label><br/>
      <select name="role">
        <option value="department_staff">Department Staff</option>
        <option value="warehouse_staff">Warehouse Staff</option>
        <option value="admin">Admin</option>
      </select><br/><br/>
      <button type="submit">Sign Up</button>
    </form>

    <% if (request.getAttribute("error") != null) { %>
      <div class="error"><%= request.getAttribute("error") %></div>
    <% } %>
    <% if (request.getAttribute("message") != null) { %>
      <div class="message"><%= request.getAttribute("message") %></div>
    <% } %>
  </div>
</div>
<%@ include file="/includes/footer.jsp" %>
