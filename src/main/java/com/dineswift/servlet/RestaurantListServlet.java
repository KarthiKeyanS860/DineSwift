package com.dineswift.servlet;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.Connection;
import java.util.List;

import com.dineswift.dao.RestaurantDAO;
import com.dineswift.model.Restaurant;
import com.dineswift.util.DBConnection;


@WebServlet("/restaurants")
public class RestaurantListServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            Connection conn = DBConnection.getConnection();
            RestaurantDAO restaurantDao = new RestaurantDAO(conn);
            List<Restaurant> restaurants = restaurantDao.getAllActiveRestaurants();
            request.setAttribute("restaurants", restaurants);
            RequestDispatcher rd = request.getRequestDispatcher("restaurantList.jsp");
            rd.forward(request, response);
        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Error loading restaurants!");
        }
    }
}
