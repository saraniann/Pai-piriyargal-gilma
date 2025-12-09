<%@ include file="header.jsp" %>
    <%@ page import="com.icekacang.model.Product" %>
        <%@ page import="com.icekacang.model.Topping" %>
            <%@ page import="java.util.List" %>

                <% Product product=(Product) request.getAttribute("product"); List<Topping> toppings = (List<Topping>)
                        request.getAttribute("toppings");
                        if (product == null) {
                        response.sendRedirect("menu");
                        return;
                        }
                        %>

                        <h2>Customize Your <%= product.getName() %>
                        </h2>

                        <div style="display: flex; gap: 2rem; flex-wrap: wrap;">
                            <div style="flex: 1; min-width: 300px;">
                                <img src="<%= product.getImageUrl() %>" alt="<%= product.getName() %>"
                                    style="width: 100%; border-radius: 8px;">
                                <p class="mt-2">
                                    <%= product.getDescription() %>
                                </p>
                            </div>

                            <div style="flex: 1; min-width: 300px;">
                                <form action="cart" method="post" id="customiseForm">
                                    <input type="hidden" name="action" value="add">
                                    <input type="hidden" name="productId" value="<%= product.getId() %>">

                                    <h3>Base Price: RM <span id="basePrice">
                                            <%= product.getBasePrice() %>
                                        </span></h3>

                                    <h4>Select Toppings:</h4>
                                    <div class="toppings-list">
                                        <% if (toppings !=null) { for (Topping t : toppings) { %>
                                            <div class="topping-item">
                                                <label>
                                                    <input type="checkbox" name="toppingId" value="<%= t.getId() %>"
                                                        data-price="<%= t.getPrice() %>" onchange="updateTotal()">
                                                    <%= t.getName() %>
                                                </label>
                                                <span>+ RM <%= t.getPrice() %></span>
                                            </div>
                                            <% } } %>
                                    </div>

                                    <div class="form-group mt-2">
                                        <label for="quantity">Quantity:</label>
                                        <input type="number" id="quantity" name="quantity" value="1" min="1"
                                            onchange="updateTotal()">
                                    </div>

                                    <div class="cart-summary">
                                        <h3>Total: RM <span id="totalPrice">
                                                <%= product.getBasePrice() %>
                                            </span></h3>
                                        <button type="submit" class="btn" id="addToCartBtn">Add to Cart</button>
                                    </div>
                                </form>
                            </div>
                        </div>

                        <script>
                            function updateTotal() {
                                const basePrice = parseFloat(document.getElementById('basePrice').innerText);
                                const quantity = parseInt(document.getElementById('quantity').value);

                                let toppingsTotal = 0;
                                const checkboxes = document.querySelectorAll('input[name="toppingId"]:checked');
                                checkboxes.forEach((checkbox) => {
                                    toppingsTotal += parseFloat(checkbox.getAttribute('data-price'));
                                });

                                const total = (basePrice + toppingsTotal) * quantity;
                                document.getElementById('totalPrice').innerText = total.toFixed(2);
                            }
                        </script>

                        <%@ include file="footer.jsp" %>