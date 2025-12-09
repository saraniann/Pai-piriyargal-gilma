package com.icekacang.controller;

import com.icekacang.dao.OrderDAO;
import com.icekacang.dao.PaymentDAO;
import com.icekacang.model.Order;
import com.icekacang.model.Payment;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.math.BigDecimal;
import java.sql.Timestamp;

public class PaymentConfirmServlet extends HttpServlet {
    private OrderDAO orderDAO;
    private PaymentDAO paymentDAO;

    public void init() {
        orderDAO = new OrderDAO();
        paymentDAO = new PaymentDAO();
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String orderIdStr = request.getParameter("orderId");
        String bank = request.getParameter("bank");
        String action = request.getParameter("action");

        if (orderIdStr == null || bank == null) {
            response.sendRedirect("menu.jsp");
            return;
        }

        int orderId = Integer.parseInt(orderIdStr);
        Order order = orderDAO.getOrderById(orderId);

        if ("login".equals(action)) {
            // Show confirmation page
            request.setAttribute("order", order);
            request.setAttribute("bank", bank);
            request.getRequestDispatcher("payment_confirm.jsp").forward(request, response);
        } else if ("confirm".equals(action)) {
            // Process payment
            Payment payment = new Payment();
            payment.setOrderId(orderId);
            payment.setAmount(order.getTotalAmount());
            payment.setBank(bank);
            payment.setStatus("Paid");

            paymentDAO.createPayment(payment);
            orderDAO.updatePaymentStatus(orderId, "Paid");
            orderDAO.updateOrderStatus(orderId, "Preparing Order"); // Auto-update status

            request.setAttribute("payment", payment);
            request.setAttribute("order", order);
            request.getRequestDispatcher("receipt.jsp").forward(request, response);
        }
    }
}
