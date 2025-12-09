<%@ include file="header.jsp" %>

    <div class="text-center">
        <h2 style="color: green;">Order Placed Successfully!</h2>
        <p>Thank you for your order.</p>
        <p>Your Order ID is: <strong>#<%= request.getParameter("orderId") %></strong></p>

        <img src="https://via.placeholder.com/200x200?text=Thank+You" alt="Thank You" style="margin: 2rem 0;">

        <div>
            <a href="menu.jsp" class="btn">Order More</a>
            <a href="profile.jsp" class="btn btn-secondary">View Profile</a>
        </div>
    </div>

    <%@ include file="footer.jsp" %>