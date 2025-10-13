package com.dineswift.servlet;

import com.dineswift.util.DBConnection;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.WebServlet;
import java.io.IOException;
import java.sql.*;


// This will redirect to admin page
@WebServlet("/admin")  
public class AdminServlet extends HttpServlet {
	@Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		String action = request.getParameter("action");

		try (Connection conn = DBConnection.getConnection()) {
			if ("add".equals(action)) {
				String sql = "INSERT INTO restaurants (name, cuisine_type, phone, address, delivery_time_minutes, rating, image_path) VALUES (?,?,?,?,?,?,?)";
				PreparedStatement ps = conn.prepareStatement(sql);
				ps.setString(1, request.getParameter("name"));
				ps.setString(2, request.getParameter("cuisine"));
				ps.setString(3, request.getParameter("phone"));
				ps.setString(4, request.getParameter("address"));
				ps.setInt(5, Integer.parseInt(request.getParameter("delivery")));
				ps.setDouble(6, Double.parseDouble(request.getParameter("rating")));
				ps.setString(7, request.getParameter("imagePath"));
				ps.executeUpdate();
				response.sendRedirect("adminDashboard.jsp");

			} else if ("edit".equals(action)) {
				String sql = "UPDATE restaurants SET name=?, cuisine_type=?, phone=?, address=?, delivery_time_minutes=?, rating=?, image_path=? WHERE restaurant_id=?";
				PreparedStatement ps = conn.prepareStatement(sql);
				ps.setString(1, request.getParameter("name"));
				ps.setString(2, request.getParameter("cuisine"));
				ps.setString(3, request.getParameter("phone"));
				ps.setString(4, request.getParameter("address"));
				ps.setInt(5, Integer.parseInt(request.getParameter("delivery")));
				ps.setDouble(6, Double.parseDouble(request.getParameter("rating")));
				ps.setString(7, request.getParameter("imagePath"));
				ps.setInt(8, Integer.parseInt(request.getParameter("id")));
				ps.executeUpdate();
				response.sendRedirect("adminDashboard.jsp");

			} else if ("delete".equals(action)) {
				String sql = "DELETE FROM restaurants WHERE restaurant_id=?";
				PreparedStatement ps = conn.prepareStatement(sql);
				ps.setInt(1, Integer.parseInt(request.getParameter("id")));
				ps.executeUpdate();
				response.sendRedirect("adminDashboard.jsp");  
			}
			else {
				response.sendRedirect("error.jsp");
			}
		} catch (Exception e) {
			e.printStackTrace();
			response.sendRedirect("error.jsp");
		}
	}
}
