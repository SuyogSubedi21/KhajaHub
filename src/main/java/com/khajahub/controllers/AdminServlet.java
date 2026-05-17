package com.khajahub.controllers;

import com.khajahub.config.DBConfig;
import com.khajahub.model.UserModel;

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
import java.sql.*;

@WebServlet(name = "AdminServlet", urlPatterns = {"/admin"})
@MultipartConfig(
        fileSizeThreshold = 1024 * 1024,
        maxFileSize = 1024 * 1024 * 5,
        maxRequestSize = 1024 * 1024 * 10
)
public class AdminServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private String uploadImage(HttpServletRequest req) throws IOException, ServletException {
        Part imagePart = req.getPart("image");

        if (imagePart == null || imagePart.getSize() == 0) {
            return "";
        }

        String originalFileName = imagePart.getSubmittedFileName();

        if (originalFileName == null || originalFileName.trim().isEmpty()) {
            return "";
        }

        String fileName = System.currentTimeMillis() + "_" + originalFileName.replaceAll("\\s+", "_");

        String uploadPath = getServletContext().getRealPath("") + File.separator + "uploads";
        File uploadDir = new File(uploadPath);

        if (!uploadDir.exists()) {
            uploadDir.mkdirs();
        }

        imagePart.write(uploadPath + File.separator + fileName);

        return "uploads/" + fileName;
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);

        if (session == null || session.getAttribute("loggedInUser") == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        UserModel user = (UserModel) session.getAttribute("loggedInUser");

        if (!"admin".equals(user.getRole())) {
            resp.sendRedirect(req.getContextPath() + "/dashboard");
            return;
        }

        String action = req.getParameter("action");

        try (Connection conn = DBConfig.getConnection()) {

            if ("updateStatus".equals(action)) {

                int orderId = Integer.parseInt(req.getParameter("orderId"));
                String status = req.getParameter("status");

                try (PreparedStatement ps = conn.prepareStatement(
                        "UPDATE orders SET status = ? WHERE id = ?")) {

                    ps.setString(1, status);
                    ps.setInt(2, orderId);
                    ps.executeUpdate();
                }

            } else if ("toggleItem".equals(action)) {

                int itemId = Integer.parseInt(req.getParameter("itemId"));

                try (PreparedStatement ps = conn.prepareStatement(
                        "DELETE FROM menu_items WHERE id = ?")) {

                    ps.setInt(1, itemId);
                    ps.executeUpdate();
                }

            } else if ("updateItem".equals(action)) {

                int itemId = Integer.parseInt(req.getParameter("itemId"));
                String uName = req.getParameter("name");
                String uDesc = req.getParameter("description");
                String uCat = req.getParameter("category");
                String uPriceStr = req.getParameter("price");
                String oldImage = req.getParameter("oldImage");

                String newImage = uploadImage(req);
                String finalImage = newImage.isEmpty() ? oldImage : newImage;

                if (uName != null && !uName.trim().isEmpty()
                        && uPriceStr != null && !uPriceStr.trim().isEmpty()) {

                    double uPrice = Double.parseDouble(uPriceStr);

                    try (PreparedStatement ps = conn.prepareStatement(
                            "UPDATE menu_items SET name=?, description=?, price=?, category=?, image_url=? WHERE id=?")) {

                        ps.setString(1, uName.trim());
                        ps.setString(2, uDesc != null ? uDesc.trim() : "");
                        ps.setDouble(3, uPrice);
                        ps.setString(4, uCat != null ? uCat : "Other");
                        ps.setString(5, finalImage != null ? finalImage : "");
                        ps.setInt(6, itemId);
                        ps.executeUpdate();
                    }
                }

            } else if ("addItem".equals(action)) {

                String name = req.getParameter("name");
                String desc = req.getParameter("description");
                String cat = req.getParameter("category");
                String priceStr = req.getParameter("price");

                String imagePath = uploadImage(req);

                if (name != null && !name.trim().isEmpty()
                        && priceStr != null && !priceStr.trim().isEmpty()) {

                    double price = Double.parseDouble(priceStr);

                    try (PreparedStatement ps = conn.prepareStatement(
                            "INSERT INTO menu_items (name, description, price, category, image_url) VALUES (?,?,?,?,?)")) {

                        ps.setString(1, name.trim());
                        ps.setString(2, desc != null ? desc.trim() : "");
                        ps.setDouble(3, price);
                        ps.setString(4, cat != null ? cat : "Other");
                        ps.setString(5, imagePath);
                        ps.executeUpdate();
                    }
                }
            }

        } catch (SQLException | NumberFormatException e) {
            e.printStackTrace();
        }

        resp.sendRedirect(req.getContextPath() + "/dashboard");
    }
}