<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ page import="com.icekacang.model.Order" %>
        <!DOCTYPE html>
        <html>

        <head>
            <meta charset="UTF-8">
            <title>Transaction Confirmation</title>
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

                .confirm-box {
                    background: white;
                    padding: 2rem;
                    border-radius: 8px;
                    box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
                    width: 400px;
                    text-align: center;
                }

                .amount {
                    font-size: 2rem;
                    font-weight: bold;
                    color: #28a745;
                    margin: 1rem 0;
                }

                .details {
                    text-align: left;
                    margin: 1.5rem 0;
                    background: #f9f9f9;
                    padding: 1rem;
                    border-radius: 4px;
                }

                .btn {
                    width: 100%;
                    padding: 12px;
                    background: #28a745;
                    color: white;
                    border: none;
                    border-radius: 4px;
                    cursor: pointer;
                    font-size: 1.1rem;
                }
            </style>
        </head>

        <body>

            <% Order order=(Order) request.getAttribute("order"); %>

                <div class="confirm-box">
                    <h2>Transaction Confirmation</h2>
                    <p>Please confirm your payment details</p>

                    <div class="amount">RM <%= order.getTotalAmount() %>
                    </div>

                    <div class="details">
                        <p><strong>Bank:</strong>
                            <%= request.getAttribute("bank") %>
                        </p>
                        <p><strong>Order ID:</strong> #<%= order.getId() %>
                        </p>
                        <p><strong>Merchant:</strong> Ice Kacang Shop</p>
                    </div>

                    <form action="paymentConfirm" method="post">
                        <input type="hidden" name="orderId" value="<%= order.getId() %>">
                        <input type="hidden" name="bank" value="<%= request.getAttribute(" bank") %>">
                        <input type="hidden" name="action" value="confirm">

                        <button type="submit" class="btn">Confirm Payment</button>
                    </form>
                </div>

        </body>

        </html>