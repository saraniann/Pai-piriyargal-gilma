<%@ include file="header.jsp" %>
    <%@ page import="com.icekacang.model.Order" %>

        <% Order order=(Order) request.getAttribute("order"); if (order==null) { response.sendRedirect("menu.jsp");
            return; } %>

            <div class="container" style="max-width: 600px; margin: 2rem auto;">
                <h2>Payment Gateway Simulation</h2>

                <div class="card" style="padding: 2rem; border: 1px solid #ddd; border-radius: 8px;">
                    <h3>Order Summary</h3>
                    <p><strong>Order ID:</strong> #<%= order.getId() %>
                    </p>
                    <p><strong>Total Amount:</strong> RM <%= order.getTotalAmount() %>
                    </p>

                    <form action="bankLogin" method="post" style="margin-top: 2rem;">
                        <input type="hidden" name="orderId" value="<%= order.getId() %>">

                        <div class="form-group">
                            <label for="bank">Select Bank:</label>
                            <select name="bank" id="bank" required
                                style="width: 100%; padding: 10px; margin-bottom: 1rem;">
                                <option value="">-- Choose Bank --</option>
                                <option value="Maybank2U">Maybank2U</option>
                                <option value="CIMB Clicks">CIMB Clicks</option>
                                <option value="RHB Now">RHB Now</option>
                                <option value="Public Bank Online">Public Bank Online</option>
                                <option value="Hong Leong Connect">Hong Leong Connect</option>
                            </select>
                        </div>

                        <button type="submit" class="btn" style="width: 100%; background-color: #28a745;">Proceed to
                            Pay</button>
                    </form>
                </div>
            </div>

            <%@ include file="footer.jsp" %>