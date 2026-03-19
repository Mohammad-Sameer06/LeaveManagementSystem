package com.system.controller;

import com.system.dao.EmployeeDao;
import com.system.model.Employee;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

// This annotation links the URL "/register" to this Java class
@WebServlet("/register")
public class RegisterServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // 1. Get the data typed into the HTML form
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String password = request.getParameter("password");

        // 2. Put that data into our Employee object
        Employee emp = new Employee();
        emp.setName(name);
        emp.setEmail(email);
        emp.setPassword(password);
        emp.setRole("EMPLOYEE"); // Everyone registers as a standard employee first

        // 3. Use the DAO to save it to MySQL
        EmployeeDao dao = new EmployeeDao();
        dao.saveEmployee(emp);

        // 4. Send the user back to the login page so they can log in
        response.sendRedirect("login.jsp");
    }
}