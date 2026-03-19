package com.system.dao;

import com.system.model.Employee;
import com.system.util.HibernateUtil;
import org.hibernate.Session;
import org.hibernate.Transaction;
import org.hibernate.query.Query;

public class EmployeeDao {

    // Method to save a new employee to the database (Registration)
    public void saveEmployee(Employee employee) {
        Transaction transaction = null;
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            transaction = session.beginTransaction();
            session.save(employee);
            transaction.commit();
        } catch (Exception e) {
            if (transaction != null) transaction.rollback();
            e.printStackTrace();
        }
    }

    // Method to verify email and password (Login)
    public Employee login(String email, String password) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            // HQL (Hibernate Query Language)
            Query<Employee> query = session.createQuery("from Employee where email = :email and password = :pass", Employee.class);
            query.setParameter("email", email);
            query.setParameter("pass", password);
            return query.uniqueResult(); // Returns the employee if found, or null if not
        }
    }
}