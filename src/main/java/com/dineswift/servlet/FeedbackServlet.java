package com.dineswift.servlet;

import com.dineswift.util.DBConnection;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import java.io.IOException;
import java.sql.*;

// Feedback page

@WebServlet("/FeedbackServlet")
public class FeedbackServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException {
        HttpSession session = request.getSession();
        Integer userId = (Integer) session.getAttribute("userId"); // Set at login
        String comments = request.getParameter("comments");
        String ratingStr = request.getParameter("rating");
        String restaurantIdStr = request.getParameter("restaurant_id");

        if (userId == null) {
        	response.sendRedirect("feedbackSuccess.jsp");

            return;
        }

        int rating = Integer.parseInt(ratingStr);
        int restaurantId = Integer.parseInt(restaurantIdStr);

        try (Connection conn = DBConnection.getConnection()) {
            String sql = "INSERT INTO feedback_reviews (user_id, restaurant_id, rating, comments, created_at) VALUES (?, ?, ?, ?, NOW())";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, userId);
            ps.setInt(2, restaurantId);
            ps.setInt(3, rating);
            ps.setString(4, comments);

            ps.executeUpdate();
            
            response.sendRedirect("feedbackSuccess.jsp");


        } catch (Exception e) {
            e.printStackTrace();
            session.setAttribute("error", "❌ Something went wrong while submitting feedback.");
            response.sendRedirect("feedbackReview.jsp");
        }
    }
}
