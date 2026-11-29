
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    Long totalMembers = (Long) request.getAttribute("totalMembers");
    Long activeMembers = (Long) request.getAttribute("activeMembers");
    Long inactiveMembers = (Long) request.getAttribute("inactiveMembers");
    Long totalStaff = (Long) request.getAttribute("totalStaff");
    Long activeStaff = (Long) request.getAttribute("activeStaff");
    Long pendingBills = (Long) request.getAttribute("pendingBills");
    Long paidBills = (Long) request.getAttribute("paidBills");
    java.math.BigDecimal pendingAmount =
        (java.math.BigDecimal) request.getAttribute("pendingAmount");
    Long totalComplaints = (Long) request.getAttribute("totalComplaints");
    Long pendingComplaints = (Long) request.getAttribute("pendingComplaints");
    Long inProgressComplaints = (Long) request.getAttribute("inProgressComplaints");
    Long resolvedComplaints = (Long) request.getAttribute("resolvedComplaints");
    Long totalVisitors = (Long) request.getAttribute("totalVisitors");
    Long visitorsInside = (Long) request.getAttribute("visitorsInside");
    Long totalNotices = (Long) request.getAttribute("totalNotices");

    if (totalMembers == null) totalMembers = 0L;
    if (activeMembers == null) activeMembers = 0L;
    if (inactiveMembers == null) inactiveMembers = 0L;
    if (totalStaff == null) totalStaff = 0L;
    if (activeStaff == null) activeStaff = 0L;
    if (pendingBills == null) pendingBills = 0L;
    if (paidBills == null) paidBills = 0L;
    if (pendingAmount == null) pendingAmount = java.math.BigDecimal.ZERO;
    if (totalComplaints == null) totalComplaints = 0L;
    if (pendingComplaints == null) pendingComplaints = 0L;
    if (inProgressComplaints == null) inProgressComplaints = 0L;
    if (resolvedComplaints == null) resolvedComplaints = 0L;
    if (totalVisitors == null) totalVisitors = 0L;
    if (visitorsInside == null) visitorsInside = 0L;
    if (totalNotices == null) totalNotices = 0L;

    long totalBills = pendingBills + paidBills;

    int activeMemberPercent = totalMembers > 0
        ? (int)(activeMembers * 100 / totalMembers) : 0;
    int inactiveMemberPercent = totalMembers > 0
        ? 100 - activeMemberPercent : 0;

    int pendingBillPercent = totalBills > 0
        ? (int)(pendingBills * 100 / totalBills) : 0;
    int paidBillPercent = totalBills > 0
        ? 100 - pendingBillPercent : 0;

    int pendingComplaintPercent = totalComplaints > 0
        ? (int)(pendingComplaints * 100 / totalComplaints) : 0;
    int progressComplaintPercent = totalComplaints > 0
        ? (int)(inProgressComplaints * 100 / totalComplaints) : 0;
    int resolvedComplaintPercent = totalComplaints > 0
        ? (int)(resolvedComplaints * 100 / totalComplaints) : 0;
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Society Reports</title>

<style>
* {
    box-sizing: border-box;
}

body {
    margin: 0;
    padding: 25px;
    font-family: Arial, sans-serif;
    background: #f4f6f9;
    color: #26374a;
}

.container {
    max-width: 1200px;
    margin: auto;
}

.header {
    display: flex;
    justify-content: space-between;
    align-items: center;
    flex-wrap: wrap;
    gap: 15px;
    margin-bottom: 25px;
}

.header h1 {
    margin: 0;
    color: #1d3557;
}

.back-btn {
    text-decoration: none;
    background: #1d3557;
    color: white;
    padding: 10px 16px;
    border-radius: 6px;
}

.section-title {
    margin: 28px 0 15px;
    color: #1d3557;
    font-size: 21px;
}

.grid {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(210px, 1fr));
    gap: 16px;
}

.card {
    background: white;
    padding: 20px;
    border-radius: 9px;
    box-shadow: 0 2px 8px rgba(0,0,0,0.07);
    border-left: 4px solid #1d3557;
}

.card h3 {
    margin: 0 0 12px;
    font-size: 15px;
    color: #586779;
}

.number {
    font-size: 27px;
    font-weight: bold;
    color: #1d3557;
}

.green {
    border-left-color: #249b63;
}

.orange {
    border-left-color: #e59b28;
}

.red {
    border-left-color: #d9534f;
}

.purple {
    border-left-color: #7656a5;
}

/* Society Analytics */

.chart-grid {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
    gap: 18px;
    margin-top: 18px;
}

.chart-card {
    background: white;
    padding: 22px;
    border-radius: 10px;
    box-shadow: 0 2px 8px rgba(0,0,0,0.08);
}

.chart-card h3 {
    color: #26374a;
    margin: 0 0 20px;
}

.pie-chart {
    width: 170px;
    height: 170px;
    border-radius: 50%;
    margin: 15px auto 25px;
    background: conic-gradient(
        #249b63 0% <%= activeMemberPercent %>%,
        #d9534f <%= activeMemberPercent %>% 100%
    );
}

.pie-empty {
    background: #dfe4ea;
}

.legend {
    display: flex;
    justify-content: center;
    flex-wrap: wrap;
    gap: 15px;
    font-size: 13px;
}

.legend span {
    display: flex;
    align-items: center;
    gap: 6px;
}

.dot {
    width: 11px;
    height: 11px;
    display: inline-block;
    border-radius: 50%;
}

.green-dot {
    background: #249b63;
}

.red-dot {
    background: #d9534f;
}

.orange-dot {
    background: #e59b28;
}

.bar-row {
    margin: 20px 0;
}

.bar-label {
    display: flex;
    justify-content: space-between;
    gap: 10px;
    font-size: 13px;
    margin-bottom: 7px;
}

.bar-track {
    height: 12px;
    background: #edf0f4;
    border-radius: 10px;
    overflow: hidden;
}

.bar-fill {
    height: 100%;
    border-radius: 10px;
}

.pending-fill {
    background: #e59b28;
}

.paid-fill {
    background: #249b63;
}

.complaint-fill {
    background: #d9534f;
}

.progress-fill {
    background: #e59b28;
}

.resolved-fill {
    background: #249b63;
}

@media (max-width: 600px) {
    body {
        padding: 14px;
    }

    .header h1 {
        font-size: 23px;
    }

    .chart-card {
        padding: 17px;
    }
}
</style>
</head>

<body>

<div class="container">

    <div class="header">
        <h1>📊 Society Reports</h1>
        <a href="dashboard.jsp" class="back-btn">← Back to Dashboard</a>
    </div>

    <!-- Society Analytics -->

    <h2 class="section-title">📈 Society Analytics</h2>

    <div class="chart-grid">

        <!-- Member Pie Chart -->

        <div class="chart-card">
            <h3>👥 Member Status</h3>

            <div class="pie-chart <%= totalMembers == 0 ? "pie-empty" : "" %>"></div>

            <div class="legend">
                <span>
                    <i class="dot green-dot"></i>
                    Active: <%= activeMembers %>
                </span>

                <span>
                    <i class="dot red-dot"></i>
                    Inactive: <%= inactiveMembers %>
                </span>
            </div>
        </div>

        <!-- Maintenance Bar Chart -->

        <div class="chart-card">
            <h3>💰 Maintenance Status</h3>

            <div class="bar-row">
                <div class="bar-label">
                    <span>Pending Bills</span>
                    <strong><%= pendingBills %></strong>
                </div>

                <div class="bar-track">
                    <div class="bar-fill pending-fill"
                         style="width: <%= pendingBillPercent %>%;">
                    </div>
                </div>
            </div>

            <div class="bar-row">
                <div class="bar-label">
                    <span>Paid Bills</span>
                    <strong><%= paidBills %></strong>
                </div>

                <div class="bar-track">
                    <div class="bar-fill paid-fill"
                         style="width: <%= paidBillPercent %>%;">
                    </div>
                </div>
            </div>

            <p>Total Bills: <strong><%= totalBills %></strong></p>
        </div>

        <!-- Complaint Bar Chart -->

        <div class="chart-card">
            <h3>📝 Complaint Status</h3>

            <div class="bar-row">
                <div class="bar-label">
                    <span>Pending</span>
                    <strong><%= pendingComplaints %></strong>
                </div>

                <div class="bar-track">
                    <div class="bar-fill complaint-fill"
                         style="width: <%= pendingComplaintPercent %>%;">
                    </div>
                </div>
            </div>

            <div class="bar-row">
                <div class="bar-label">
                    <span>In Progress</span>
                    <strong><%= inProgressComplaints %></strong>
                </div>

                <div class="bar-track">
                    <div class="bar-fill progress-fill"
                         style="width: <%= progressComplaintPercent %>%;">
                    </div>
                </div>
            </div>

            <div class="bar-row">
                <div class="bar-label">
                    <span>Resolved</span>
                    <strong><%= resolvedComplaints %></strong>
                </div>

                <div class="bar-track">
                    <div class="bar-fill resolved-fill"
                         style="width: <%= resolvedComplaintPercent %>%;">
                    </div>
                </div>
            </div>

        </div>

    </div>

    <!-- Member Reports -->

    <h2 class="section-title">👥 Member Reports</h2>

    <div class="grid">
        <div class="card">
            <h3>Total Members</h3>
            <div class="number"><%= totalMembers %></div>
        </div>

        <div class="card green">
            <h3>Active Members</h3>
            <div class="number"><%= activeMembers %></div>
        </div>

        <div class="card red">
            <h3>Inactive Members</h3>
            <div class="number"><%= inactiveMembers %></div>
        </div>
    </div>

    <!-- Cleaning Staff Reports -->

    <h2 class="section-title">🧹 Cleaning Staff Reports</h2>

    <div class="grid">
        <div class="card">
            <h3>Total Cleaning Staff</h3>
            <div class="number"><%= totalStaff %></div>
        </div>

        <div class="card green">
            <h3>Active Staff</h3>
            <div class="number"><%= activeStaff %></div>
        </div>
    </div>

    <!-- Maintenance Reports -->

    <h2 class="section-title">💰 Maintenance Reports</h2>

    <div class="grid">
        <div class="card orange">
            <h3>Pending Maintenance Amount</h3>
            <div class="number">₹<%= pendingAmount %></div>
        </div>

        <div class="card orange">
            <h3>Pending Bills</h3>
            <div class="number"><%= pendingBills %></div>
        </div>

        <div class="card green">
            <h3>Paid Bills</h3>
            <div class="number"><%= paidBills %></div>
        </div>
    </div>

    <!-- Complaint Reports -->

    <h2 class="section-title">📝 Complaint Reports</h2>

    <div class="grid">
        <div class="card">
            <h3>Total Complaints</h3>
            <div class="number"><%= totalComplaints %></div>
        </div>

        <div class="card red">
            <h3>Pending Complaints</h3>
            <div class="number"><%= pendingComplaints %></div>
        </div>

        <div class="card orange">
            <h3>In Progress Complaints</h3>
            <div class="number"><%= inProgressComplaints %></div>
        </div>

        <div class="card green">
            <h3>Resolved Complaints</h3>
            <div class="number"><%= resolvedComplaints %></div>
        </div>
    </div>

    <!-- Visitor Reports -->

    <h2 class="section-title">🚶 Visitor Reports</h2>

    <div class="grid">
        <div class="card">
            <h3>Total Visitors</h3>
            <div class="number"><%= totalVisitors %></div>
        </div>

        <div class="card orange">
            <h3>Currently Inside</h3>
            <div class="number"><%= visitorsInside %></div>
        </div>
    </div>

    <!-- Notice Reports -->

    <h2 class="section-title">📢 Notice Reports</h2>

    <div class="grid">
        <div class="card purple">
            <h3>Total Notices</h3>
            <div class="number"><%= totalNotices %></div>
        </div>
    </div>

</div>

</body>
</html>
