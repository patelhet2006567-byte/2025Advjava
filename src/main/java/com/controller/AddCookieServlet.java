package com.controller;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.Cookie;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/AddCookieServlet")
public class AddCookieServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        // Get firstName from form
        String firstName = request.getParameter("firstName");

        // Create cookie
        Cookie cookie = new Cookie("firstName", firstName);
        cookie.setMaxAge(60*60*24*7);
       

        // Add cookie to response
        response.addCookie(cookie);
        response.sendRedirect("ViewCookie.jsp");
       
    }
}

