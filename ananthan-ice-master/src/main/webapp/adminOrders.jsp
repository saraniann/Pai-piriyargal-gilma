<%@ include file="header.jsp" %>
    <%@ page import="com.icekacang.model.Order" %>
        <%@ page import="java.util.List" %>
            <%@ page import="java.math.BigDecimal" %>

                <% if (currentUser==null || !"ADMIN".equals(currentUser.getRole())) {
                    response.sendRedirect("login.jsp"); return; } %>

                    <h2>Admin Dashboard - Order Management</h2>

                    <div class="row" style="display: flex; gap: 2rem; margin-bottom: 2rem;">
                        <div class="card" style="background: #e3f2fd; padding: 1rem; border-radius: 8px; flex: 1;">
                            <h3>Total Orders</h3>
                            <p style="font-size: 2rem; font-weight: bold;">
                                <%= request.getAttribute("orderCount") %>
                            </p>
                        </div>
                        <div class="card" style="background: #e8f5e9; padding: 1rem; border-radius: 8px; flex: 1;">
                            <h3>Total Sales</h3>
                            <p style="font-size: 2rem; font-weight: bold;">RM <%= request.getAttribute("totalSales") %>
                                    <%@ include file="header.jsp" %>
                                        <%@ page import="com.icekacang.model.Order" %>
                                            <%@ page import="java.util.List" %>
                                                <%@ page import="java.math.BigDecimal" %>

                                                    <% if (currentUser==null || !"ADMIN".equals(currentUser.getRole()))
                                                        { response.sendRedirect("login.jsp"); return; } %>

                                                        <h2>Admin Dashboard - Order Management</h2>

                                                        <div class="row"
                                                            style="display: flex; gap: 2rem; margin-bottom: 2rem;">
                                                            <div class="card"
                                                                style="background: #e3f2fd; padding: 1rem; border-radius: 8px; flex: 1;">
                                                                <h3>Total Orders</h3>
                                                                <p style="font-size: 2rem; font-weight: bold;">
                                                                    <%= request.getAttribute("orderCount") %>
                                                                </p>
                                                            </div>
                                                            <div class="card"
                                                                style="background: #e8f5e9; padding: 1rem; border-radius: 8px; flex: 1;">
                                                                <h3>Total Sales</h3>
                                                                <p style="font-size: 2rem; font-weight: bold;">RM <%=
                                                                        request.getAttribute("totalSales") %>
                                                                </p>
                                                            </div>
                                                        </div>

                                                        <h3>Recent Orders</h3>

                                                        <table>
                                                            <thead>
                                                                <tr>
                                                                    <th>Order ID</th>
                                                                    <th>Customer</th>
                                                                    <th>Date</th>
                                                                    <th>Total</th>
                                                                    <th>Payment</th>
                                                                    <th>Status</th>
                                                                    <th>Action</th>
                                                                </tr>
                                                            </thead>
                                                            <tbody>
                                                                <% List<Order> orders = (List<Order>)
                                                                        request.getAttribute("orders");
                                                                        if (orders != null) {
                                                                        for (Order o : orders) {
                                                                        %>
                                                                        <tr>
                                                                            <td>#<%= o.getId() %>
                                                                            </td>
                                                                            <td>
                                                                                <%= o.getUsername() %>
                                                                            </td>
                                                                            <td>
                                                                                <%= o.getOrderDate() %>
                                                                            </td>
                                                                            <td>RM <%= o.getTotalAmount() %>
                                                                            </td>
                                                                            <td>
                                                                                <span class="badge"
                                                                                    style="background: <%= "
                                                                                    Paid".equals(o.getPaymentStatus())
                                                                                    ? "#d4edda" : "#fff3cd" %>; color:
                                                                                    <%= "Paid"
                                                                                        .equals(o.getPaymentStatus())
                                                                                        ? "#155724" : "#856404" %>;
                                                                                        padding: 4px 8px; border-radius:
                                                                                        4px;">
                                                                                        <%= o.getPaymentStatus() !=null
                                                                                            ? o.getPaymentStatus()
                                                                                            : "Unpaid" %>
                                                                                </span>
                                                                            </td>
                                                                            <td>
                                                                                <span class="badge"
                                                                                    style="padding: 4px 8px; border-radius: 4px; background: #eee;">
                                                                                    <%= o.getStatus() %>
                                                                                </span>
                                                                            </td>
                                                                            <td>
                                                                                <form action="updateOrderStatus"
                                                                                    method="post"
                                                                                    style="display: flex; gap: 5px;">
                                                                                    <input type="hidden" name="orderId"
                                                                                        value="<%= o.getId() %>">
                                                                                    <select name="status">
                                                                                        <option value="Order Placed"
                                                                                            <%="Order Placed"
                                                                                            .equals(o.getStatus())
                                                                                            ? "selected" : "" %>>Order
                                                                                            Placed</option>
                                                                                        <option value="Preparing Order"
                                                                                            <%="Preparing Order"
                                                                                            .equals(o.getStatus())
                                                                                            ? "selected" : "" %>
                                                                                            >Preparing</option>
                                                                                        <option value="Ready for Pickup"
                                                                                            <%="Ready for Pickup"
                                                                                            .equals(o.getStatus())
                                                                                            ? "selected" : "" %>>Ready
                                                                                        </option>
                                                                                        <option value="Out for Delivery"
                                                                                            <%="Out for Delivery"
                                                                                            .equals(o.getStatus())
                                                                                            ? "selected" : "" %>>Out for
                                                                                            Delivery</option>
                                                                                        <option value="Completed"
                                                                                            <%="Completed"
                                                                                            .equals(o.getStatus())
                                                                                            ? "selected" : "" %>
                                                                                            >Completed</option>
                                                                                    </select>
                                                                                    <button type="submit"
                                                                                        class="btn btn-secondary"
                                                                                        style="padding: 2px 8px; font-size: 0.8rem;">Update</button>
                                                                                </form>
                                                                            </td>
                                                                        </tr>
                                                                        <% } } %>
                                                            </tbody>
                                                        </table>

                                                        <%@ include file="footer.jsp" %>