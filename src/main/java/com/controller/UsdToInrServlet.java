package com.controller;

import java.io.IOException;
import java.io.PrintWriter;
import java.net.http.HttpClient;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/UsdToInrServlet")
public class UsdToInrServlet extends HttpServlet {
	


	protected void service(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		
		String usdstr =  request.getParameter("usd");
		Integer usd = Integer.parseInt(usdstr);
	
		
		System.out.println(usd);
		
		response.setContentType("text/html");
		PrintWriter out = response.getWriter();
		
		int inr = usd*83;
		
		out.println(inr + " rupees");

	}
}
