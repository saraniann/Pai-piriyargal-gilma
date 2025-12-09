<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ page import="com.icekacang.model.User" %>
        <% User currentUser=(User) session.getAttribute("user"); %>
            <!DOCTYPE html>
            <html>

            <head>
                <meta charset="UTF-8">
                <title>Ice Kacang & Cendol Shop</title>
                <link rel="stylesheet" type="text/css" href="css/style.css">
                <meta name="viewport" content="width=device-width, initial-scale=1.0">
            </head>

            <body>
                <header>
                    <nav>
                        <div class="logo">Ice Kacang Shop</div>
                        <ul class="nav-links">
                            <li><a href="index.jsp">Home</a></li>
                            <li><a href="menu">Menu</a></li>
                            <% if (currentUser !=null) { %>
                                <li><a href="cart.jsp">Cart</a></li>
                                <li><a href="profile.jsp">Profile (<%= currentUser.getUsername() %>)</a></li>
                                <% if ("ADMIN".equals(currentUser.getRole())) { %>
                                    <li><a href="adminOrders">Admin</a></li>
                                    <% } %>
                                        <li><a href="logout">Logout</a></li>
                                        <% } else { %>
                                            <li><a href="login.jsp">Login</a></li>
                                            <li><a href="register.jsp">Register</a></li>
                                            <% } %>
                        </ul>
                    </nav>
                </header>
                <div class="container">