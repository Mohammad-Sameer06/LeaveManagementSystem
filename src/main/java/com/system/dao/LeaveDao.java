package com.system.dao;

import com.system.model.LeaveRequest;
import com.system.util.HibernateUtil;
import org.hibernate.Session;
import org.hibernate.Transaction;
import org.hibernate.query.Query;
import java.util.List;

public class LeaveDao {

    // Employee: Applies for leave
    public void saveLeave(LeaveRequest leave) {
        Transaction transaction = null;
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            transaction = session.beginTransaction();
            session.save(leave);
            transaction.commit();
        } catch (Exception e) {
            if (transaction != null) transaction.rollback();
            e.printStackTrace();
        }
    }

    // Employee: Views their own leave history
    public List<LeaveRequest> getLeavesByEmployee(int employeeId) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            Query<LeaveRequest> query = session.createQuery("from LeaveRequest where employeeId = :empId", LeaveRequest.class);
            query.setParameter("empId", employeeId);
            return query.list();
        }
    }

    // Admin: Views all leave requests from everyone
    public List<LeaveRequest> getAllLeaves() {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            return session.createQuery("from LeaveRequest", LeaveRequest.class).list();
        }
    }

    // Admin: Approves or Rejects a leave
    public void updateLeaveStatus(int leaveId, String status) {
        Transaction transaction = null;
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            transaction = session.beginTransaction();
            LeaveRequest leave = session.get(LeaveRequest.class, leaveId);
            if (leave != null) {
                leave.setStatus(status); // Updates to "Approved" or "Rejected"
                session.update(leave);
            }
            transaction.commit();
        } catch (Exception e) {
            if (transaction != null) transaction.rollback();
            e.printStackTrace();
        }
    }
}