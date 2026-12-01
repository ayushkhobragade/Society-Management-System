
<%@ page pageEncoding="UTF-8" contentType="text/html; charset=UTF-8" %>
<%@ page import="jakarta.servlet.http.HttpSession" %>

<%
    HttpSession userSession = request.getSession(false);

    if (userSession == null ||
        userSession.getAttribute("userId") == null ||
        !"MEMBER".equals(userSession.getAttribute("role"))) {

        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }

    String name = (String) userSession.getAttribute("name");
    String contextPath = request.getContextPath();
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Member Dashboard</title>

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Segoe UI', Arial, sans-serif;
        }

        body {
            background: #f4f7fb;
            color: #263445;
        }

        .dashboard-container {
            display: flex;
            min-height: 100vh;
        }

        /* Sidebar */
        .sidebar {
            width: 250px;
            min-height: 100vh;
            background: linear-gradient(180deg, #263445, #172536);
            color: white;
            position: fixed;
            top: 0;
            left: 0;
            padding: 28px 16px;
            display: flex;
            flex-direction: column;
        }

        .sidebar h2 {
            text-align: center;
            font-size: 23px;
            margin-bottom: 40px;
        }

        .menu-heading {
            color: #aab7c5;
            font-size: 11px;
            font-weight: 700;
            letter-spacing: 1.5px;
            padding: 0 12px;
            margin-bottom: 15px;
        }

        .sidebar a {
            display: block;
            color: #e7edf4;
            text-decoration: none;
            padding: 13px 14px;
            margin-bottom: 8px;
            border-radius: 8px;
            font-size: 14px;
            transition: 0.3s;
        }

        .sidebar a:hover,
        .sidebar a.active {
            background: #3d526b;
            color: white;
            transform: translateX(3px);
        }

        .sidebar-footer {
            margin-top: auto;
            padding-top: 25px;
        }

        .sidebar-footer a {
            background: rgba(255,255,255,0.08);
        }

        /* Main Content */
        .main-content {
            margin-left: 250px;
            width: calc(100% - 250px);
            padding: 30px 35px;
        }

        /* Topbar */
        .topbar {
            background: white;
            padding: 18px 25px;
            border-radius: 12px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            gap: 15px;
            box-shadow: 0 3px 12px rgba(0,0,0,0.04);
            margin-bottom: 30px;
        }

        .topbar h2 {
            font-size: 21px;
            color: #263445;
        }

        .topbar span {
            color: #536477;
            font-size: 14px;
        }

        /* Welcome */
        .welcome-section {
            background: linear-gradient(120deg, #2876c7, #174a85);
            color: white;
            padding: 35px;
            border-radius: 14px;
            margin-bottom: 35px;
            box-shadow: 0 5px 18px rgba(40,118,199,0.15);
        }

        .welcome-section h1 {
            font-size: 29px;
            margin-bottom: 10px;
        }

        .welcome-section p {
            color: #e4efff;
            font-size: 15px;
        }

        /* Dashboard Section */
        .dashboard-section h2 {
            font-size: 21px;
            margin-bottom: 22px;
            color: #263445;
        }

        .card-container {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
            gap: 22px;
        }

        /* Cards */
        .dashboard-card {
            display: block;
            background: white;
            padding: 25px;
            border-radius: 13px;
            text-decoration: none;
            color: inherit;
            box-shadow: 0 3px 12px rgba(0,0,0,0.05);
            border: 1px solid #edf0f5;
            transition: 0.3s;
        }

        .dashboard-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 9px 22px rgba(0,0,0,0.09);
        }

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

        .dashboard-card h3 {
            font-size: 17px;
            margin-bottom: 10px;
            color: #263445;
        }

        .dashboard-card p {
            color: #718096;
            font-size: 13px;
            line-height: 1.6;
            min-height: 42px;
        }

        .card-link {
            display: inline-block;
            margin-top: 17px;
            color: #2876c7;
            font-size: 13px;
            font-weight: 700;
        }

        /* Responsive */
        @media (max-width: 768px) {
            .sidebar {
                width: 200px;
            }

            .main-content {
                margin-left: 200px;
                width: calc(100% - 200px);
                padding: 20px;
            }

            .topbar {
                flex-direction: column;
                align-items: flex-start;
            }

            .welcome-section {
                padding: 25px;
            }

            .welcome-section h1 {
                font-size: 23px;
            }
        }

        @media (max-width: 550px) {
            .dashboard-container {
                display: block;
            }

            .sidebar {
                position: relative;
                width: 100%;
                min-height: auto;
            }

            .sidebar-footer {
                margin-top: 10px;
            }

            .main-content {
                margin-left: 0;
                width: 100%;
                padding: 18px;
            }
        }
    </style>
</head>

<body>

<div class="dashboard-container">

    <!-- Sidebar -->
    <aside class="sidebar">

        <h2>Society MS</h2>

        <p class="menu-heading">MEMBER MENU</p>

        <a href="dashboard.jsp" class="active">🏠 Dashboard</a>

        <a href="<%= contextPath %>/MemberSocietyInformationServlet">
            🏢 Society Information
        </a>

        <a href="<%= contextPath %>/MemberNoticeListServlet">
            📢 Notices
        </a>

        <a href="<%= contextPath %>/MemberMaintenanceServlet">
            💰 Maintenance
        </a>

        <a href="<%= contextPath %>/member/complaint.jsp">
            📝 Submit Complaint
        </a>

        <a href="<%= contextPath %>/MemberComplaintsServlet">
            📋 My Complaints
        </a>

        <div class="sidebar-footer">
            <a href="<%= contextPath %>/LogoutServlet">
                🚪 Logout
            </a>
        </div>

    </aside>

    <!-- Main Content -->
    <main class="main-content">

        <header class="topbar">
            <h2>Member Dashboard</h2>
            <span>Member: <%= name != null ? name : "Member" %></span>
        </header>

        <section class="welcome-section">
            <h1>Welcome, <%= name != null ? name : "Member" %>!</h1>
            <p>Manage your society activities and stay updated.</p>
        </section>

        <section class="dashboard-section">

            <h2>My Dashboard</h2>

            <div class="card-container">

                <!-- Notices -->
                <a href="<%= contextPath %>/MemberNoticeListServlet"
                   class="dashboard-card">

                    <div class="card-icon icon-blue">📢</div>

                    <h3>Society Notices</h3>

                    <p>View the latest notices published by the society secretary.</p>

                    <span class="card-link">View Notices →</span>
                </a>

                <!-- Maintenance -->
                <a href="<%= contextPath %>/MemberMaintenanceServlet"
                   class="dashboard-card">

                    <div class="card-icon icon-green">💰</div>

                    <h3>Maintenance Details</h3>

                    <p>View your maintenance charges and payment details.</p>

                    <span class="card-link">View Maintenance →</span>
                </a>

                <!-- Submit Complaint -->
                <a href="<%= contextPath %>/member/complaint.jsp"
                   class="dashboard-card">

                    <div class="card-icon icon-red">📝</div>

                    <h3>Submit Complaint</h3>

                    <p>Submit a new complaint to the society secretary.</p>

                    <span class="card-link">Submit Complaint →</span>
                </a>

                <!-- My Complaints -->
                <a href="<%= contextPath %>/MemberComplaintsServlet"
                   class="dashboard-card">

                    <div class="card-icon icon-yellow">📋</div>

                    <h3>My Complaints</h3>

                    <p>View your submitted complaints and their current status.</p>

                    <span class="card-link">View My Complaints →</span>
                </a>

                <!-- Society Information -->
                <a href="<%= contextPath %>/MemberSocietyInformationServlet"
                   class="dashboard-card">

                    <div class="card-icon icon-purple">🏢</div>

                    <h3>Society Information</h3>

                    <p>View society details, address and secretary contact information.</p>

                    <span class="card-link">View Information →</span>
                </a>

            </div>

        </section>

    </main>

</div>

</body>
</html>
