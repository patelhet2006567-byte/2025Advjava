package com.controller;

import java.io.IOException;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
@WebServlet("/EmpServlet")
public class EmpServlet extends HttpServlet {

	protected void service(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
	
	    
	    String name = request.getParameter("name");
	    String city = request.getParameter("city");

	    boolean hasError = false;

	    if (name == null || name.trim().isEmpty()) {
	        request.setAttribute("nameError", "Enter The Name");
	        hasError = true;
	    }

	    if (city == null || city.trim().isEmpty()) {
	        request.setAttribute("cityError", "Enter The city Name");
	        hasError = true;
	    }

	    if (hasError) {
	        // Forward back to same JSP with error messages
	        RequestDispatcher  rd = request.getRequestDispatcher("inputEmp.jsp");
	        rd.forward(request, response);
	    } else {
	        // Process and go to success page or DB etc.
	        response.sendRedirect("EmpInfo.jsp");
	    }
	}

}
