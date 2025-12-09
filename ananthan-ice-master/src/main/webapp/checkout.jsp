<%@ include file="header.jsp" %>
    <%@ page import="com.icekacang.model.Cart" %>

        <% if (currentUser==null) { response.sendRedirect("login.jsp"); return; } Cart cart=(Cart)
            session.getAttribute("cart"); if (cart==null || cart.getItems().isEmpty()) {
            response.sendRedirect("menu.jsp"); return; } %>

            <h2>Checkout</h2>

            <% String error=(String) request.getAttribute("error"); if (error !=null) { %>
                <div class="alert alert-danger">
                    <%= error %>
                </div>
                <% } %>

                    <div style="display: flex; gap: 2rem; flex-wrap: wrap;">
                        <div style="flex: 1;">
                            <h3>Order Summary</h3>
                            <p>Total Items: <%= cart.getItems().size() %>
                            </p>
                            <p class="total-price">Total Amount: RM <%= cart.getTotalAmount() %>
                            </p>
                        </div>

                        <div style="flex: 1;">
                            <h3>Shipping Details</h3>
                            <form action="checkout" method="post">
                                <div class="form-group">
                                    <label for="name">Name:</label>
                                    <input type="text" id="name" value="<%= currentUser.getUsername() %>" disabled>
                                </div>

                                <div class="form-group">
                                    <label for="address">Shipping Address:</label>
                                    <textarea id="address" name="address" rows="4"
                                        required><%= currentUser.getAddress() %></textarea>
                                </div>

                                <button type="submit" class="btn">Place Order</button>
                            </form>
                        </div>
                    </div>

                    <%@ include file="footer.jsp" %>