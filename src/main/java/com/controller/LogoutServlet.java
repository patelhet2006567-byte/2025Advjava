package com.controller;



import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.Cookie;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;


@WebServlet("/LogoutServlet")
public class LogoutServlet extends HttpServlet {
    
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Create a cookie with the same name and empty value
        Cookie c = new Cookie("firstName", "");
        // Set cookie age to 0 to delete it
        c.setMaxAge(0);
        // Add cookie to response
        response.addCookie(c);
        
        // Redirect to AddCookie.jsp
        response.sendRedirect("Addsession.jsp");
        
        HttpSession session = request.getSession();
        session.invalidate();
    }
}

