package com.icekacang.controller;

import com.icekacang.dao.OrderDAO;
import com.icekacang.dao.OrderTrackingDAO;
import com.icekacang.model.Order;
import com.icekacang.model.OrderTracking;
import com.icekacang.model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.util.List;

public class OrderTrackingServlet extends HttpServlet {
    private OrderDAO orderDAO;
    private OrderTrackingDAO trackingDAO;

    public void init() {
        orderDAO = new OrderDAO();
        trackingDAO = new OrderTrackingDAO();
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");

        if (user == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        String orderIdStr = request.getParameter("orderId");
        if (orderIdStr != null) {
            // View specific order status
            int orderId = Integer.parseInt(orderIdStr);
            Order order = orderDAO.getOrderById(orderId);
            List<OrderTracking> history = trackingDAO.getTrackingHistory(orderId);

            request.setAttribute("order", order);
            request.setAttribute("history", history);
            request.getRequestDispatcher("order_status.jsp").forward(request, response);
        } else {
            // List all orders
            List<Order> orders = orderDAO.getOrdersByUserId(user.getId());
            request.setAttribute("orders", orders);
            request.getRequestDispatcher("track_orders.jsp").forward(request, response);
        }
    }
}
