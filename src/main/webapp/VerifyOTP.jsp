<%@page import="jakarta.servlet.http.HttpSession"%>
<%@ page import="javax.servlet.http.*,javax.servlet.*" %>
<%
    String enteredOtp = request.getParameter("enteredOtp");
    HttpSession session2 = request.getSession(false);
    int sentOtp = (Integer) session.getAttribute("otp");

    if (enteredOtp != null && Integer.parseInt(enteredOtp) == sentOtp) {
%>
        <h2 style="color:green;">OTP Verified Successfully!</h2>
        <a href="ResetPassword.jsp">Go to Reset Password</a>
<%
    } else {
%>
        <h2 style="color:red;">Invalid OTP!</h2>
        <a href="ForgotPassword.jsp">Try Again</a>
<%
    }
%>
