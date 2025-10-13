package com.dineswift.servlet;

import com.dineswift.dao.OrderDAO;
import com.dineswift.model.CartItem;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.util.List;



@WebServlet("/order")
public class OrderServlet extends HttpServlet {

    @SuppressWarnings("unchecked")
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        List<CartItem> cart = (List<CartItem>) session.getAttribute("cart");

        if (cart == null || cart.isEmpty()) {
            response.sendRedirect("cart.jsp");
            return;
        }

        String address = request.getParameter("address");
        String paymentMode = request.getParameter("paymentMode");

        
        Integer userId = (Integer) session.getAttribute("userId");
        Integer restaurantId = (Integer) session.getAttribute("restaurantId");

        if (userId == null || restaurantId == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        // Calculate total
        double total = 0.0;
        for (CartItem item : cart) {
            total += item.getPrice() * item.getQuantity();
        }

        // Save to DB using OrderDAO
        OrderDAO orderDAO = new OrderDAO();
        int orderId = orderDAO.saveOrder(userId, restaurantId, cart, address, paymentMode, total);

        // Clear cart after order
        session.removeAttribute("cart");

        // Store order confirmation details in session
        session.setAttribute("orderId", orderId);
        session.setAttribute("orderAddress", address);
        session.setAttribute("orderPaymentMode", paymentMode);
        session.setAttribute("orderTotal", total);

        // Redirect to confirmation page
        response.sendRedirect("orderSuccess.jsp");
    }
}
