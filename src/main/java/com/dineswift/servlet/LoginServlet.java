package com.dineswift.servlet;

import com.dineswift.util.DBConnection;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

//Login Page

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String username = request.getParameter("username");
        String password = request.getParameter("password");

        try (Connection conn = DBConnection.getConnection()) {
            String sql = "SELECT user_id, username, role FROM users WHERE username=? AND password_hash=?";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, username);
            ps.setString(2, password);

            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    HttpSession session = request.getSession();
                    session.setAttribute("userId", rs.getInt("user_id"));
                    session.setAttribute("username", rs.getString("username"));
                    session.setAttribute("role", rs.getString("role"));

                    //  Redirect based on role, if admin, the page will redirect to admindashboard, if Customer, will redirect to Restaurants page
                    if ("ADMIN".equalsIgnoreCase(rs.getString("role"))) {
                        response.sendRedirect("adminDashboard.jsp");
                    } else {
                        response.sendRedirect("restaurants");
                    }
                } else {
                    HttpSession session = request.getSession();
                    session.setAttribute("error", "Invalid username or password.");
                    response.sendRedirect("login.jsp");
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
            HttpSession session = request.getSession();
            session.setAttribute("error", "Internal server error. Please try again.");
            response.sendRedirect("login.jsp");
        }
    }
}
