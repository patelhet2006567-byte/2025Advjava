package com.controller;

import java.io.IOException;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/ListUserservlet")
public class ListUserservlet extends HttpServlet {
	
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		try {
		    String driverName = "com.mysql.cj.jdbc.Driver";
		    String dbUrl = "jdbc:mysql://localhost:3306/hmtavengers";
		    String dbUserName = "root";
		    String dbPassword = "root";

		    Class.forName(driverName);

		    Connection con = DriverManager.getConnection(dbUrl, dbUserName, dbPassword);

		    PreparedStatement pstmt = con.prepareStatement("select * from users");

		    ResultSet rs = pstmt.executeQuery();
		    
		    request.setAttribute("rs", rs);  

		
		 RequestDispatcher rd = request.getRequestDispatcher("ListUser.jsp");
		 rd.forward(request, response);

		   

		} catch (Exception e) {
		    e.printStackTrace();
		}
	}
}
