package com.userhub;

import com.userhub.UserDAO;
import jakarta.servlet.ServletContextEvent;
import jakarta.servlet.ServletContextListener;
import jakarta.servlet.annotation.WebListener;

@WebListener
public class AppContextListener implements ServletContextListener {
    @Override
    public void contextInitialized(ServletContextEvent sce) {
        UserDAO userDAO = new UserDAO();
        userDAO.createDefaultAdminIfNeeded();
    }

    @Override
    public void contextDestroyed(ServletContextEvent sce) {}
}