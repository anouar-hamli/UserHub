package com.userhub;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.io.PrintWriter;
import java.util.List;

@WebServlet("/export-users")
public class ExportUsersServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // 🔐 Optional: check admin
        String role = (String) request.getSession().getAttribute("role");
        if (role == null || !role.equals("admin")) {
            response.sendRedirect("dashboard");
            return;
        }

        // 📄 CSV response setup
        response.setContentType("text/csv");
        response.setCharacterEncoding("UTF-8");
        response.setHeader("Content-Disposition", "attachment; filename=users_export.csv");

        PrintWriter writer = response.getWriter();

        UserDAO dao = new UserDAO();
        List<User> users = dao.getAllUsers();

        // 📌 CSV header
        writer.println("ID,Name,Email,Role");

        // 📌 CSV rows
        for (User u : users) {

            writer.println(
                    u.getId() + "," +
                    escape(u.getName()) + "," +
                    escape(u.getEmail()) + "," +
                    u.getRole()
            );
        }

        writer.flush();
        writer.close();
    }

    // 🧼 Fix CSV issues (commas, quotes)
    private String escape(String value) {
        if (value == null) return "";
        if (value.contains(",") || value.contains("\"")) {
            value = value.replace("\"", "\"\"");
            return "\"" + value + "\"";
        }
        return value;
    }
}