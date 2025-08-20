package com.controller;

import java.io.IOException;
import java.net.http.HttpClient;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/calcServlet")
public class calcServlet extends HttpServlet {

	protected void service(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		 double n1 = Double.parseDouble(request.getParameter("n1"));
	        double n2 = Double.parseDouble(request.getParameter("n2"));
	        String op = request.getParameter("operation");

	        double ans = 0;

	        switch(op) {
	            case "+": ans = n1 + n2; 
	            break;
	            case "-": ans = n1 - n2; 
	            break;
	            case "*": ans = n1 * n2; 
	            break;
	            case "/": ans = n1 / n2 ; 
	            break;
	}
	        request.setAttribute("ans", ans);
	        RequestDispatcher rd = request.getRequestDispatcher("outputcalc.jsp");
	        rd.forward(request,response);
	}

		
}

