package com.controller;

import java.io.IOException;
import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/LoginController")
public class LoginController extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Read parameters
        String email = request.getParameter("email");
        String password = request.getParameter("password");

        boolean isError = false;

        if (email == null || email.isBlank()) {
            isError = true;
            request.setAttribute("emailError", "Please Enter Email");
        }

        if (password == null || password.isBlank()) {
            isError = true;
            request.setAttribute("passwordError", "Please Enter Password");
        }

        if (isError) {
            // Return to Login.jsp with error messages
            RequestDispatcher rd = request.getRequestDispatcher("Login.jsp");
            rd.forward(request, response);
        } else {
            // Normally, you would validate email/password from DB here
            // If successful, forward to Home.jsp
            RequestDispatcher rd = request.getRequestDispatcher("Home.jsp");
            rd.forward(request, response);
        }
    }
}
