<%@ include file="header.jsp" %>

    <% if (currentUser==null) { response.sendRedirect("login.jsp"); return; } %>

        <h2>My Profile</h2>

        <div class="profile-info">
            <p><strong>Username:</strong>
                <%= currentUser.getUsername() %>
            </p>
            <p><strong>Email:</strong>
                <%= currentUser.getEmail() %>
            </p>
            <p><strong>Role:</strong>
                <%= currentUser.getRole() %>
            </p>
            <p><strong>Address:</strong>
                <%= currentUser.getAddress() %>
            </p>
            <p><strong>Phone:</strong>
                <%= currentUser.getPhone() %>
            </p>
        </div>

        <a href="menu.jsp" class="btn">Go to Menu</a>

        <%@ include file="footer.jsp" %>