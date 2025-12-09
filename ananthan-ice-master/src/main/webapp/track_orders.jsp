<%@ include file="header.jsp" %>
    <%@ page import="com.icekacang.model.Order" %>
        <%@ page import="java.util.List" %>

            <div class="container">
                <h2>My Orders</h2>

                <% List<Order> orders = (List<Order>) request.getAttribute("orders");
                        if (orders != null && !orders.isEmpty()) { %>

                        <div class="order-list">
                            <% for (Order o : orders) { %>
                                <div class="card"
                                    style="margin-bottom: 1rem; padding: 1.5rem; display: flex; justify-content: space-between; align-items: center;">
                                    <div>
                                        <h3>Order #<%= o.getId() %>
                                        </h3>
                                        <p style="color: #666; font-size: 0.9rem;">
                                            <%= o.getOrderDate() %>
                                        </p>
                                        <p>Total: <strong>RM <%= o.getTotalAmount() %></strong></p>
                                    </div>

                                    <div style="text-align: right;">
                                        <div style="margin-bottom: 0.5rem;">
                                            <span class="badge" style="background: <%= "
                                                Paid".equals(o.getPaymentStatus()) ? "#d4edda" : "#fff3cd" %>; color:
                                                <%= "Paid" .equals(o.getPaymentStatus()) ? "#155724" : "#856404" %>;
                                                    padding: 4px 8px; border-radius: 4px;">
                                                    <%= o.getPaymentStatus() !=null ? o.getPaymentStatus() : "Unpaid" %>
                                            </span>
                                        </div>
                                        <div style="margin-bottom: 1rem;">
                                            Status: <strong>
                                                <%= o.getStatus() %>
                                            </strong>
                                        </div>

                                        <% if ("Unpaid".equals(o.getPaymentStatus()) || o.getPaymentStatus()==null) { %>
                                            <a href="payment?orderId=<%= o.getId() %>" class="btn"
                                                style="background-color: #28a745; padding: 5px 10px; font-size: 0.9rem;">Pay
                                                Now</a>
                                            <% } %>
                                                <a href="trackOrders?orderId=<%= o.getId() %>" class="btn btn-secondary"
                                                    style="padding: 5px 10px; font-size: 0.9rem;">Track Details</a>
                                    </div>
                                </div>
                                <% } %>
                        </div>

                        <% } else { %>
                            <p>You haven't placed any orders yet.</p>
                            <a href="menu" class="btn">Browse Menu</a>
                            <% } %>
            </div>

            <%@ include file="footer.jsp" %>