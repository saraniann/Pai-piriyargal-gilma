<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <!DOCTYPE html>
    <html>

    <head>
        <meta charset="UTF-8">
        <title>Bank Login - <%= request.getAttribute("bank") %>
        </title>
        <style>
            body {
                font-family: Arial, sans-serif;
                background-color: #f4f4f4;
                display: flex;
                justify-content: center;
                align-items: center;
                height: 100vh;
                margin: 0;
            }

            .login-box {
                background: white;
                padding: 2rem;
                border-radius: 8px;
                box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
                width: 350px;
            }

            .bank-logo {
                text-align: center;
                margin-bottom: 1.5rem;
                font-weight: bold;
                font-size: 1.5rem;
                color: #333;
            }

            .form-group {
                margin-bottom: 1rem;
            }

            .form-group label {
                display: block;
                margin-bottom: 0.5rem;
            }

            .form-group input {
                width: 100%;
                padding: 8px;
                border: 1px solid #ddd;
                border-radius: 4px;
                box-sizing: border-box;
            }

            .btn {
                width: 100%;
                padding: 10px;
                background: #0056b3;
                color: white;
                border: none;
                border-radius: 4px;
                cursor: pointer;
            }

            .btn:hover {
                background: #004494;
            }
        </style>
    </head>

    <body>

        <div class="login-box">
            <div class="bank-logo">
                <%= request.getAttribute("bank") %>
            </div>

            <form action="paymentConfirm" method="post">
                <input type="hidden" name="orderId" value="<%= ((com.icekacang.model.Order)request.getAttribute("
                    order")).getId() %>">
                <input type="hidden" name="bank" value="<%= request.getAttribute(" bank") %>">
                <input type="hidden" name="action" value="login">

                <div class="form-group">
                    <label>Username</label>
                    <input type="text" name="username" required>
                </div>

                <div class="form-group">
                    <label>Password</label>
                    <input type="password" name="password" required>
                </div>

                <button type="submit" class="btn">Login</button>
            </form>
        </div>

    </body>

    </html>