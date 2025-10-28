package controller;

import dao.UserDAO;
import model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet(name = "AuthServlet", urlPatterns = {"/auth"})
public class AuthServlet extends HttpServlet {
    @Override
    protected void doPost(javax.servlet.http.HttpServletRequest req, javax.servlet.http.HttpServletResponse resp) throws ServletException, IOException {
        String action = req.getParameter("action");
        try {
            if ("login".equals(action)) {
                String email = req.getParameter("email");
                String password = req.getParameter("password");
                User user = UserDAO.authenticate(email, password);
                if (user != null) {
                    HttpSession session = req.getSession();
                    session.setAttribute("user", user);
                    resp.sendRedirect(req.getContextPath() + "/index.jsp");
                    return;
                } else {
                    req.setAttribute("error", "Invalid credentials");
                    req.getRequestDispatcher("/login.jsp").forward(req, resp);
                    return;
                }
            } else if ("signup".equals(action)) {
                String fullName = req.getParameter("full_name");
                String email = req.getParameter("email");
                String password = req.getParameter("password");
                String role = req.getParameter("role");
                UserDAO.createUser(fullName, email, password, role);
                req.setAttribute("message", "Account created. Please sign in.");
                req.getRequestDispatcher("/login.jsp").forward(req, resp);
                return;
            } else if ("logout".equals(action)) {
                req.getSession().invalidate();
                resp.sendRedirect(req.getContextPath() + "/login.jsp");
                return;
            }
        } catch (Exception e) {
            throw new ServletException(e);
        }
        resp.sendRedirect(req.getContextPath() + "/login.jsp");
    }
}
