<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Add Employee</title>

    <!-- Bootstrap 4.5 CSS CDN -->
    <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
</head>
<body>

<div class="container mt-5">
    <h2 class="mb-4 text-center">Add Employee</h2>

    <!-- Employee Form -->
    <form action="AddEmployeeServlet" method="post" class="border p-4 rounded bg-light shadow-sm">

        <div class="form-group">
            <label for="employeeName">Employee Name</label>
            <input type="text" name="employeeName" class="form-control" id="employeeName" placeholder="Enter employee name" required>
        </div>

        <div class="form-group">
            <label for="employeeDepartment">Department</label>
            <input type="text" name="employeeDepartment" class="form-control" id="employeeDepartment" placeholder="Enter department" required>
        </div>

        <div class="form-group">
            <label for="salary">Salary</label>
            <input type="number" name="salary" class="form-control" id="salary" placeholder="Enter salary" required>
        </div>

        <button type="submit" class="btn btn-primary btn-block">Add Employee</button>
    </form>
</div>

<!-- Bootstrap JS (optional) -->
<script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@4.5.2/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>
