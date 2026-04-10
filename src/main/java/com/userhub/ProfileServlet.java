package com.userhub;

import com.userhub.UserDAO;
import com.userhub.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import jakarta.servlet.http.Part;

import java.io.File;
import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Paths;
import java.nio.file.StandardCopyOption;

@WebServlet("/profile")
@MultipartConfig(fileSizeThreshold = 1024 * 1024 * 2,  // 2MB
                 maxFileSize = 1024 * 1024 * 5,       // 5MB
                 maxRequestSize = 1024 * 1024 * 10)    // 10MB
public class ProfileServlet extends HttpServlet {
    private UserDAO userDAO = new UserDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("loggedUser") == null) {
            resp.sendRedirect("login");
            return;
        }
        req.getRequestDispatcher("profile.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        User loggedUser = (User) session.getAttribute("loggedUser");
        if (loggedUser == null) {
            resp.sendRedirect("login");
            return;
        }

        String name = req.getParameter("name");
        String email = req.getParameter("email");

        // Update user basic info
        loggedUser.setName(name);
        loggedUser.setEmail(email);
        userDAO.updateUser(loggedUser);
        session.setAttribute("loggedUser", loggedUser);

        // Handle file upload
        Part filePart = req.getPart("profileImage");
        if (filePart != null && filePart.getSize() > 0) {
            String fileName = extractFileName(filePart);
            String uploadPath = getServletContext().getRealPath("") + File.separator + "assets" + File.separator + "images";
            File uploadDir = new File(uploadPath);
            if (!uploadDir.exists()) uploadDir.mkdirs();

            // Generate unique filename
            String uniqueFileName = System.currentTimeMillis() + "_" + fileName;
            File targetFile = new File(uploadPath, uniqueFileName);
            Files.copy(filePart.getInputStream(), targetFile.toPath(), StandardCopyOption.REPLACE_EXISTING);

            // Delete old image if exists
            String oldImage = loggedUser.getProfileImage();
            if (oldImage != null && !oldImage.isEmpty()) {
                File oldFile = new File(uploadPath, oldImage);
                if (oldFile.exists()) oldFile.delete();
            }

            // Update DB with new image filename
            userDAO.updateProfileImage(loggedUser.getId(), uniqueFileName);
            loggedUser.setProfileImage(uniqueFileName);
            session.setAttribute("loggedUser", loggedUser);
        }

        resp.sendRedirect("dashboard");
    }

    private String extractFileName(Part part) {
        String contentDisposition = part.getHeader("content-disposition");
        for (String token : contentDisposition.split(";")) {
            if (token.trim().startsWith("filename")) {
                return token.substring(token.indexOf('=') + 2, token.length() - 1);
            }
        }
        return "profile.jpg";
    }
}