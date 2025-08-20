<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<form action="calcServlet" method="post">

	 N1 : <input type="text" name="n1"/> <br><br>
	 N2 : <input type="text" name="n2"/><br><br>
	
	 Choice:
        <select name="operation">
            <option value="+">+</option>
            <option value="-">-</option>
            <option value=""></option>
            <option value="/">/</option>
        </select><br><br>
	<input type="submit" value ="ans"/>
</form>
</body>
</html>