<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page isELIgnored="false" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>View Students</title>
<!-- Bootstrap CSS -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
<style>
    body {
        background-image: url('https://images.unsplash.com/photo-1497366216548-37526070297c?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=2069&q=80');
        /* Alternative local image option: 
           background-image: url('/images/office-background.jpg');
           Make sure to place the image in your webapp/images folder */
        background-size: cover;
        background-position: center;
        background-repeat: no-repeat;
        background-attachment: fixed;
        font-family: Arial, sans-serif;
        padding: 40px;
        min-height: 100vh;
    }

    /* Overlay for better readability */
    body::before {
        content: '';
        position: fixed;
        top: 0;
        left: 0;
        width: 100%;
        height: 100%;
        background-color: rgba(0, 0, 0, 0.4);
        z-index: -1;
    }

    .container {
        background-color: rgba(255, 255, 255, 0.95);
        padding: 30px;
        border-radius: 12px;
        box-shadow: 0 4px 20px rgba(0,0,0,0.25);
        backdrop-filter: blur(5px);
        border: 1px solid rgba(255, 255, 255, 0.3);
    }

    h2 {
        text-align: center;
        margin-bottom: 30px;
        color: #0d6efd;
        text-shadow: 1px 1px 3px rgba(0,0,0,0.1);
    }

    table {
        background-color: rgba(255, 255, 255, 0.9);
        border-radius: 8px;
        box-shadow: 0 4px 12px rgba(0,0,0,0.15);
        overflow: hidden;
        border: none;
    }

    th {
        background: linear-gradient(to right, #0d6efd, #0dcaf0);
        color: white;
        text-align: center;
        font-weight: 600;
        border: none;
    }

    td, th {
        padding: 14px;
        text-align: center;
        vertical-align: middle;
        border: 1px solid rgba(0,0,0,0.1);
    }

    tr:nth-child(even) {
        background-color: rgba(248, 249, 250, 0.8);
    }

    tr:hover {
        background-color: rgba(13, 110, 253, 0.08);
        transition: background-color 0.3s;
    }

    a.btn-action {
        text-decoration: none;
        padding: 8px 16px;
        border-radius: 6px;
        color: white;
        font-weight: 500;
        transition: all 0.3s;
        display: inline-block;
        border: none;
        box-shadow: 0 2px 4px rgba(0,0,0,0.1);
    }

    a.btn-action:hover {
        transform: translateY(-2px);
        box-shadow: 0 4px 8px rgba(0,0,0,0.2);
    }

    a.edit {
        background-color: #ffc107;
    }

    a.edit:hover {
        background-color: #e0a800;
    }

    a.delete {
        background-color: #dc3545;
    }

    a.delete:hover {
        background-color: #c82333;
    }

    a.add-new {
        display: inline-block;
        margin-top: 25px;
        padding: 12px 24px;
        background: linear-gradient(to right, #198754, #20c997);
        color: white;
        text-decoration: none;
        border-radius: 8px;
        transition: all 0.3s;
        font-weight: 600;
        border: none;
        box-shadow: 0 4px 6px rgba(0,0,0,0.1);
    }

    a.add-new:hover {
        transform: translateY(-2px);
        box-shadow: 0 6px 12px rgba(0,0,0,0.15);
        background: linear-gradient(to right, #157347, #1da784);
        color: white;
    }

    .table-responsive {
        border-radius: 8px;
        overflow: hidden;
    }
</style>
</head>
<body>

<div class="container">
    <h2>Employee List</h2>
    <div class="table-responsive">
        <table class="table table-bordered">
            <thead>
                <tr>
                    <th>Id</th>
                    <th>Name</th>
                    <th>Salary</th>
                    <th>Company Name</th>
                    <th>City</th>
                    <th>Edit</th>
                    <th>Delete</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach var="Employee" items="${list}">
                    <tr>
                        <td>${Employee.rid}</td>
                        <td>${Employee.rname}</td>
                        <td>${Employee.salary}</td>
                        <td>${Employee.cname}</td>
                        <td>${Employee.city}</td>
                        <td><a href="editEmployee/${Employee.rid}" class="btn-action edit">Edit</a></td>
                        <td><a href="deleteEmployee/${Employee.rid}" class="btn-action delete">Delete</a></td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>
    </div>
    <a href="Employeeform" class="add-new">Add New Employee</a>
</div>

</body>
</html>