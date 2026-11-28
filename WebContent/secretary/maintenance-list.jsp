
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List,java.util.Map" %>

<%
    if (session.getAttribute("role") == null ||
        !"SECRETARY".equals(session.getAttribute("role"))) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }

    List<Map<String, String>> bills =
        (List<Map<String, String>>) request.getAttribute("bills");
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Maintenance Management</title>

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Segoe UI', Arial, sans-serif;
            background: #f4f6f9;
            color: #263445;
            padding: 30px;
        }

        .container {
            max-width: 1200px;
            margin: auto;
            background: #ffffff;
            padding: 28px;
            border: 1px solid #e2e8f0;
            border-radius: 8px;
        }

        .page-header {
            margin-bottom: 24px;
        }

        h2 {
            color: #173b67;
            font-size: 24px;
            margin-bottom: 7px;
        }

        .subtitle {
            color: #64748b;
            font-size: 14px;
        }

        .success {
            background: #ecfdf5;
            color: #15803d;
            border: 1px solid #bbf7d0;
            padding: 12px 15px;
            border-radius: 5px;
            margin-bottom: 18px;
            font-size: 14px;
        }

        .table-wrapper {
            width: 100%;
            overflow-x: auto;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            min-width: 850px;
        }

        th {
            background: #173b67;
            color: white;
            padding: 14px 12px;
            text-align: left;
            font-size: 13px;
            font-weight: 600;
        }

        td {
            padding: 13px 12px;
            border-bottom: 1px solid #e5e7eb;
            font-size: 14px;
        }

        tr:nth-child(even) {
            background: #f8fafc;
        }

        tr:hover {
            background: #f1f5f9;
        }

        .status {
            display: inline-block;
            padding: 5px 10px;
            border-radius: 4px;
            font-size: 12px;
            font-weight: 600;
        }

        .pending {
            background: #fff7ed;
            color: #c2410c;
        }

        .paid {
            background: #ecfdf5;
            color: #15803d;
        }

        select {
            padding: 8px;
            border: 1px solid #cbd5e1;
            border-radius: 5px;
            background: white;
            color: #263445;
            outline: none;
        }

        select:focus {
            border-color: #173b67;
        }

        .update-btn {
            background: #173b67;
            color: white;
            padding: 9px 13px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            margin-left: 4px;
        }

        .update-btn:hover {
            background: #244f80;
        }

        .empty {
            background: #f8fafc;
            border: 1px solid #e2e8f0;
            padding: 20px;
            color: #64748b;
            border-radius: 5px;
        }

        .back {
            display: inline-block;
            margin-top: 24px;
            background: #173b67;
            color: white;
            padding: 10px 17px;
            border-radius: 5px;
            text-decoration: none;
            font-size: 14px;
        }

        .back:hover {
            background: #244f80;
        }

        @media (max-width: 600px) {
            body {
                padding: 12px;
            }

            .container {
                padding: 16px;
            }

            h2 {
                font-size: 21px;
            }
        }
    </style>
</head>

<body>

<div class="container">

    <div class="page-header">
        <h2>Maintenance Management</h2>
        <p class="subtitle">
            View maintenance bills and manage member payment status.
        </p>
    </div>

    <% if ("success".equals(request.getParameter("updated"))) { %>
        <div class="success">
            Payment status updated successfully!
        </div>
    <% } %>

    <% if (bills == null || bills.isEmpty()) { %>

        <div class="empty">
            No maintenance bills found.
        </div>

    <% } else { %>

        <div class="table-wrapper">
            <table>
                <tr>
                    <th>Bill ID</th>
                    <th>Member Name</th>
                    <th>Flat Number</th>
                    <th>Billing Month</th>
                    <th>Amount (₹)</th>
                    <th>Due Date</th>
                    <th>Payment Status</th>
                    <th>Update Status</th>
                </tr>

                <% for (Map<String, String> bill : bills) { %>

                    <tr>
                        <td><%= bill.get("maintenance_id") %></td>
                        <td><%= bill.get("full_name") %></td>
                        <td><%= bill.get("flat_number") %></td>
                        <td><%= bill.get("billing_month") %></td>
                        <td>₹<%= bill.get("amount") %></td>
                        <td><%= bill.get("due_date") %></td>

                        <td>
                            <span class="status <%= "PAID".equals(bill.get("payment_status")) ? "paid" : "pending" %>">
                                <%= bill.get("payment_status") %>
                            </span>
                        </td>

                        <td>
                            <form action="<%= request.getContextPath() %>/MaintenanceStatusUpdateServlet"
                                  method="post">

                                <input type="hidden"
                                       name="maintenance_id"
                                       value="<%= bill.get("maintenance_id") %>">

                                <select name="payment_status" required>
                                    <option value="PENDING"
                                        <%= "PENDING".equals(bill.get("payment_status")) ? "selected" : "" %>>
                                        PENDING
                                    </option>

                                    <option value="PAID"
                                        <%= "PAID".equals(bill.get("payment_status")) ? "selected" : "" %>>
                                        PAID
                                    </option>
                                </select>

                                <button type="submit" class="update-btn">
                                    Update
                                </button>
                            </form>
                        </td>
                    </tr>

                <% } %>

            </table>
        </div>

    <% } %>

    <a class="back"
       href="<%= request.getContextPath() %>/secretary/dashboard.jsp">
        ← Back to Dashboard
    </a>

</div>

</body>
</html>
