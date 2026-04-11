package com.userhub;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.util.List;

@WebServlet({"/users", "/edit-user", "/delete-user", "/create-user"})
public class UserServlet extends HttpServlet {

    private UserDAO userDAO = new UserDAO();

    private boolean isAdmin(HttpServletRequest req) {
        HttpSession session = req.getSession(false);
        return session != null && "admin".equals(session.getAttribute("role"));
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        if (!isAdmin(req)) {
            resp.sendRedirect("dashboard");
            return;
        }

        String path = req.getServletPath();

        switch (path) {

            case "/users":
                List<User> users = userDAO.getAllUsers();
                req.setAttribute("users", users);
                req.getRequestDispatcher("users.jsp").forward(req, resp);
                break;

            case "/edit-user":
                int id = Integer.parseInt(req.getParameter("id"));
                User user = userDAO.getUserById(id);
                req.setAttribute("editUser", user);
                req.getRequestDispatcher("edit-user.jsp").forward(req, resp);
                break;

            case "/delete-user":
                int deleteId = Integer.parseInt(req.getParameter("id"));
                userDAO.deleteUser(deleteId);
                resp.sendRedirect("users");
                break;

            case "/create-user":
                req.getRequestDispatcher("create-user.jsp").forward(req, resp);
                break;
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        if (!isAdmin(req)) {
            resp.sendRedirect("dashboard");
            return;
        }

        String path = req.getServletPath();

        // ===================== CREATE USER =====================
        if ("/create-user".equals(path)) {

            String name = req.getParameter("name");
            String email = req.getParameter("email");
            String password = req.getParameter("password");
            String role = req.getParameter("role");

            User user = new User();
            user.setName(name);
            user.setEmail(email);
            user.setPassword(password); // مهم: DAO غادي يشفّرها بـ BCrypt
            user.setRole(role);

            boolean success = userDAO.createUser(user);

            if (success) {
                resp.sendRedirect("users");
            } else {
                req.setAttribute("error", "Error creating user!");
                req.getRequestDispatcher("create-user.jsp").forward(req, resp);
            }
        }

        // ===================== EDIT USER =====================
        else if ("/edit-user".equals(path)) {

            int id = Integer.parseInt(req.getParameter("id"));
            String name = req.getParameter("name");
            String email = req.getParameter("email");
            String role = req.getParameter("role");

            User user = new User();
            user.setId(id);
            user.setName(name);
            user.setEmail(email);
            user.setRole(role);

            userDAO.updateUser(user);
            resp.sendRedirect("users");
        }
    }
}