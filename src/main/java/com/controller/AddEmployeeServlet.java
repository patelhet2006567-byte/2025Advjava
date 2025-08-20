package com.controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;


import com.util.Dbconnection;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/AddEmployeeServlet")
public class AddEmployeeServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        
        String employeeName = request.getParameter("EmpName");
        String employeeDepartment = request.getParameter("EmpDepartment");
        int salary = Integer.parseInt(request.getParameter("Salary"));

        try {
            Connection conn = Dbconnection.getConnection();

            String sql = "INSERT INTO employees (EmpName, EmpDepartment, Salary) VALUES (?, ?, ?)";
            PreparedStatement pstmt = conn.prepareStatement(sql);

            pstmt.setString(1, employeeName);
            pstmt.setString(2, employeeDepartment);
            pstmt.setInt(3, salary);

            pstmt.executeUpdate();

            
         

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
