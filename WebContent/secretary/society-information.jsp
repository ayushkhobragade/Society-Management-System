<%@ page pageEncoding="UTF-8" contentType="text/html; charset=UTF-8" %>
<%@ page import="jakarta.servlet.http.HttpSession" %>

<%
    HttpSession userSession = request.getSession(false);

    if (userSession == null ||
        userSession.getAttribute("userId") == null ||
        !"SECRETARY".equals(userSession.getAttribute("role"))) {

        response.sendRedirect("../login.jsp");
        return;
    }

    String societyName = request.getAttribute("societyName") != null
            ? (String) request.getAttribute("societyName") : "";

    String societyAddress = request.getAttribute("societyAddress") != null
            ? (String) request.getAttribute("societyAddress") : "";

    String secretaryName = request.getAttribute("secretaryName") != null
            ? (String) request.getAttribute("secretaryName") : "";

    String contactNumber = request.getAttribute("contactNumber") != null
            ? (String) request.getAttribute("contactNumber") : "";

    String email = request.getAttribute("email") != null
            ? (String) request.getAttribute("email") : "";

    String aboutSociety = request.getAttribute("aboutSociety") != null
            ? (String) request.getAttribute("aboutSociety") : "";

    String totalFlats = request.getAttribute("totalFlats") != null
            ? String.valueOf(request.getAttribute("totalFlats")) : "";

    String error = (String) request.getAttribute("error");
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Society Information</title>

    <style>
        * {
            box-sizing: border-box;
            font-family: 'Segoe UI', Arial, sans-serif;
        }

        body {
            margin: 0;
            padding: 30px;
            background: #f4f7fb;
            color: #263445;
        }

        .container {
            max-width: 800px;
            margin: auto;
            background: white;
            padding: 30px;
            border-radius: 12px;
            box-shadow: 0 3px 14px rgba(0,0,0,0.06);
        }

        h2 {
            margin-top: 0;
            color: #263445;
        }

        .form-group {
            margin-bottom: 18px;
        }

        label {
            display: block;
            font-weight: 600;
            margin-bottom: 7px;
        }

        input, textarea {
            width: 100%;
            padding: 12px;
            border: 1px solid #ccd5df;
            border-radius: 7px;
            font-size: 14px;
        }

        textarea {
            min-height: 90px;
            resize: vertical;
        }

        .btn {
            background: #2876c7;
            color: white;
            padding: 12px 22px;
            border: none;
            border-radius: 7px;
            cursor: pointer;
            font-size: 15px;
        }

        .btn:hover {
            background: #174a85;
        }

        .back {
            display: inline-block;
            margin-bottom: 20px;
            color: #2876c7;
            text-decoration: none;
        }

        .message {
            padding: 12px;
            border-radius: 7px;
            margin-bottom: 18px;
            background: #e8f5e9;
            color: #236b2b;
        }

        .error {
            background: #ffebee;
            color: #b71c1c;
        }

        .hint {
            color: #718096;
            font-size: 12px;
            margin-top: 5px;
        }
    </style>
</head>

<body>

<div class="container">

    <a class="back" href="dashboard.jsp">← Back to Dashboard</a>

    <h2>🏢 Society Information</h2>
    <p>Add or update your society details below.</p>

    <% if ("1".equals(request.getParameter("success"))) { %>
        <div class="message">Society information saved successfully!</div>
    <% } %>

    <% if (error != null) { %>
        <div class="message error"><%= error %></div>
    <% } %>

    <form action="<%= request.getContextPath() %>/SocietyInformationServlet"
          method="post">

        <div class="form-group">
            <label>Society Name *</label>
            <input type="text" name="societyName"
                   value="<%= societyName %>" maxlength="150" required>
        </div>

        <div class="form-group">
            <label>Society Address *</label>
            <textarea name="societyAddress" required><%= societyAddress %></textarea>
        </div>

        <div class="form-group">
            <label>Total Flats *</label>
            <input type="number" name="totalFlats"
                   value="<%= totalFlats %>" min="1" required>
        </div>

        <div class="form-group">
            <label>Secretary Name *</label>
            <input type="text" name="secretaryName"
                   value="<%= secretaryName %>" maxlength="100" required>
        </div>

        <div class="form-group">
            <label>Contact Number</label>
            <input type="tel" name="contactNumber"
                   value="<%= contactNumber %>" maxlength="15">
        </div>

        <div class="form-group">
            <label>Email Address</label>
            <input type="email" name="email"
                   value="<%= email %>" maxlength="100">
        </div>

        <div class="form-group">
            <label>About Society</label>
            <textarea name="aboutSociety"><%= aboutSociety %></textarea>
        </div>

        <button type="submit" class="btn">Save / Update Information</button>

    </form>

</div>

</body>
</html>