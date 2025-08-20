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
@WebServlet("/UpdateProductServlet")
public class UpdateProductServlet extends HttpServlet {
	
	    
	    protected void doPost(HttpServletRequest request, HttpServletResponse response)
	            throws ServletException, IOException {

	        try {
	            // Retrieve updated values from form
	            int productId = Integer.parseInt(request.getParameter("productId"));
	            String productName = request.getParameter("productName");
	            String category = request.getParameter("category");
	            int price = Integer.parseInt(request.getParameter("price"));
	            int qty = Integer.parseInt(request.getParameter("qty"));

	            // Database connection and update query
	            Connection conn = Dbconnection.getConnection();
	            PreparedStatement pstmt = conn.prepareStatement(
	                "UPDATE products SET productName = ?, category = ?, price = ?, qty = ? WHERE productId = ?"
	            );

	            pstmt.setString(1, productName);
	            pstmt.setString(2, category);
	            pstmt.setInt(3, price);
	            pstmt.setInt(4, qty);
	            pstmt.setInt(5, productId);

	            int rows = pstmt.executeUpdate();

	            if (rows > 0) {
	                System.out.println("✅ Product updated successfully.");
	            } else {
	                System.out.println("⚠ Product not found or not updated.");
	            }

	        } catch (Exception e) {
	            e.printStackTrace();
	        }

	        // Redirect to product list page
	        response.sendRedirect("Listproductservlet");
	    }
	}


