package com.icekacang.controller;

import com.icekacang.dao.OrderDAO;
import com.icekacang.model.Order;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

public class PaymentServlet extends HttpServlet {
    private OrderDAO orderDAO;

    public void init() {
        orderDAO = new OrderDAO();
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String orderIdStr = request.getParameter("orderId");
        if (orderIdStr == null) {
            response.sendRedirect("menu.jsp");
            return;
        }

        int orderId = Integer.parseInt(orderIdStr);
        Order order = orderDAO.getOrderById(orderId);

        if (order != null) {
            request.setAttribute("order", order);
            request.getRequestDispatcher("payment.jsp").forward(request, response);
        } else {
            response.sendRedirect("menu.jsp");
        }
    }
}
