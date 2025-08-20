<%@page import="java.sql.ResultSet"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
	
	<%
    ResultSet rs = (ResultSet) request.getAttribute("rs");
	
	 while (rs.next()) {
	        int userId = rs.getInt("Id");
	        String fname = rs.getString("firstName");
	        String lname = rs.getString("lastName");
	        String email = rs.getString("email");
	        String password = rs.getString("password");
	        out.println(userId + "<br> " + fname +"<br> " +lname + "<br> " + email + "<br> " + password);
	    }
	
	%>
</body>
</html>