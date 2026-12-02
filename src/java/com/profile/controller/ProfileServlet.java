package com.profile.controller;

import com.profile.model.ProfileBean;
import java.io.IOException;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet(name = "ProfileServlet", urlPatterns = {"/ProfileServlet"})
public class ProfileServlet extends HttpServlet {

    private static final String DB_URL = "jdbc:derby://localhost:1527/StudentProfilesDB";
    private static final String DB_USER = "app";
    private static final String DB_PASS = "app";

    private Connection getConnection() throws ClassNotFoundException, SQLException {
        Class.forName("org.apache.derby.jdbc.ClientDriver");
        return DriverManager.getConnection(DB_URL, DB_USER, DB_PASS);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        String action = request.getParameter("action");

        String studentID = request.getParameter("studentID");
        String studentname = request.getParameter("studentname");
        String programme = request.getParameter("programme");
        String email = request.getParameter("email");
        String hobbies = request.getParameter("hobbies");
        String introduction = request.getParameter("introduction");

        ProfileBean profile = new ProfileBean(studentID, studentname, programme, email, hobbies, introduction);

        try (Connection conn = getConnection()) {
            // Option B: Update existing profile
            if ("update".equals(action)) {
                String updateSql = "UPDATE Profile SET studentname=?, programme=?, email=?, hobbies=?, introduction=? WHERE studentID=?";
                try (PreparedStatement ps = conn.prepareStatement(updateSql)) {
                    ps.setString(1, profile.getStudentname());
                    ps.setString(2, profile.getProgramme());
                    ps.setString(3, profile.getEmail());
                    ps.setString(4, profile.getHobbies());
                    ps.setString(5, profile.getIntroduction());
                    ps.setString(6, profile.getStudentID());
                    ps.executeUpdate();
                }
                request.setAttribute("profile", profile);
                request.setAttribute("message", "Profile updated successfully!");
                request.getRequestDispatcher("profile.jsp").forward(request, response);
                return;
            }

            // Default POST: Insert new profile
            String insertSql = "INSERT INTO Profile (studentID, studentname, programme, email, hobbies, introduction) VALUES (?, ?, ?, ?, ?, ?)";
            try (PreparedStatement ps = conn.prepareStatement(insertSql)) {
                ps.setString(1, profile.getStudentID());
                ps.setString(2, profile.getStudentname());
                ps.setString(3, profile.getProgramme());
                ps.setString(4, profile.getEmail());
                ps.setString(5, profile.getHobbies());
                ps.setString(6, profile.getIntroduction());
                ps.executeUpdate();
            }

            request.setAttribute("profile", profile);
            request.setAttribute("message", "Profile saved successfully!");
            request.getRequestDispatcher("profile.jsp").forward(request, response);

        } catch (SQLIntegrityConstraintViolationException e) {
            request.setAttribute("errorMessage", "Student ID '" + studentID + "' already exists. Please use a different ID.");
            request.getRequestDispatcher("index.jsp").forward(request, response);
        } catch (Exception e) {
            throw new ServletException("Database error during POST operation", e);
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");

        try (Connection conn = getConnection()) {
            // Load profile into editProfile.jsp (Option B)
            if ("edit".equals(action)) {
                String editID = request.getParameter("studentID");
                try (PreparedStatement ps = conn.prepareStatement("SELECT * FROM Profile WHERE studentID = ?")) {
                    ps.setString(1, editID);
                    try (ResultSet rs = ps.executeQuery()) {
                        if (rs.next()) {
                            ProfileBean p = new ProfileBean(
                                rs.getString("studentID"),
                                rs.getString("studentname"),
                                rs.getString("programme"),
                                rs.getString("email"),
                                rs.getString("hobbies"),
                                rs.getString("introduction")
                            );
                            request.setAttribute("profile", p);
                            request.getRequestDispatcher("editProfile.jsp").forward(request, response);
                            return;
                        }
                    }
                }
            }

            // Delete profile (Option C)
            if ("delete".equals(action)) {
                String deleteID = request.getParameter("studentID");
                if (deleteID != null && !deleteID.isEmpty()) {
                    try (PreparedStatement ps = conn.prepareStatement("DELETE FROM Profile WHERE studentID = ?")) {
                        ps.setString(1, deleteID);
                        ps.executeUpdate();
                        request.setAttribute("statusMessage", "Profile (" + deleteID + ") has been deleted.");
                    }
                }
            }

            // Search by Student ID or Student Name (Option A) or retrieve all records
            String keyword = request.getParameter("keyword");
            List<ProfileBean> profileList = new ArrayList<>();
            PreparedStatement ps;

            if (keyword != null && !keyword.trim().isEmpty()) {
                ps = conn.prepareStatement("SELECT * FROM Profile WHERE LOWER(studentID) LIKE ? OR LOWER(studentname) LIKE ?");
                String pattern = "%" + keyword.trim().toLowerCase() + "%";
                ps.setString(1, pattern);
                ps.setString(2, pattern);
            } else {
                ps = conn.prepareStatement("SELECT * FROM Profile");
            }

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    profileList.add(new ProfileBean(
                        rs.getString("studentID"),
                        rs.getString("studentname"),
                        rs.getString("programme"),
                        rs.getString("email"),
                        rs.getString("hobbies"),
                        rs.getString("introduction")
                    ));
                }
            }
            ps.close();

            request.setAttribute("profileList", profileList);
            request.setAttribute("keyword", keyword);
            request.getRequestDispatcher("viewProfiles.jsp").forward(request, response);

        } catch (Exception e) {
            throw new ServletException("Database error during GET operation", e);
        }
    }
}