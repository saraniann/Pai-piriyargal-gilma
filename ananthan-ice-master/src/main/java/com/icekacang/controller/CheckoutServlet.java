package com.icekacang.controller;

import com.icekacang.dao.OrderDAO;
import com.icekacang.model.Cart;
import com.icekacang.model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;

public class CheckoutServlet extends HttpServlet {
    private OrderDAO orderDAO;

    public void init() {
        orderDAO = new OrderDAO();
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        Cart cart = (Cart) session.getAttribute("cart");

        if (user == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        if (cart == null || cart.getItems().isEmpty()) {
            response.sendRedirect("menu.jsp");
            return;
        }

        String shippingAddress = request.getParameter("address");
        if (shippingAddress == null || shippingAddress.trim().isEmpty()) {
            shippingAddress = user.getAddress(); // Default to user address
        }

        int orderId = orderDAO.createOrder(user, cart, shippingAddress);

        if (orderId > 0) {
            cart.clear(); // Clear cart after successful order
            response.sendRedirect("payment?orderId=" + orderId);
        } else {
            request.setAttribute("error", "Order processing failed. Please try again.");
            request.getRequestDispatcher("checkout.jsp").forward(request, response);
        }
    }
}
