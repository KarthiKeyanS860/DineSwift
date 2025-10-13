package com.dineswift.servlet;

import com.dineswift.model.CartItem;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.util.ArrayList;
import java.util.List;


//Cart page

@WebServlet("/cart")
public class CartServlet extends HttpServlet {

    @SuppressWarnings("unchecked")
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        List<CartItem> cart = (List<CartItem>) session.getAttribute("cart");

        if (cart == null) {
            cart = new ArrayList<>();
            session.setAttribute("cart", cart);
        }

        String action = request.getParameter("action");

        if ("add".equals(action)) {
            int menuId = Integer.parseInt(request.getParameter("menuId"));
            String name = request.getParameter("name");
            double price = Double.parseDouble(request.getParameter("price"));
            String imagePath = request.getParameter("imagePath");

            boolean itemExists = false;
            for (CartItem item : cart) {
                if (item.getMenuId() == menuId) {
                    item.setQuantity(item.getQuantity() + 1);
                    itemExists = true;
                    break;
                }
            }
            if (!itemExists) {
                CartItem newItem = new CartItem(menuId, name, price, 1, imagePath);
                cart.add(newItem);
            }
        } else if ("remove".equals(action)) {
            int menuId = Integer.parseInt(request.getParameter("menuId"));
            cart.removeIf(item -> item.getMenuId() == menuId);
        } else if ("increase".equals(action)) {
            int menuId = Integer.parseInt(request.getParameter("menuId"));
            for (CartItem item : cart) {
                if (item.getMenuId() == menuId) {
                    item.setQuantity(item.getQuantity() + 1);
                    break;
                }
            }
        } else if ("decrease".equals(action)) {
            int menuId = Integer.parseInt(request.getParameter("menuId"));
            for (CartItem item : cart) {
                if (item.getMenuId() == menuId) {
                    if (item.getQuantity() > 1) {
                        item.setQuantity(item.getQuantity() - 1);
                    } else {
                        cart.remove(item);
                    }
                    break;
                }
            }
        } else if ("clear".equals(action)) {
            cart.clear();
        }

        session.setAttribute("cart", cart);

        
     
        String requestedWith = request.getHeader("X-Requested-With");
        if ("XMLHttpRequest".equals(requestedWith)) {
            response.setContentType("application/json");

            // Calculate total quantity across all items
            int totalCount = 0;
            for (CartItem item : cart) {
                totalCount += item.getQuantity();
            }

            response.getWriter().write("{\"status\":\"success\",\"cartSize\":" + totalCount + "}");
        } else {
            response.sendRedirect("cart.jsp");
        }

    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher("cart.jsp").forward(request, response);
    }
}
