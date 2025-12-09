package com.icekacang.controller;

import com.icekacang.dao.OrderDAO;
import com.icekacang.dao.OrderTrackingDAO;
import com.icekacang.model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;

public class UpdateOrderStatusServlet extends HttpServlet {
    private OrderDAO orderDAO;
    private OrderTrackingDAO trackingDAO;

    public void init() {
        orderDAO = new OrderDAO();
        trackingDAO = new OrderTrackingDAO();
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");

        if (user == null || !"ADMIN".equals(user.getRole())) {
            response.sendRedirect("login.jsp");
            return;
        }

        int orderId = Integer.parseInt(request.getParameter("orderId"));
        String status = request.getParameter("status");

        if (orderDAO.updateOrderStatus(orderId, status)) {
            trackingDAO.addTrackingStatus(orderId, status);
        }

        response.sendRedirect("adminOrders");
    }
}
