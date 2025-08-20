<%@ page import="java.io.*" %>
<html>
<head><title>Simple JSP Calculator</title></head>
<body>
    <h2>Calculator</h2>

    <form method="post">
        Number 1: <input type="text" name="n1"><br><br>
        Number 2: <input type="text" name="n2"><br><br>

        <input type="radio" name="op" value="add">Add (+)<br>
        <input type="radio" name="op" value="sub">Subtract (-)<br>
        <input type="radio" name="op" value="mul">Multiply (*)<br>
        <input type="radio" name="op" value="div">Divide (/)<br><br>

        <input type="submit" value="Calculate">
    </form>

<%
    String s1 = request.getParameter("n1");
    String s2 = request.getParameter("n2");
    String op = request.getParameter("op");

    if (s1 != null && s2 != null && op != null) {
        double a = Double.parseDouble(s1);
        double b = Double.parseDouble(s2);
        double res = 0;

        if(op.equals("add")) res = a + b;
        else if(op.equals("sub")) res = a - b;
        else if(op.equals("mul")) res = a * b;
        else if(op.equals("div")) {
            if (b != 0) res = a / b;
            else out.println("<b>Error: Division by zero</b>");
        }

        out.println("<h3>Result = " + res + "</h3>");
    }
%>

</body>
</html>
