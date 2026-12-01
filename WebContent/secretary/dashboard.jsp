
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

    String name = (String) userSession.getAttribute("name");
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Secretary Dashboard</title>

    <link rel="stylesheet" href="../css/secretary.css">

    <style>
        .card-icon {
            width: 48px;
            height: 48px;
            display: flex;
            align-items: center;
            justify-content: center;
            border-radius: 12px;
            font-size: 25px;
            margin-bottom: 18px;
        }

        .icon-blue { background: #e5f0ff; }
        .icon-green { background: #e2f8ec; }
        .icon-red { background: #ffe9e9; }
        .icon-yellow { background: #fff4d9; }
        .icon-purple { background: #f0e9ff; }
        .icon-teal { background: #ddf7f3; }

        .dashboard-card {
            display: block;
            text-decoration: none;
            color: inherit;
        }

        .dashboard-card h3 {
            margin-bottom: 10px;
        }

        .card-link {
            display: inline-block;
            margin-top: 17px;
            color: #2876c7;
            font-size: 13px;
            font-weight: 700;
        }

        .sidebar .sub-link {
            padding-left: 35px;
            font-size: 13px;
        }
    </style>
</head>

<body>

<div class="dashboard-container">

    <!-- Sidebar -->
    <aside class="sidebar">

        <h2>Society MS</h2>

        <p class="menu-heading">MAIN MENU</p>

        <a href="dashboard.jsp" class="active">🏠 Dashboard</a>
        <a href="../MemberListServlet">👥 Members</a>

        <a href="../MaintenancePageServlet">💰 Add Maintenance Bill</a>
        <a href="../SecretaryMaintenanceListServlet" class="sub-link">
            View All Maintenance Bills
        </a>

        <a href="complaints.jsp">📝 Complaints</a>
        <a href="../NoticeListServlet">📢 Notices</a>
        <a href="../SocietyReportsServlet">📊 Society Reports</a>
        <a href="../CleaningStaffListServlet">🧹 Cleaning Staff</a>
        <a href="../SocietyInformationServlet">🏢 Society Information</a>

        <div class="sidebar-footer">
            <a href="../LogoutServlet">🚪 Logout</a>
        </div>

    </aside>

    <!-- Main Content -->
    <main class="main-content">

        <header class="topbar">
            <h2>Secretary Dashboard</h2>
            <span>Secretary: <%= name %></span>
        </header>

        <section class="welcome-section">
            <h1>Welcome, <%= name %>!</h1>
            <p>Manage your society activities from one place.</p>
        </section>

        <section class="dashboard-section">

            <h2>Dashboard Overview</h2>

            <div class="card-container">

                <!-- Members -->
                <a href="../MemberListServlet" class="dashboard-card">
                    <div class="card-icon icon-blue">👥</div>
                    <h3>Members</h3>
                    <p>Manage Society Members</p>
                    <span class="card-link">View Members →</span>
                </a>

                <!-- Add Maintenance -->
                <a href="../MaintenancePageServlet" class="dashboard-card">
                    <div class="card-icon icon-green">💰</div>
                    <h3>Add Maintenance Bill</h3>
                    <p>Create maintenance bills for society members.</p>
                    <span class="card-link">Add New Bill →</span>
                </a>

                <!-- View Maintenance -->
                <a href="../SecretaryMaintenanceListServlet" class="dashboard-card">
                    <div class="card-icon icon-teal">📋</div>
                    <h3>All Maintenance Bills</h3>
                    <p>View bills and update payment status.</p>
                    <span class="card-link">View All Bills →</span>
                </a>

                <!-- Complaints -->
                <a href="complaints.jsp" class="dashboard-card">
                    <div class="card-icon icon-red">📝</div>
                    <h3>Complaints</h3>
                    <p>View and Manage Complaints</p>
                    <span class="card-link">View Complaints →</span>
                </a>

                <!-- Notices -->
                <a href="../NoticeListServlet" class="dashboard-card">
                    <div class="card-icon icon-yellow">📢</div>
                    <h3>Notices</h3>
                    <p>Create and Manage Notices</p>
                    <span class="card-link">Open Notices →</span>
                </a>

                <!-- Cleaning Staff -->
                <a href="../CleaningStaffListServlet" class="dashboard-card">
                    <div class="card-icon icon-purple">🧹</div>
                    <h3>Cleaning Staff</h3>
                    <p>Manage Staff Information</p>
                    <span class="card-link">View Staff →</span>
                </a>

                <!-- Society Reports -->
                <a href="../SocietyReportsServlet" class="dashboard-card">
                    <div class="card-icon icon-teal">📊</div>
                    <h3>Society Reports</h3>
                    <p>View Society Statistics and Reports</p>
                    <span class="card-link">Open Reports →</span>
                </a>

                <!-- Society Information -->
                <a href="../SocietyInformationServlet" class="dashboard-card">
                    <div class="card-icon icon-blue">🏢</div>
                    <h3>Society Information</h3>
                    <p>View and manage society details.</p>
                    <span class="card-link">View Information →</span>
                </a>

            </div>

        </section>

    </main>

</div>

</body>
</html>
