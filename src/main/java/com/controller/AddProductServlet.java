package com.controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;

import com.util.Dbconnection;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/AddProductServlet")
public class AddProductServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        
        String productName = request.getParameter("productName");
        String category = request.getParameter("category");
        int price = Integer.parseInt(request.getParameter("price"));
        int qty = Integer.parseInt(request.getParameter("qty"));

       
        try {
        	
        	Connection conn = Dbconnection.getConnection();
            
            PreparedStatement pstmt = conn.prepareStatement("INSERT INTO products (productName, category, price, qty) VALUES (?, ?, ?, ?)");
            
            pstmt.setString(1, productName);
            pstmt.setString(2, category);
            pstmt.setInt(3, price);
            pstmt.setInt(4, qty);
            
            pstmt.executeUpdate();
            
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
