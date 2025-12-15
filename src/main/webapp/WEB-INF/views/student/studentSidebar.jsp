<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<% String contextPath = request.getContextPath(); %>

<style>
    /* Sidebar container */
    .sidebar {
        width: 220px;
        height: 100vh;
        background: #1e1e2f;
        position: fixed;
        top: 0;
        left: 0;
        padding-top: 20px;
        box-shadow: 3px 0 8px rgba(0,0,0,0.2);
    }

    /* Sidebar title */
    .sidebar h2 {
        color: #fff;
        text-align: center;
        margin-bottom: 25px;
        font-size: 22px;
        letter-spacing: 1px;
    }

    /* Links */
    .sidebar a {
        display: block;
        padding: 12px 20px;
        color: #dcdcdc;
        font-size: 16px;
        text-decoration: none;
        margin: 5px 0;
        border-left: 4px solid transparent;
        transition: 0.3s;
    }

    .sidebar a:hover {
        background: #34344e;
        color: white;
        border-left: 4px solid #00c4ff;
    }

    /* Logout styling */
    .logout {
        color: #ff4d4d !important;
        font-weight: bold;
    }

    .logout:hover {
        background: #402626;
        border-left: 4px solid red;
        color: #ff7676 !important;
    }
</style>

<div class="sidebar">
    <h2>Student Panel</h2>

    <a href="<%=contextPath %>/student/dashboard">Dashboard</a>
    <a href="<%=contextPath %>/student/myProfile">My Profile</a>
    <a href="<%=contextPath %>/student/availableCourses">Available Courses</a>
    <a href="<%=contextPath %>/student/myCourses"> My Courses</a>
    <a href="<%=contextPath %>/student/logout" class="logout">Logout</a>
</div>
