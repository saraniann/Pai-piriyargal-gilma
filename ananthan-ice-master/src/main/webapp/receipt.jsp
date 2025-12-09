<%@ include file="header.jsp" %>
    <%@ page import="com.icekacang.model.Order" %>
        <%@ page import="com.icekacang.model.Payment" %>

            <% Order order=(Order) request.getAttribute("order"); Payment payment=(Payment)
                request.getAttribute("payment"); if (order==null || payment==null) { response.sendRedirect("menu.jsp");
                return; } %>

                <div class="container" style="max-width: 600px; margin: 2rem auto; text-align: center;">
                    <div class="card" style="padding: 3rem; border-radius: 8px; border-top: 5px solid #28a745;">
                        <div style="color: #28a745; font-size: 4rem; margin-bottom: 1rem;">✓</div>
                        <h2>Payment Successful!</h2>
                        <p>Thank you for your order.</p>

                        <div
                            style="margin: 2rem 0; text-align: left; background: #f8f9fa; padding: 1.5rem; border-radius: 8px;">
                            <div style="display: flex; justify-content: space-between; margin-bottom: 0.5rem;">
                                <span>Order ID:</span>
                                <strong>#<%= order.getId() %></strong>
                            </div>
                            <div style="display: flex; justify-content: space-between; margin-bottom: 0.5rem;">
                                <span>Amount Paid:</span>
                                <strong>RM <%= payment.getAmount() %></strong>
                            </div>
                            <div style="display: flex; justify-content: space-between; margin-bottom: 0.5rem;">
                                <span>Bank:</span>
                                <strong>
                                    <%= payment.getBank() %>
                                </strong>
                            </div>
                            <div style="display: flex; justify-content: space-between; margin-bottom: 0.5rem;">
                                <span>Status:</span>
                                <strong style="color: #28a745;">
                                    <%= payment.getStatus() %>
                                </strong>
                            </div>
                            <div style="display: flex; justify-content: space-between;">
                                <span>Date:</span>
                                <strong>
                                    <%= payment.getPaymentDate() %>
                                </strong>
                            </div>
                        </div>

                        <div style="display: flex; gap: 1rem; justify-content: center;">
                            <a href="trackOrders" class="btn">Track Order</a>
                            <a href="menu" class="btn btn-secondary">Back to Home</a>
                        </div>
                    </div>
                </div>

                <%@ include file="footer.jsp" %>