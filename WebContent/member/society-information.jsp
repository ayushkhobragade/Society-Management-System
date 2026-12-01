<%@ page pageEncoding="UTF-8" contentType="text/html; charset=UTF-8" %>
<%@ page import="jakarta.servlet.http.HttpSession" %>

<%!
    public String safe(String value) {
        if (value == null) return "";

        return value.replace("&", "&amp;")
                    .replace("<", "&lt;")
                    .replace(">", "&gt;")
                    .replace("\"", "&quot;")
                    .replace("'", "&#39;");
    }
%>

<%
    HttpSession userSession = request.getSession(false);

    if (userSession == null ||
        userSession.getAttribute("userId") == null ||
        !"MEMBER".equals(userSession.getAttribute("role"))) {

        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }

    String societyName = safe((String) request.getAttribute("societyName"));
    String societyAddress = safe((String) request.getAttribute("societyAddress"));
    String secretaryName = safe((String) request.getAttribute("secretaryName"));
    String contactNumber = safe((String) request.getAttribute("contactNumber"));
    String email = safe((String) request.getAttribute("email"));
    String aboutSociety = safe((String) request.getAttribute("aboutSociety"));

    Object flats = request.getAttribute("totalFlats");
    String totalFlats = flats == null ? "" : String.valueOf(flats);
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
            max-width: 850px;
            margin: auto;
        }

        .header {
            background: #263445;
            color: white;
            padding: 25px;
            border-radius: 12px;
            margin-bottom: 22px;
        }

        .header h2 {
            margin: 0 0 8px;
        }

        .header p {
            margin: 0;
            color: #dce6f0;
        }

        .info-card {
            background: white;
            padding: 25px;
            border-radius: 12px;
            margin-bottom: 18px;
            box-shadow: 0 3px 12px rgba(0,0,0,0.05);
        }

        .info-card h3 {
            margin-top: 0;
            color: #2876c7;
        }

        .info-row {
            padding: 13px 0;
            border-bottom: 1px solid #edf0f5;
        }

        .info-row:last-child {
            border-bottom: none;
        }

        .info-label {
            display: block;
            color: #718096;
            font-size: 13px;
            margin-bottom: 5px;
        }

        .info-value {
            font-size: 15px;
            overflow-wrap: anywhere;
        }

        .back {
            display: inline-block;
            margin-bottom: 20px;
            color: #2876c7;
            text-decoration: none;
            font-weight: 600;
        }

        .empty {
            background: white;
            padding: 25px;
            border-radius: 12px;
            color: #718096;
        }

        @media(max-width: 600px) {
            body {
                padding: 15px;
            }
        }
    </style>
</head>

<body>

<div class="container">

    <a class="back" href="dashboard.jsp">← Back to Dashboard</a>

    <div class="header">
        <h2>🏢 Society Information</h2>
        <p>Important information about your society.</p>
    </div>

    <% if (request.getAttribute("societyName") == null) { %>

        <div class="empty">
            Society information has not been added by the Secretary yet.
        </div>

    <% } else { %>

        <div class="info-card">
            <h3>Society Details</h3>

            <div class="info-row">
                <span class="info-label">Society Name</span>
                <div class="info-value"><%= societyName %></div>
            </div>

            <div class="info-row">
                <span class="info-label">Society Address</span>
                <div class="info-value"><%= societyAddress %></div>
            </div>

            <div class="info-row">
                <span class="info-label">Total Flats</span>
                <div class="info-value"><%= totalFlats %></div>
            </div>

            <div class="info-row">
                <span class="info-label">About Society</span>
                <div class="info-value"><%= aboutSociety.isEmpty() ? "Not provided" : aboutSociety %></div>
            </div>
        </div>

        <div class="info-card">
            <h3>Secretary Contact Details</h3>

            <div class="info-row">
                <span class="info-label">Secretary Name</span>
                <div class="info-value"><%= secretaryName %></div>
            </div>

            <div class="info-row">
                <span class="info-label">Contact Number</span>
                <div class="info-value"><%= contactNumber.isEmpty() ? "Not provided" : contactNumber %></div>
            </div>

            <div class="info-row">
                <span class="info-label">Email Address</span>
                <div class="info-value"><%= email.isEmpty() ? "Not provided" : email %></div>
            </div>
        </div>

    <% } %>

</div>

</body>
</html>