<%@page import="java.sql.ResultSet"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Product List</title>

    <!-- Bootstrap 4.5 CSS -->
    <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">

    <style>
        body {
            background-color: #f8f9fa;
            padding: 40px;
        }
        .container {
            background: #ffffff;
            padding: 25px;
            border-radius: 10px;
            box-shadow: 0px 0px 10px rgba(0,0,0,0.1);
        }
        table th, table td {
            vertical-align: middle;
        }
    </style>
</head>
<body>

<div class="container">
    <h2 class="text-center mb-4">Product List</h2>
    
    <table class="table table-bordered table-striped table-hover">
        <thead class="thead-dark">
            <tr>
                <th>Product ID</th>
                <th>Name</th>
                <th>Category</th>
                <th>Price (₹)</th>
                <th>Quantity</th>
                <th>Update</th>
                <th>Delete</th>
                
            </tr>
        </thead>
        <tbody>
            <%
            ResultSet rs = (ResultSet) request.getAttribute("rs");

            while(rs != null && rs.next()) {
                String productName = rs.getString("productName");
                Integer productId = rs.getInt("productId");
                String category = rs.getString("category");
                Integer price = rs.getInt("price");
                Integer qty = rs.getInt("qty");
            %>
            <tr>
                <td><%= productId %></td>
                <td><%= productName %></td>
                <td><%= category %></td>
                <td><%= price %></td>
                <td><%= qty %></td>
                 <td>
                     <a href="EditServlet?productId=<%= productId %>" class="btn btn-warning btn-sm">✏ Update</a>
                 </td>
                 <td>	
                      <a href="DeleteProductServlet?productId=<%= productId %>" class="btn btn-danger btn-sm" onclick="return confirm('Are you sure you want to delete this product?');">🗑 Delete</a>
                 </td>
              </tr>
            
            <%
            }
            %>
        </tbody>
    </table>
</div>

<!-- Bootstrap 4.5 JS (Optional) -->
<script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@4.5.2/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>
