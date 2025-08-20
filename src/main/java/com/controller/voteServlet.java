package com.controller;

import java.io.IOException;
import java.io.PrintWriter;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/voteServlet")
public class voteServlet extends HttpServlet {

	protected void service(HttpServletRequest request, HttpServletResponse response) 
			throws ServletException, IOException {
		
		String firstName = request.getParameter("firstname");
		String yearStr = request.getParameter("year");
		
		Integer year = Integer.parseInt(yearStr);
		
		System.out.println(firstName);
		System.out.println(year);
	
		response.setContentType("text/html");
		
		PrintWriter out = response.getWriter();
		
		int age = 2025 - year;
		if (age >= 18)
		{
			out.println(firstName+"<font color='green'> Eligible For Vote");
		}
		else
		{
			out.println(firstName+"<span style = 'color:red'> Not Eligible For Vote</span>");
		}
	}
}	
	