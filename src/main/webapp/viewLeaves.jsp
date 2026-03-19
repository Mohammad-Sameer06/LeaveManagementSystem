<%@ page import="com.system.model.Employee" %>
<%@ page import="com.system.model.LeaveRequest" %>
<%@ page import="com.system.dao.LeaveDao" %>
<%@ page import="java.util.List" %>
<%
    Employee user = (Employee) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    LeaveDao dao = new LeaveDao();
    List<LeaveRequest> myLeaves = dao.getLeavesByEmployee(user.getId());
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>My Leave History</title>
    <style>
        :root { --primary: #4f46e5; --bg: #f3f4f6; --surface: #ffffff; --text: #1f2937; }
        body { font-family: system-ui, -apple-system, sans-serif; background-color: var(--bg); margin: 0; color: var(--text); }
        .navbar { background-color: var(--surface); padding: 1rem 2rem; box-shadow: 0 1px 3px rgba(0,0,0,0.1); display: flex; justify-content: space-between; align-items: center; }
        .navbar-brand { font-size: 1.25rem; font-weight: bold; color: var(--primary); text-decoration: none; }
        .nav-links a { margin-left: 1.5rem; text-decoration: none; color: #4b5563; font-weight: 500; }
        .nav-links a:hover { color: var(--primary); }
        .container { max-width: 900px; margin: 3rem auto; padding: 0 1rem; }
        .table-card { background: var(--surface); border-radius: 12px; box-shadow: 0 1px 3px rgba(0,0,0,0.1); overflow: hidden; }
        table { width: 100%; border-collapse: collapse; text-align: left; }
        th, td { padding: 1rem 1.5rem; border-bottom: 1px solid #e5e7eb; }
        th { background-color: #f9fafb; font-weight: 600; color: #4b5563; font-size: 0.875rem; text-transform: uppercase; letter-spacing: 0.05em; }
        tr:hover { background-color: #f9fafb; }
        .badge { padding: 0.25rem 0.75rem; border-radius: 9999px; font-size: 0.75rem; font-weight: 600; display: inline-block; }
        .badge-pending { background-color: #fef3c7; color: #d97706; }
        .badge-approved { background-color: #d1fae5; color: #059669; }
        .badge-rejected { background-color: #fee2e2; color: #dc2626; }
        .empty-state { padding: 3rem; text-align: center; color: #6b7280; }
    </style>
</head>
<body>
<nav class="navbar">
    <a href="dashboard.jsp" class="navbar-brand">Leave Management System</a>
    <div class="nav-links">
        <a href="dashboard.jsp">Dashboard</a>
        <a href="applyLeave.jsp">Apply for Leave</a>
    </div>
</nav>

<div class="container">
    <h2 style="margin-bottom: 1.5rem;">My Leave History</h2>

    <div class="table-card">
        <% if(myLeaves.isEmpty()) { %>
        <div class="empty-state">You haven't submitted any leave requests yet.</div>
        <% } else { %>
        <table>
            <thead>
            <tr>
                <th>Start Date</th>
                <th>End Date</th>
                <th>Reason</th>
                <th>Status</th>
            </tr>
            </thead>
            <tbody>
            <% for(LeaveRequest lr : myLeaves) {
                String badgeClass = "badge-pending";
                if("Approved".equals(lr.getStatus())) badgeClass = "badge-approved";
                if("Rejected".equals(lr.getStatus())) badgeClass = "badge-rejected";
            %>
            <tr>
                <td style="font-weight: 500;"><%= lr.getFromDate() %></td>
                <td style="font-weight: 500;"><%= lr.getToDate() %></td>
                <td style="color: #4b5563;"><%= lr.getReason() %></td>
                <td><span class="badge <%= badgeClass %>"><%= lr.getStatus() %></span></td>
            </tr>
            <% } %>
            </tbody>
        </table>
        <% } %>
    </div>
</div>
</body>
</html>