<%@page import="com.entity.Admin"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page session="true" %>

<%
    Admin admin = (Admin) session.getAttribute("adminSession");
    String contextPath = request.getContextPath();
%>

<jsp:include page="adminSidebar.jsp"></jsp:include>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Add New Course</title>

<style>
    body {
        font-family: Arial, sans-serif;
        background: #f5f5f5;
    }

    .content {
        margin-left: 240px; /* Sidebar width */
        padding: 30px;
    }

    /* Top-right admin welcome */
    .top-right {
        text-align: right;
        font-size: 16px;
        margin-bottom: 15px;
        color: #444;
        font-weight: bold;
    }

    .form-box {
        background: white;
        width: 600px;
        padding: 25px;
        border-radius: 10px;
        margin: auto;
        box-shadow: 0 0 15px rgba(0,0,0,0.15);
    }

    h2 {
        text-align: center;
        color: #333;
        margin-bottom: 20px;
    }

    label {
        font-weight: bold;
        display: block;
        margin-bottom: 5px;
        margin-top: 12px;
    }

    input[type="text"],
    input[type="number"],
    input[type="date"],
    textarea {
        width: 100%;
        padding: 10px;
        border: 1px solid #ccc;
        border-radius: 6px;
        font-size: 15px;
    }

    textarea {
        resize: none;
    }

    .btn-submit {
        width: 100%;
        margin-top: 20px;
        padding: 12px;
        background: #4CAF50;
        color: white;
        border: none;
        border-radius: 6px;
        font-size: 16px;
        cursor: pointer;
    }

    .btn-submit:hover {
        background: #45a049;
    }

    /* REMOVE + and - scroll buttons from number input */
    input[type=number]::-webkit-inner-spin-button,
    input[type=number]::-webkit-outer-spin-button {
        -webkit-appearance: none;
        margin: 0;
    }

    input[type=number] {
        -moz-appearance: textfield; /* For Firefox */
    }

</style>

</head>
<body>

<div class="content">

    <!-- TOP RIGHT ADMIN NAME -->
    <div class="top-right">
        Welcome Admin, <%= admin.getName() %>
    </div>

    <div class="form-box">

        <h2>Add New Course</h2>

        <form action="<%= contextPath %>/admin/saveCourse" method="post">

            <label>Course Name</label>
            <input type="text" name="name" required>

            <label>Price (₹)</label>
            <input type="number" name="price" required>

            <label>Duration (e.g., 3 Months)</label>
            <input type="text" name="duration" required>

            <label>Start Date</label>
            <input type="date" name="startDate" required>

            <label>Description</label>
            <textarea name="description" rows="4" required></textarea>

            <button type="submit" class="btn-submit">Save Course</button>

        </form>

    </div>

</div>

</body>
</html>
