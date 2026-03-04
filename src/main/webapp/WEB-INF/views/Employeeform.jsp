<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"  %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Add Student</title>
    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            background-image: url('https://images.unsplash.com/photo-1523050854058-8df90110c9f1?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=2070&q=80');
            /* Alternative local image option: 
               background-image: url('/images/background.jpg');
               Make sure to place the image in your webapp/images folder */
            background-size: cover;
            background-position: center;
            background-repeat: no-repeat;
            background-attachment: fixed;
            font-family: Arial, sans-serif;
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
            margin: 0;
        }

        /* Optional overlay for better readability */
        body::before {
            content: '';
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background-color: rgba(0, 0, 0, 0.3);
            z-index: -1;
        }

        .form-container {
            background: rgba(255, 255, 255, 0.95);
            padding: 30px 40px;
            border-radius: 12px;
            box-shadow: 0 4px 20px rgba(0,0,0,0.2);
            backdrop-filter: blur(5px);
            border: 1px solid rgba(255, 255, 255, 0.3);
        }

        .form-container h2 {
            text-align: center;
            margin-bottom: 25px;
            color: #0d6efd;
        }

        .form-label {
            font-weight: 600;
        }

        .btn-submit {
            width: 100%;
            background-color: #0d6efd;
            color: white;
            font-weight: 600;
            transition: 0.3s;
            border: none;
        }

        .btn-submit:hover {
            background-color: #0b5ed7;
            transform: translateY(-2px);
            box-shadow: 0 4px 8px rgba(0,0,0,0.1);
        }

        .form-control {
            border-radius: 8px;
            border: 1px solid #ced4da;
            transition: border-color 0.3s;
        }

        .form-control:focus {
            border-color: #0d6efd;
            box-shadow: 0 0 0 0.25rem rgba(13, 110, 253, 0.25);
        }
    </style>
</head>
<body>

<div class="form-container">
    <h2>Add Employee</h2>
    <form:form method="post" action="save" modelAttribute="employee">
        <div class="mb-3">
            <label class="form-label">Name:</label>
            <form:input path="rname" cssClass="form-control"/>
        </div>
        <div class="mb-3">
            <label class="form-label">Salary:</label>
            <form:input path="salary" cssClass="form-control"/>
        </div>
          <div class="mb-3">
            <label class="form-label">Company name :</label>
            <form:input path="cname" cssClass="form-control"/>
        </div>
          <div class="mb-3">
            <label class="form-label">City :</label>
            <form:input path="city" cssClass="form-control"/>
        </div>
        <div class="d-grid">
            <input type="submit" value="Add Employee" class="btn btn-submit"/>
        </div>
    </form:form>
</div>

<!-- Bootstrap JS (Optional) -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>