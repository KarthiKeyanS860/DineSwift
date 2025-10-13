package com.dineswift.servlet;

import com.dineswift.dao.OrderDAO;
import com.dineswift.model.CartItem;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.List;

public class PlaceOrderServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        HttpSession session = request.getSession();

        @SuppressWarnings("unchecked")
        List<CartItem> cart = (List<CartItem>) session.getAttribute("cart");

        if (cart == null || cart.isEmpty()) {
            response.sendRedirect("cart.jsp");
            return;
        }

        int userId = (int) session.getAttribute("userId");  // make sure userId is stored in session at login
        int restaurantId = (int) session.getAttribute("restaurantId"); // set this when user selects a restaurant
        String address = request.getParameter("address");
        String paymentMode = request.getParameter("paymentMode");
        double total = (session.getAttribute("cartTotal") != null) 
                        ? (Double) session.getAttribute("cartTotal") : 0.0;

        //  Save order to DB
        OrderDAO orderDAO = new OrderDAO();
        int orderId = orderDAO.saveOrder(userId, restaurantId, cart, address, paymentMode, total);

        if (orderId > 0) {
            // Clear cart
            session.removeAttribute("cart");
            session.removeAttribute("cartTotal");
            request.setAttribute("orderId", orderId);
            request.setAttribute("address", address);
            request.setAttribute("paymentMode", paymentMode);
            request.setAttribute("total", total);
            request.setAttribute("restaurantId", restaurantId);

            RequestDispatcher dispatcher = request.getRequestDispatcher("orderSuccess.jsp");
            dispatcher.forward(request, response);
        } else {
            
            response.sendRedirect("cart.jsp?error=OrderFailed");
        }
    }
}
