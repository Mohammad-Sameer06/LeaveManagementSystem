<%@ page import="com.system.model.Employee" %>
<%
    // Security check: Keep the backend logic exactly the same
    Employee user = (Employee) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Employee Dashboard</title>
    <style>
        /* Modern CSS Reset and Variables */
        :root {
            --primary-color: #4f46e5; /* Indigo */
            --primary-hover: #4338ca;
            --bg-color: #f3f4f6; /* Light gray background */
            --surface-color: #ffffff; /* White cards */
            --text-main: #1f2937;
            --text-muted: #6b7280;
        }

        body {
            font-family: 'Segoe UI', system-ui, -apple-system, sans-serif;
            background-color: var(--bg-color);
            color: var(--text-main);
            margin: 0;
            padding: 0;
        }

        /* Top Navigation Bar */
        .navbar {
            background-color: var(--surface-color);
            padding: 1rem 2rem;
            box-shadow: 0 1px 3px rgba(0,0,0,0.1);
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .navbar-brand {
            font-size: 1.25rem;
            font-weight: bold;
            color: var(--primary-color);
        }

        .logout-btn {
            background-color: #ef4444; /* Red for logout */
            color: white;
            padding: 0.5rem 1rem;
            text-decoration: none;
            border-radius: 6px;
            font-weight: 600;
            transition: background-color 0.2s;
        }

        .logout-btn:hover { background-color: #dc2626; }

        /* Main Content Container */
        .container {
            max-width: 1000px;
            margin: 2rem auto;
            padding: 0 1rem;
        }

        /* Welcome Banner */
        .welcome-banner {
            background: linear-gradient(135deg, var(--primary-color), #818cf8);
            color: white;
            padding: 2.5rem 2rem;
            border-radius: 12px;
            margin-bottom: 2rem;
            box-shadow: 0 4px 6px -1px rgba(0,0,0,0.1);
        }

        .welcome-banner h1 { margin: 0 0 0.5rem 0; font-size: 2rem; }
        .badge {
            background-color: rgba(255, 255, 255, 0.2);
            padding: 0.25rem 0.75rem;
            border-radius: 9999px;
            font-size: 0.875rem;
            text-transform: uppercase;
            letter-spacing: 0.05em;
        }

        /* Grid Layout for Action Cards */
        .action-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
            gap: 1.5rem;
        }

        /* Interactive Cards */
        .card {
            background-color: var(--surface-color);
            padding: 2rem;
            border-radius: 12px;
            text-decoration: none;
            color: var(--text-main);
            box-shadow: 0 1px 3px rgba(0,0,0,0.1);
            border: 1px solid #e5e7eb;
            transition: all 0.3s ease;
            display: flex;
            flex-direction: column;
            align-items: flex-start;
        }

        .card:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 15px -3px rgba(0,0,0,0.1);
            border-color: var(--primary-color);
        }

        .card h3 {
            margin: 0 0 0.5rem 0;
            color: var(--primary-color);
            font-size: 1.25rem;
        }

        .card p {
            margin: 0;
            color: var(--text-muted);
            line-height: 1.5;
        }
    </style>
</head>
<body>

<nav class="navbar">
    <div class="navbar-brand">Leave Management System</div>
    <a href="logout.jsp" class="logout-btn">Log Out</a>
</nav>

<div class="container">

    <div class="welcome-banner">
        <h1>Welcome back, <%= user.getName() %>!</h1>
        <span class="badge"><%= user.getRole() %></span>
    </div>

    <div class="action-grid">

        <a href="applyLeave.jsp" class="card">
            <h3>Apply for Leave</h3>
            <p>Submit a new time-off request to your manager for approval.</p>
        </a>

        <a href="viewLeaves.jsp" class="card">
            <h3>View Leave History</h3>
            <p>Check the status of your pending requests and past leave records.</p>
        </a>

    </div>
</div>

</body>
</html>