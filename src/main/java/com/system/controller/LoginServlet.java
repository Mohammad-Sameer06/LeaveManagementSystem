package com.system.controller;

import com.system.dao.EmployeeDao;
import com.system.model.Employee;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String email = request.getParameter("email");
        String password = request.getParameter("password");

        EmployeeDao dao = new EmployeeDao();

        // Check if user exists with this email and password
        Employee user = dao.login(email, password);

        if (user != null) {
            // Login successful! Create a session to remember the user
            HttpSession session = request.getSession();
            session.setAttribute("user", user);

            // Send Admins to the Admin Panel, and regular Employees to their Dashboard
            if ("ADMIN".equals(user.getRole())) {
                response.sendRedirect("adminPanel.jsp");
            } else {
                response.sendRedirect("dashboard.jsp");
            }
        } else {
            // Login failed, redirect back to login page with an error flag
            response.sendRedirect("login.jsp?error=invalid");
        }
    }
}