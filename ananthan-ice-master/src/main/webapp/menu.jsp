<%@ include file="header.jsp" %>
    <%@ page import="java.util.List" %>
        <%@ page import="com.icekacang.model.Product" %>

            <h2>Our Menu</h2>

            <% String successMessage=(String) session.getAttribute("successMessage"); if (successMessage !=null) { %>
                <div class="alert success"
                    style="background-color: #d4edda; color: #155724; padding: 10px; margin-bottom: 20px; border-radius: 5px;">
                    <%= successMessage %>
                </div>
                <% session.removeAttribute("successMessage"); %>
                    <% } %>

                        <div class="product-grid">
                            <% List<Product> products = (List<Product>) request.getAttribute("products");
                                    if (products != null) {
                                    for (Product p : products) {
                                    %>
                                    <div class="product-card">
                                        <img src="<%= p.getImageUrl() %>" alt="<%= p.getName() %>"
                                            class="product-image">
                                        <div class="product-details">
                                            <div class="product-title">
                                                <%= p.getName() %>
                                            </div>
                                            <div class="product-price">RM <%= p.getBasePrice() %>
                                            </div>
                                            <p>
                                                <%= p.getDescription() %>
                                            </p>
                                            <div class="product-actions">
                                                <a href="customise?productId=<%= p.getId() %>" class="btn">Customize &
                                                    Add to
                                                    Cart</a>
                                            </div>
                                        </div>
                                    </div>
                                    <% } } else { %>
                                        <p>No products available at the moment.</p>
                                        <% } %>
                        </div>

                        <%@ include file="footer.jsp" %>