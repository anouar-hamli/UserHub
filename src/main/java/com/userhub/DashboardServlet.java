package com.userhub;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/dashboard")
public class DashboardServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

         
        HttpSession session = request.getSession();
        User loggedUser = (User) session.getAttribute("loggedUser");

        if (loggedUser == null) {
            response.sendRedirect("login");
            return;
        }

        
        UserDAO userDAO = new UserDAO();
        int totalUsers = userDAO.getTotalUserCount();

        
        request.setAttribute("totalUsers", totalUsers);

        request.getRequestDispatcher("dashboard.jsp").forward(request, response);
    }
}