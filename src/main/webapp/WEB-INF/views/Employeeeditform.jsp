<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Edit Student</title>
<!-- Bootstrap CSS -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<style>
    body {
        background-image: url('https://images.unsplash.com/photo-1517245386807-bb43f82c33c4?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=2070&q=80');
        /* Alternative local image option: 
           background-image: url('/images/edit-background.jpg');
           Make sure to place the image in your webapp/images folder */
        background-size: cover;
        background-position: center;
        background-repeat: no-repeat;
        background-attachment: fixed;
        font-family: 'Arial', sans-serif;
        display: flex;
        justify-content: center;
        align-items: center;
        min-height: 100vh;
        margin: 0;
        padding: 20px;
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

    .form-container {
        background: rgba(255, 255, 255, 0.95);
        padding: 35px 45px;
        border-radius: 16px;
        box-shadow: 0 8px 30px rgba(0,0,0,0.25);
        backdrop-filter: blur(8px);
        border: 1px solid rgba(255, 255, 255, 0.4);
        width: 100%;
        max-width: 450px;
        animation: fadeIn 0.5s ease-out;
    }

    @keyframes fadeIn {
        from {
            opacity: 0;
            transform: translateY(-20px);
        }
        to {
            opacity: 1;
            transform: translateY(0);
        }
    }

    .form-container h2 {
        text-align: center;
        margin-bottom: 30px;
        color: #0d6efd;
        font-weight: 700;
        text-shadow: 1px 1px 3px rgba(0,0,0,0.1);
        position: relative;
        padding-bottom: 15px;
    }

    .form-container h2::after {
        content: '';
        position: absolute;
        bottom: 0;
        left: 50%;
        transform: translateX(-50%);
        width: 80px;
        height: 3px;
        background: linear-gradient(to right, #0d6efd, #0dcaf0);
        border-radius: 2px;
    }

    .form-label {
        font-weight: 600;
        color: #333;
        margin-bottom: 8px;
        display: block;
    }

    .btn-submit {
        width: 100%;
        background: linear-gradient(to right, #0d6efd, #0dcaf0);
        color: white;
        font-weight: 600;
        transition: all 0.3s ease;
        border-radius: 10px;
        padding: 12px;
        border: none;
        box-shadow: 0 4px 15px rgba(13, 110, 253, 0.3);
        font-size: 16px;
        letter-spacing: 0.5px;
        margin-top: 10px;
    }

    .btn-submit:hover {
        background: linear-gradient(to right, #0b5ed7, #0ba9d4);
        transform: translateY(-2px);
        box-shadow: 0 6px 20px rgba(13, 110, 253, 0.4);
    }

    .btn-submit:active {
        transform: translateY(0);
    }

    .form-control {
        border-radius: 10px;
        padding: 12px 15px;
        border: 2px solid #e0e0e0;
        transition: all 0.3s;
        font-size: 15px;
    }

    .form-control:focus {
        border-color: #0d6efd;
        box-shadow: 0 0 0 0.25rem rgba(13, 110, 253, 0.25);
        transform: translateY(-1px);
    }

    .mb-3 {
        margin-bottom: 1.5rem !important;
    }

    /* Optional: Style for hidden field */
    input[type="hidden"] {
        display: none;
    }

    /* Responsive adjustments */
    @media (max-width: 576px) {
        .form-container {
            padding: 25px 30px;
            margin: 0 15px;
        }
        
        body {
            padding: 10px;
        }
    }
</style>
</head>
<body>

<div class="form-container">
    <h2>Edit Employee</h2>
    <form:form method="post" action="/Spring_CRUD_Project_Employee/editsave" 
    modelAttribute="employee">
        <form:hidden path="rid"/>
        
        <div class="mb-3">
            <label class="form-label">Name : </label>
            <form:input path="rname" cssClass="form-control" placeholder="Enter Employee name"/>
        </div>
        
        <div class="mb-3">
            <label class="form-label">Salary : </label>
            <form:input path="salary" cssClass="form-control" placeholder="Enter salary"/>
        </div>
          <div class="mb-3">
            <label class="form-label">Company : </label>
            <form:input path="cname" cssClass="form-control" placeholder="Enter Company"/>
        </div>
          <div class="mb-3">
            <label class="form-label">city : </label>
            <form:input path="city" cssClass="form-control" placeholder="Enter City"/>
        </div>
        
        <div class="d-grid">
            <input type="submit" value="Update Employee" class="btn btn-submit"/>
        </div>
    </form:form>
</div>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>