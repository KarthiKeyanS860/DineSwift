package com.dineswift.servlet;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.List;

import com.dineswift.dao.MenuDAO;
import com.dineswift.model.Menu;



@WebServlet("/menu")   
public class MenuListServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String restaurantIdStr = request.getParameter("restaurantId");
        if (restaurantIdStr == null || restaurantIdStr.isEmpty()) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Restaurant ID is required.");
            return;
        }

        int restaurantId = Integer.parseInt(restaurantIdStr);
        MenuDAO menuDAO = new MenuDAO();
        List<Menu> menuList = menuDAO.getMenusByRestaurantId(restaurantId);

        request.setAttribute("menuList", menuList);
        RequestDispatcher dispatcher = request.getRequestDispatcher("menuList.jsp");
        dispatcher.forward(request, response);
    }
}
