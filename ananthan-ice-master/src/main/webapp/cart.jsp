<%@ include file="header.jsp" %>
    <%@ page import="com.icekacang.model.Cart" %>
        <%@ page import="com.icekacang.model.CartItem" %>
            <%@ page import="com.icekacang.model.Topping" %>

                <h2>Shopping Cart</h2>

                <% Cart cart=(Cart) session.getAttribute("cart"); if (cart==null || cart.getItems().isEmpty()) { %>
                    <p>Your cart is empty. <a href="menu.jsp">Go to Menu</a></p>
                    <% } else { %>
                        <table>
                            <thead>
                                <tr>
                                    <th>Product</th>
                                    <th>Toppings</th>
                                    <th>Price (each)</th>
                                    <th>Quantity</th>
                                    <th>Subtotal</th>
                                    <th>Action</th>
                                </tr>
                            </thead>
                            <tbody>
                                <% int index=0; for (CartItem item : cart.getItems()) { %>
                                    <tr>
                                        <td>
                                            <%= item.getProduct().getName() %>
                                        </td>
                                        <td>
                                            <% if (item.getToppings() !=null && !item.getToppings().isEmpty()) { for
                                                (Topping t : item.getToppings()) { %>
                                                <%= t.getName() %> (+RM<%= t.getPrice() %>)<br>
                                                        <% } } else { %>
                                                            -
                                                            <% } %>
                                        </td>
                                        <td>RM <%= item.getSubtotal().divide(new
                                                java.math.BigDecimal(item.getQuantity())) %>
                                        </td>
                                        <td>
                                            <form action="cart" method="post" style="display:inline;">
                                                <input type="hidden" name="action" value="update">
                                                <input type="hidden" name="index" value="<%= index %>">
                                                <input type="number" name="quantity" value="<%= item.getQuantity() %>"
                                                    min="1" style="width: 60px;">
                                                <button type="submit" class="btn btn-secondary"
                                                    style="padding: 0.2rem 0.5rem;">Update</button>
                                            </form>
                                        </td>
                                        <td>RM <%= item.getSubtotal() %>
                                        </td>
                                        <td>
                                            <form action="cart" method="post" style="display:inline;">
                                                <input type="hidden" name="action" value="remove">
                                                <input type="hidden" name="index" value="<%= index %>">
                                                <button type="submit" class="btn btn-danger"
                                                    style="padding: 0.2rem 0.5rem;">Remove</button>
                                            </form>
                                        </td>
                                    </tr>
                                    <% index++; } %>
                            </tbody>
                        </table>

                        <div class="cart-summary">
                            <h3>Total Amount: RM <%= cart.getTotalAmount() %>
                            </h3>
                            <a href="menu.jsp" class="btn btn-secondary">Continue Shopping</a>
                            <a href="checkout.jsp" class="btn">Proceed to Checkout</a>
                        </div>
                        <% } %>

                            <%@ include file="footer.jsp" %>