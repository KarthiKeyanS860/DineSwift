package com.dineswift.servlet;

import com.dineswift.model.CartItem;
import com.dineswift.dao.OrderDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.util.List;


//Checkout page

@WebServlet("/checkout")
public class CheckoutServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        List<CartItem> cart = (List<CartItem>) session.getAttribute("cart");

        if (cart == null || cart.isEmpty()) {
            response.sendRedirect("cart.jsp");
            return;
        }

        try {
            int restaurantId = Integer.parseInt(request.getParameter("restaurantId"));
            double total = Double.parseDouble(request.getParameter("total"));
            String address = request.getParameter("address");
            String paymentMode = request.getParameter("paymentMode");

            int userId = (session.getAttribute("userId") != null)
                    ? (int) session.getAttribute("userId")
                    : 1; // dummy fallback

            OrderDAO orderDAO = new OrderDAO();
            int orderId = orderDAO.saveOrder(restaurantId, userId, cart, address, paymentMode, total);

            if (orderId > 0) {
                session.removeAttribute("cart");
                session.removeAttribute("cartTotal");
                response.sendRedirect("orderSuccess.jsp?orderId=" + orderId);
            } else {
                response.sendRedirect("checkout.jsp?error=1");
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("checkout.jsp?error=2");
        }
    }
}
