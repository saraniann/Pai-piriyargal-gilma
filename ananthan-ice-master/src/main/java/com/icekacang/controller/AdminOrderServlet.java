package com.icekacang.controller;

import com.icekacang.dao.OrderDAO;
import com.icekacang.model.Order;
import com.icekacang.model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.math.BigDecimal;
import java.util.List;

public class AdminOrderServlet extends HttpServlet {
    private OrderDAO orderDAO;

    public void init() {
        orderDAO = new OrderDAO();
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");

        if (user == null || !"ADMIN".equals(user.getRole())) {
            response.sendRedirect("login.jsp");
            return;
        }

        List<Order> orders = orderDAO.getAllOrders();

        BigDecimal totalSales = BigDecimal.ZERO;
        for (Order o : orders) {
            totalSales = totalSales.add(o.getTotalAmount());
        }

        request.setAttribute("orders", orders);
        request.setAttribute("totalSales", totalSales);
        request.setAttribute("orderCount", orders.size());

        request.getRequestDispatcher("adminOrders.jsp").forward(request, response);
    }
}
