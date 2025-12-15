<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<% String contextPath = request.getContextPath(); %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin Sidebar</title>

<style>
    body {
        margin: 0;
        font-family: Arial, sans-serif;
    }

    .sidebar {
        position: fixed;
        left: 0;
        top: 0;
        width: 240px;
        height: 100vh;
        background: #0d6efd;
        color: white;
        padding-top: 20px;
        box-shadow: 2px 0px 10px rgba(0,0,0,0.2);
    }

    .sidebar h2 {
        text-align: center;
        margin-bottom: 30px;
        font-size: 22px;
    }

    .sidebar a {
        display: block;
        padding: 14px 20px;
        text-decoration: none;
        color: white;
        font-size: 16px;
        border-bottom: 1px solid rgba(255,255,255,0.2);
        transition: 0.3s;
    }

    .sidebar a:hover {
        background: #084298;
    }
</style>

</head>
<body>

<div class="sidebar">
    <h2>Admin Panel</h2>

    <!-- IMPORTANT: Because controller has @RequestMapping("/admin") -->
    <a href="<%= contextPath %>/admin/dashboard">Dashboard</a>    
    <a href="<%= contextPath %>/admin/manageCourses">Manage Courses</a>
    <a href="<%= contextPath %>/admin/allStudents">allStudents</a>
    <a href="<%= contextPath %>/admin/myProfile">myProfile</a>
    <a href="<%= contextPath %>/admin/logout">Logout</a>
</div>

</body>
</html>
