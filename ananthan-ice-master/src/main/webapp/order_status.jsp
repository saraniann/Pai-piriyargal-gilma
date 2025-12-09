<%@ include file="header.jsp" %>
    <%@ page import="com.icekacang.model.Order" %>
        <%@ page import="com.icekacang.model.OrderTracking" %>
            <%@ page import="java.util.List" %>

                <% Order order=(Order) request.getAttribute("order"); List<OrderTracking> history = (List<OrderTracking>
                        ) request.getAttribute("history");
                        if (order == null) { response.sendRedirect("trackOrders"); return; }
                        %>

                        <div class="container">
                            <a href="trackOrders" style="display: inline-block; margin-bottom: 1rem;">&larr; Back to
                                Orders</a>

                            <h2>Tracking Order #<%= order.getId() %>
                            </h2>

                            <div class="row" style="display: flex; gap: 2rem;">
                                <div style="flex: 1;">
                                    <div class="card" style="padding: 1.5rem;">
                                        <h3>Order Details</h3>
                                        <p><strong>Date:</strong>
                                            <%= order.getOrderDate() %>
                                        </p>
                                        <p><strong>Total:</strong> RM <%= order.getTotalAmount() %>
                                        </p>
                                        <p><strong>Payment:</strong>
                                            <%= order.getPaymentStatus() !=null ? order.getPaymentStatus() : "Unpaid" %>
                                        </p>
                                        <p><strong>Current Status:</strong> <span
                                                style="font-weight: bold; color: #0056b3;">
                                                <%= order.getStatus() %>
                                            </span></p>
                                        <p><strong>Shipping Address:</strong><br>
                                            <%= order.getShippingAddress() %>
                                        </p>
                                    </div>
                                </div>

                                <div style="flex: 2;">
                                    <div class="card" style="padding: 1.5rem;">
                                        <h3>Tracking History</h3>

                                        <% if (history !=null && !history.isEmpty()) { %>
                                            <div class="timeline"
                                                style="margin-top: 1rem; border-left: 2px solid #ddd; padding-left: 1.5rem;">
                                                <% for (OrderTracking t : history) { %>
                                                    <div class="timeline-item"
                                                        style="position: relative; margin-bottom: 1.5rem;">
                                                        <div
                                                            style="position: absolute; left: -29px; top: 0; width: 12px; height: 12px; background: #0056b3; border-radius: 50%; border: 2px solid white;">
                                                        </div>
                                                        <div style="font-weight: bold;">
                                                            <%= t.getStatus() %>
                                                        </div>
                                                        <div style="color: #666; font-size: 0.85rem;">
                                                            <%= t.getUpdatedAt() %>
                                                        </div>
                                                    </div>
                                                    <% } %>
                                            </div>
                                            <% } else { %>
                                                <p>No tracking updates yet.</p>
                                                <% } %>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <%@ include file="footer.jsp" %>