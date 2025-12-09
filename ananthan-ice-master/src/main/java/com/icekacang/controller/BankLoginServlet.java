package com.icekacang.controller;

import com.icekacang.dao.OrderDAO;
import com.icekacang.model.Order;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

public class BankLoginServlet extends HttpServlet {
    private OrderDAO orderDAO;

    public void init() {
        orderDAO = new OrderDAO();
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String orderIdStr = request.getParameter("orderId");
        String bank = request.getParameter("bank");

        if (orderIdStr == null || bank == null) {
            response.sendRedirect("menu.jsp");
            return;
        }

        int orderId = Integer.parseInt(orderIdStr);
        Order order = orderDAO.getOrderById(orderId);

        request.setAttribute("order", order);
        request.setAttribute("bank", bank);
        request.getRequestDispatcher("bank_login.jsp").forward(request, response);
    }
}
