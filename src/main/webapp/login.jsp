<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Login - Leave Management System</title>
    <style>
        :root { --primary: #4f46e5; --bg: #f3f4f6; --text: #1f2937; }
        body { font-family: system-ui, -apple-system, sans-serif; background-color: var(--bg); color: var(--text); display: flex; justify-content: center; align-items: center; height: 100vh; margin: 0; }
        .auth-card { background: white; padding: 2.5rem; border-radius: 12px; box-shadow: 0 4px 6px rgba(0,0,0,0.05); width: 100%; max-width: 350px; }
        .auth-card h2 { margin-top: 0; text-align: center; color: var(--primary); }
        .form-group { margin-bottom: 1.5rem; }
        label { display: block; font-size: 0.875rem; font-weight: 500; margin-bottom: 0.5rem; }
        input[type="email"], input[type="password"] { width: 100%; padding: 0.75rem; border: 1px solid #d1d5db; border-radius: 6px; box-sizing: border-box; transition: border-color 0.2s; }
        input:focus { outline: none; border-color: var(--primary); }
        button { width: 100%; background-color: var(--primary); color: white; padding: 0.75rem; border: none; border-radius: 6px; font-weight: 600; cursor: pointer; transition: opacity 0.2s; }
        button:hover { opacity: 0.9; }
        .footer-text { text-align: center; margin-top: 1.5rem; font-size: 0.875rem; }
        .footer-text a { color: var(--primary); text-decoration: none; font-weight: 500; }
        .error-banner { background-color: #fee2e2; color: #ef4444; padding: 0.75rem; border-radius: 6px; text-align: center; font-size: 0.875rem; margin-bottom: 1.5rem; }
    </style>
</head>
<body>
<div class="auth-card">
    <h2>Welcome Back</h2>

    <% if(request.getParameter("error") != null) { %>
    <div class="error-banner">Invalid email or password. Please try again.</div>
    <% } %>

    <form action="login" method="post">
        <div class="form-group">
            <label>Email Address</label>
            <input type="email" name="email" placeholder="you@company.com" required>
        </div>
        <div class="form-group">
            <label>Password</label>
            <input type="password" name="password" placeholder="••••••••" required>
        </div>
        <button type="submit">Sign In</button>
    </form>
    <div class="footer-text">
        Need an account? <a href="register.jsp">Create one here</a>
    </div>
</div>
</body>
</html>