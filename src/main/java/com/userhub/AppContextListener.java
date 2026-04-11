package com.userhub;

import jakarta.servlet.ServletContextEvent;
import jakarta.servlet.ServletContextListener;
import jakarta.servlet.annotation.WebListener;

@WebListener
public class AppContextListener implements ServletContextListener {

    @Override
    public void contextInitialized(ServletContextEvent sce) {
        try {
            UserDAO userDAO = new UserDAO();
            userDAO.createDefaultAdminIfNeeded();
        } catch (Exception e) {
            // Prevent Tomcat crash on startup
            System.err.println("Admin initialization failed: " + e.getMessage());
        }
    }

    @Override
    public void contextDestroyed(ServletContextEvent sce) {
        // no cleanup needed
    }
}