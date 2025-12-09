<%@ include file="header.jsp" %>

    <h2>Login</h2>

    <% String error=(String) request.getAttribute("error"); if (error !=null) { %>
        <div class="alert alert-danger">
            <%= error %>
        </div>
        <% } String success=request.getParameter("success"); if ("registered".equals(success)) { %>
            <div class="alert alert-success">Registration successful! Please login.</div>
            <% } String logout=request.getParameter("logout"); if ("true".equals(logout)) { %>
                <div class="alert alert-success">You have been logged out.</div>
                <% } %>

                    <form action="login" method="post">
                        <div class="form-group">
                            <label for="username">Username:</label>
                            <input type="text" id="username" name="username" required>
                        </div>

                        <div class="form-group">
                            <label for="password">Password:</label>
                            <input type="password" id="password" name="password" required>
                        </div>

                        <button type="submit">Login</button>
                    </form>

                    <p>Don't have an account? <a href="register.jsp">Register here</a></p>

                    <%@ include file="footer.jsp" %>