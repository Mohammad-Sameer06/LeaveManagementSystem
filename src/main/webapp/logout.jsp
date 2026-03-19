<%
    // This destroys the session and logs the user out
    session.invalidate();
    response.sendRedirect("login.jsp");
%>