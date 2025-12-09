package com.icekacang.controller;

import com.icekacang.dao.ProductDAO;
import com.icekacang.dao.ToppingDAO;
import com.icekacang.model.Product;
import com.icekacang.model.Topping;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

public class ToppingServlet extends HttpServlet {
    private ProductDAO productDAO;
    private ToppingDAO toppingDAO;

    public void init() {
        productDAO = new ProductDAO();
        toppingDAO = new ToppingDAO();
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String productIdStr = request.getParameter("productId");
        if (productIdStr != null) {
            int productId = Integer.parseInt(productIdStr);
            Product product = productDAO.getProductById(productId);
            List<Topping> toppings = toppingDAO.getAllToppings();

            request.setAttribute("product", product);
            request.setAttribute("toppings", toppings);
            request.getRequestDispatcher("customise.jsp").forward(request, response);
        } else {
            response.sendRedirect("menu.jsp");
        }
    }
}
