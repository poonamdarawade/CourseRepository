<%@page import="java.util.List"%>
<%@page import="com.entity.Course"%>
<%@page import="com.entity.Admin"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page session="true" %>

<%
    Admin admin = (Admin) session.getAttribute("adminSession");
    List<Course> courses = (List<Course>) request.getAttribute("courseList");
    String contextPath = request.getContextPath();
%>

<jsp:include page="adminSidebar.jsp"></jsp:include>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>All Courses</title>

<link rel="stylesheet"
      href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">

<style>
    body { font-family: Arial, sans-serif; }

    .content {
        margin-left: 240px;
        padding: 30px;
    }

    .page-header {
        display: flex;
        justify-content: space-between;
        align-items: center;
        margin-bottom: 25px;
    }

    .add-btn {
        background: #0d6efd;
        color: white;
        padding: 10px 18px;
        border-radius: 6px;
        font-size: 15px;
        font-weight: bold;
        text-decoration: none;
        margin-top: 8px;
    }

    .add-btn:hover { background: #0b5ed7; color: white; }

    .btn-view {
        background: #198754;
        color: white !important;
        padding: 6px 14px;
        border-radius: 4px;
        text-decoration: none;
        margin-right: 5px;
    }

    .btn-view:hover { background: #157347; }

    .btn-delete {
        background: #dc3545;
        color: white !important;
        padding: 6px 14px;
        border-radius: 4px;
        text-decoration: none;
    }

    .btn-delete:hover { background: #bb2d3b; }

    .top-right {
        position: absolute;
        top: 15px;
        right: 20px;
        font-size: 16px;
        font-weight: bold;
        color: #333;
    }
</style>

</head>
<body>

<div class="content">

    <!-- TOP RIGHT ADMIN NAME -->
    <div class="top-right">
        Welcome Admin, <%= admin.getName() %>
    </div>

    <!-- Page Header -->
    <div class="page-header">
        <h2>All Courses</h2>

        <a href="<%= contextPath %>/admin/addCourse" class="add-btn">
            + Add New Course
        </a>
    </div>

    <!-- If courses exist show table -->
    <%
        if (courses != null && !courses.isEmpty()) {
    %>

        <table class="table table-bordered table-striped">
            <thead class="thead-dark">
                <tr>
                    <th>ID</th>
                    <th>Course Name</th>
                    <th>Duration</th>
                    <th>Fees</th>
                    <th>Description</th>
                    <th>Actions</th>
                </tr>
            </thead>

            <tbody>
                <% for (Course c : courses) { %>
                <tr>
                    <td><%= c.getId() %></td>
                    <td><%= c.getName() %></td>
                    <td><%= c.getDuration() %></td>
                    <td><%= c.getPrice() %></td>
                    <td><%= c.getDescription() %></td>

                    <td>
                        <a href="<%=contextPath %>/admin/viewCourse/<%= c.getId() %>"
                           class="btn-view">View</a>

                        <a href="<%=contextPath %>/admin/updateCourse/<%= c.getId() %>"
                           class="btn-view">Update</a>

                        <a href="<%=contextPath %>/admin/deleteCourse/<%= c.getId() %>"
                           class="btn-delete"
                           onclick="return confirm('Are you sure you want to delete this course?');">
                           Delete
                        </a>
                    </td>
                </tr>
                <% } %>
            </tbody>
        </table>

    <% 
        } else { 
    %>

        <!-- If no courses available show message only -->
        <h4 style="color:red; margin-top:20px; text-align:center;">
            No Courses Available
        </h4>

    <% } %>

</div>

</body>
</html>
