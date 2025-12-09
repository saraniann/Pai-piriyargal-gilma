package com.icekacang.controller;

import com.icekacang.dao.ProductDAO;
import com.icekacang.dao.ToppingDAO;
import com.icekacang.model.Cart;
import com.icekacang.model.CartItem;
import com.icekacang.model.Product;
import com.icekacang.model.Topping;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

public class CartServlet extends HttpServlet {
    private ProductDAO productDAO;
    private ToppingDAO toppingDAO;

    public void init() {
        productDAO = new ProductDAO();
        toppingDAO = new ToppingDAO();
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        Cart cart = (Cart) session.getAttribute("cart");
        if (cart == null) {
            cart = new Cart();
            session.setAttribute("cart", cart);
        }

        String action = request.getParameter("action");

        if ("add".equals(action)) {
            int productId = Integer.parseInt(request.getParameter("productId"));
            int quantity = Integer.parseInt(request.getParameter("quantity"));
            String[] toppingIds = request.getParameterValues("toppingId");

            Product product = productDAO.getProductById(productId);
            List<Topping> toppings = new ArrayList<>();
            if (toppingIds != null) {
                for (String tId : toppingIds) {
                    toppings.add(toppingDAO.getToppingById(Integer.parseInt(tId)));
                }
            }

            CartItem item = new CartItem(product, toppings, quantity);
            cart.addItem(item);
            session.setAttribute("successMessage", "Item added to cart successfully!");
            response.sendRedirect("menu");
        } else if ("remove".equals(action)) {
            int index = Integer.parseInt(request.getParameter("index"));
            cart.removeItem(index);
            response.sendRedirect("cart.jsp");
        } else if ("update".equals(action)) {
            int index = Integer.parseInt(request.getParameter("index"));
            int quantity = Integer.parseInt(request.getParameter("quantity"));
            cart.updateQuantity(index, quantity);
            response.sendRedirect("cart.jsp");
        }
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.sendRedirect("cart.jsp");
    }
}
