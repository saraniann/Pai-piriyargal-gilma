<%@ include file="header.jsp" %>

    <h2>Register</h2>

    <% String error=(String) request.getAttribute("error"); if (error !=null) { %>
        <div class="alert alert-danger">
            <%= error %>
        </div>
        <% } %>

            <form action="register" method="post">
                <div class="form-group">
                    <label for="username">Username:</label>
                    <input type="text" id="username" name="username" required>
                </div>

                <div class="form-group">
                    <label for="password">Password:</label>
                    <input type="password" id="password" name="password" required>
                </div>

                <div class="form-group">
                    <label for="email">Email:</label>
                    <input type="email" id="email" name="email" required>
                </div>

                <div class="form-group">
                    <label for="address">Address:</label>
                    <textarea id="address" name="address" rows="3"></textarea>
                </div>

                <div class="form-group">
                    <label for="phone">Phone:</label>
                    <input type="text" id="phone" name="phone">
                </div>

                <button type="submit">Register</button>
            </form>

            <p>Already have an account? <a href="login.jsp">Login here</a></p>

            <%@ include file="footer.jsp" %>