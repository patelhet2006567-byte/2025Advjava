package com.controller;

import java.io.IOException;
import java.io.PrintWriter;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/LoginServlet2")
public class LoginServlet2 extends HttpServlet {

	@Override
	protected void service(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
	
        System.out.println("LoginServlet......");
		
		String email = request.getParameter("email");
		String password = request.getParameter("password");
		
		System.out.println("Email ...... " + email);
		System.out.println("Password......" + password);
		
		response.setContentType("text/html");
		
		PrintWriter out = response.getWriter();
		
		out.println("<b>Email ...... > </b> " + email);
		out.println("<br><b>Password...... > </b>" + password);

		
	}
	
}
