package com.system.controller;

import com.system.dao.LeaveDao;
import com.system.model.Employee;
import com.system.model.LeaveRequest;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet("/applyLeave")
public class ApplyLeaveServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

        // Get the currently logged-in user from the session
        HttpSession session = request.getSession();
        Employee currentUser = (Employee) session.getAttribute("user");

        // If no one is logged in, send them to the login page
        if (currentUser == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        // Create a new leave request with the form data
        LeaveRequest leave = new LeaveRequest();
        leave.setEmployeeId(currentUser.getId());
        leave.setFromDate(request.getParameter("fromDate"));
        leave.setToDate(request.getParameter("toDate"));
        leave.setReason(request.getParameter("reason"));
        leave.setStatus("Pending"); // Automatically set to pending when applied

        // Save it using our DAO
        LeaveDao dao = new LeaveDao();
        dao.saveLeave(leave);

        // Send them back to the dashboard
        response.sendRedirect("dashboard.jsp");
    }
}