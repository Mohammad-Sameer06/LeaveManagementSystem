<%@ page import="com.system.model.Employee" %>
<%@ page import="com.system.model.LeaveRequest" %>
<%@ page import="com.system.dao.LeaveDao" %>
<%@ page import="java.util.List" %>
<%
    Employee admin = (Employee) session.getAttribute("user");
    if (admin == null || !"ADMIN".equals(admin.getRole())) {
        response.sendRedirect("login.jsp");
        return;
    }
    LeaveDao dao = new LeaveDao();
    List<LeaveRequest> allLeaves = dao.getAllLeaves();
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Admin Dashboard</title>
    <style>
        :root { --primary: #0f172a; --bg: #f8fafc; --surface: #ffffff; --text: #0f172a; }
        body { font-family: system-ui, -apple-system, sans-serif; background-color: var(--bg); margin: 0; color: var(--text); }
        .navbar { background-color: var(--primary); padding: 1rem 2rem; display: flex; justify-content: space-between; align-items: center; color: white; }
        .navbar-brand { font-size: 1.25rem; font-weight: bold; }
        .logout-btn { color: white; text-decoration: none; padding: 0.5rem 1rem; background: rgba(255,255,255,0.1); border-radius: 6px; font-weight: 500; }
        .logout-btn:hover { background: rgba(255,255,255,0.2); }
        .container { max-width: 1000px; margin: 3rem auto; padding: 0 1rem; }
        .table-card { background: var(--surface); border-radius: 12px; box-shadow: 0 4px 6px -1px rgba(0,0,0,0.1); overflow: hidden; border: 1px solid #e2e8f0; }
        table { width: 100%; border-collapse: collapse; text-align: left; }
        th, td { padding: 1rem 1.5rem; border-bottom: 1px solid #f1f5f9; }
        th { background-color: #f8fafc; font-weight: 600; color: #64748b; font-size: 0.875rem; text-transform: uppercase; letter-spacing: 0.05em; }
        tr:hover { background-color: #f8fafc; }
        .badge { padding: 0.25rem 0.75rem; border-radius: 9999px; font-size: 0.75rem; font-weight: 600; display: inline-block; }
        .badge-pending { background-color: #fef3c7; color: #d97706; }
        .badge-approved { background-color: #dcfce7; color: #15803d; }
        .badge-rejected { background-color: #fee2e2; color: #b91c1c; }
        .action-link { text-decoration: none; font-weight: 600; font-size: 0.875rem; margin-right: 0.75rem; }
        .approve { color: #16a34a; }
        .reject { color: #dc2626; }
        .action-link:hover { text-decoration: underline; }
    </style>
</head>
<body>
<nav class="navbar">
    <div class="navbar-brand">Leave Management System Admin Panel</div>
    <a href="logout.jsp" class="logout-btn">Log Out</a>
</nav>

<div class="container">
    <h2 style="margin-bottom: 1.5rem;">All Leave Requests</h2>

    <div class="table-card">
        <table>
            <thead>
            <tr>
                <th>Emp ID</th>
                <th>Dates</th>
                <th>Reason</th>
                <th>Status</th>
                <th>Actions</th>
            </tr>
            </thead>
            <tbody>
            <% for(LeaveRequest lr : allLeaves) {
                String badgeClass = "badge-pending";
                if("Approved".equals(lr.getStatus())) badgeClass = "badge-approved";
                if("Rejected".equals(lr.getStatus())) badgeClass = "badge-rejected";
            %>
            <tr>
                <td style="font-weight: 600; color: #64748b;">#<%= lr.getEmployeeId() %></td>
                <td>
                    <div style="font-weight: 500;"><%= lr.getFromDate() %></div>
                    <div style="font-size: 0.875rem; color: #64748b;">to <%= lr.getToDate() %></div>
                </td>
                <td style="color: #475569; max-width: 250px;"><%= lr.getReason() %></td>
                <td><span class="badge <%= badgeClass %>"><%= lr.getStatus() %></span></td>
                <td>
                    <% if("Pending".equals(lr.getStatus())) { %>
                    <a href="updateLeave?id=<%= lr.getLeaveId() %>&status=Approved" class="action-link approve">Approve</a>
                    <a href="updateLeave?id=<%= lr.getLeaveId() %>&status=Rejected" class="action-link reject">Reject</a>
                    <% } else { %>
                    <span style="color: #cbd5e1; font-size: 0.875rem; font-style: italic;">Processed</span>
                    <% } %>
                </td>
            </tr>
            <% } %>
            </tbody>
        </table>
    </div>
</div>
</body>
</html>