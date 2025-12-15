<%@page import="com.entity.Course"%>
<%@page import="com.entity.Admin"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page session="true" %>

<%
    Admin admin = (Admin) session.getAttribute("adminSession");
    Course course = (Course) request.getAttribute("course");
    String contextPath = request.getContextPath();
%>

<jsp:include page="adminSidebar.jsp"></jsp:include>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Update Course</title>

<style>

    body {
        font-family: Arial, sans-serif;
        background: #f5f5f5;
    }

    .content {
        margin-left: 240px;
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
        margin-top: 20px;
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

    /* Button Row */
    .button-row {
        margin-top: 20px;
        text-align: center;
    }

    .btn-small {
        display: inline-block;
        padding: 10px 20px;
        border-radius: 6px;
        font-size: 15px;
        font-weight: bold;
        text-decoration: none;
        margin: 0 6px;
        cursor: pointer;
    }

    .btn-update {
        background: #198754;
        color: white;
        border: none;
    }

    .btn-update:hover {
        background: #157347;
    }

    .btn-back {
        background: #6c757d;
        color: white;
        text-decoration: none;
    }

    .btn-back:hover {
        background: #5c636a;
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

        <h2>Update Course</h2>

        <form action="<%= contextPath %>/admin/updateCourseData" method="post">

            <!-- Hidden ID -->
            <input type="hidden" name="id" value="<%= course.getId() %>">

            <label>Course Name</label>
            <input type="text" name="name" value="<%= course.getName() %>" required>

            <label>Price (₹)</label>
            <input type="text" name="price" value="<%= course.getPrice() %>" required>

            <label>Duration</label>
            <input type="text" name="duration" value="<%= course.getDuration() %>" required>

            <label>Start Date</label>
            <input type="date" name="startDate" value="<%= course.getStartDate() %>" required>

            <label>Description</label>
            <textarea name="description" rows="4" required><%= course.getDescription() %></textarea>

            <!-- Button Row -->
            <div class="button-row">
                <a href="<%= contextPath %>/admin/manageCourses" class="btn-small btn-back">Back</a>

                <button type="submit" class="btn-small btn-update">Update Course</button>
            </div>

        </form>

    </div>

</div>

</body>
</html>
