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
<title>View Course</title>

<style>
    body {
        font-family: Arial, sans-serif;
        background: #f5f5f5;
    }

    .content {
        margin-left: 240px;
        padding: 30px;
    }

    .top-right {
        text-align: right;
        font-size: 16px;
        margin-bottom: 15px;
        color: #333;
        font-weight: bold;
    }

    .course-box {
        background: white;
        width: 600px;
        padding: 25px;
        border-radius: 10px;
        margin: auto;
        box-shadow: 0 0 15px rgba(0,0,0,0.15);
    }

    h2 {
        text-align: center;
        margin-bottom: 20px;
        color: #333;
    }

    .course-field {
        font-size: 17px;
        margin-bottom: 10px;
    }

    .label {
        font-weight: bold;
        color: #444;
    }

    /* Buttons container */
    .button-row {
        margin-top: 25px;
        text-align: center;
    }

    /* Small Equal Buttons */
    .btn-small {
        display: inline-block;
        padding: 8px 18px;
        border-radius: 6px;
        text-decoration: none;
        font-size: 14px;
        font-weight: bold;
        margin: 0 6px;   /* Buttons close together */
    }

    .btn-back {
        background: #6c757d;
        color: white;
    }

    .btn-back:hover {
        background: #5c636a;
    }

    .btn-update {
        background: #198754;
        color: white;
    }
    
    .btn-delete {
        background: #198754;
        color: white;
    }

    .btn-update:hover {
        background: #157347;
    }
    
      .btn-delete:hover {
        background: #157347;
    }
</style>

</head>
<body>

<div class="content">

    <div class="top-right">
        Welcome Admin, <%= admin.getName() %>
    </div>

    <div class="course-box">

        <h2>Course Details</h2>

        <div class="course-field">
            <span class="label">Course Name:</span> <%= course.getName() %>
        </div>

        <div class="course-field">
            <span class="label">Price:</span> ₹<%= course.getPrice() %>
        </div>

        <div class="course-field">
            <span class="label">Duration:</span> <%= course.getDuration() %>
        </div>

        <div class="course-field">
            <span class="label">Start Date:</span> <%= course.getStartDate() %>
        </div>

        <div class="course-field">
            <span class="label">Description:</span><br>
            <%= course.getDescription() %>
        </div>

        <!-- BUTTONS CLOSE TO EACH OTHER -->
        <div class="button-row">
            <a href="<%= contextPath %>/admin/manageCourses" 
               class="btn-small btn-back">Back</a>

            <a href="<%= contextPath %>/admin/updateCourse/<%= course.getId() %>" 
               class="btn-small btn-update">Update</a>
               
                <a href="<%=contextPath %>/admin/deleteCourse/<%= course.getId() %>"
                   class="btn-delete btn-delete "
                    onclick="return confirm('Are you sure you want to delete this course?');">
                     Delete
                        </a>
        </div>

    </div>

</div>

</body>
</html>
