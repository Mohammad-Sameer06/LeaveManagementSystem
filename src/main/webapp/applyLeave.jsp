<%@ page import="com.system.model.Employee" %>
<%
    if (session.getAttribute("user") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Apply for Leave</title>
    <style>
        :root { --primary: #4f46e5; --bg: #f3f4f6; --surface: #ffffff; --text: #1f2937; }
        body { font-family: system-ui, -apple-system, sans-serif; background-color: var(--bg); margin: 0; color: var(--text); }
        .navbar { background-color: var(--surface); padding: 1rem 2rem; box-shadow: 0 1px 3px rgba(0,0,0,0.1); display: flex; justify-content: space-between; align-items: center; }
        .navbar-brand { font-size: 1.25rem; font-weight: bold; color: var(--primary); text-decoration: none; }
        .nav-links a { margin-left: 1.5rem; text-decoration: none; color: #4b5563; font-weight: 500; }
        .nav-links a:hover { color: var(--primary); }
        .container { max-width: 600px; margin: 3rem auto; padding: 0 1rem; }
        .card { background: var(--surface); padding: 2rem; border-radius: 12px; box-shadow: 0 1px 3px rgba(0,0,0,0.1); }
        .form-row { display: flex; gap: 1rem; margin-bottom: 1.5rem; }
        .form-group { flex: 1; }
        label { display: block; font-size: 0.875rem; font-weight: 500; margin-bottom: 0.5rem; }
        input[type="date"], textarea { width: 100%; padding: 0.75rem; border: 1px solid #d1d5db; border-radius: 6px; box-sizing: border-box; font-family: inherit; }
        input:focus, textarea:focus { outline: none; border-color: var(--primary); }
        button { background-color: var(--primary); color: white; padding: 0.75rem 1.5rem; border: none; border-radius: 6px; font-weight: 600; cursor: pointer; float: right; }
        button:hover { opacity: 0.9; }
        .clearfix::after { content: ""; clear: both; display: table; }
    </style>
</head>
<body>
<nav class="navbar">
    <a href="dashboard.jsp" class="navbar-brand">Leave Management System</a>
    <div class="nav-links">
        <a href="dashboard.jsp">Dashboard</a>
        <a href="viewLeaves.jsp">My History</a>
    </div>
</nav>

<div class="container">
    <div class="card">
        <h2 style="margin-top: 0; border-bottom: 1px solid #e5e7eb; padding-bottom: 1rem;">New Leave Request</h2>
        <form action="applyLeave" method="post" class="clearfix">
            <div class="form-row">
                <div class="form-group">
                    <label>From Date</label>
                    <input type="date" name="fromDate" required>
                </div>
                <div class="form-group">
                    <label>To Date</label>
                    <input type="date" name="toDate" required>
                </div>
            </div>
            <div class="form-group" style="margin-bottom: 1.5rem;">
                <label>Reason for Leave</label>
                <textarea name="reason" rows="4" placeholder="Please provide a brief reason..." required></textarea>
            </div>
            <button type="submit">Submit Request</button>
        </form>
    </div>
</div>
</body>
</html>