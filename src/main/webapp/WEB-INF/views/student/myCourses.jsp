<%@page import="com.entity.Student"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page session="true" %>
<%@ page import="java.util.*, com.entity.Course, com.entity.Enrollment" %>

<%
Student student = (Student)session.getAttribute("studentSession");

// Redirect if not logged in
if(student == null){
    response.sendRedirect(request.getContextPath() + "/login/login");
    return;
}

// Move these OUTSIDE the if-block
List<Enrollment> enrollments = (List<Enrollment>) request.getAttribute("studentEnrolledCourse");
List<Course> courses = (List<Course>) request.getAttribute("courseList");
String contextPath = request.getContextPath();
%>

<jsp:include page="studentSidebar.jsp"></jsp:include>

<!DOCTYPE html>
<html>
<head>
<title>My Enrolled Courses</title>

<style>

    .top-right {
        position: absolute;
        top: 15px;
        right: 20px;
        font-size: 16px;
        font-weight: bold;
        color: #333;
    }

    body {
        font-family: Arial, sans-serif;
        background: #f5f5f5;
    }

    .content {
        margin-left: 230px;
        padding: 30px;
    }

    h2 {
        text-align: center;
        color: #333;
        font-size: 26px;
        margin-bottom: 25px;
    }

    table {
        width: 100%;
        border-collapse: collapse;
        background: white;
        box-shadow: 0 0 12px rgba(0,0,0,0.1);
        border-radius: 8px;
        overflow: hidden;
    }

    th {
        background: #333;
        color: white;
        padding: 14px;
        font-size: 16px;
        text-transform: uppercase;
    }

    td {
        padding: 12px;
        text-align: center;
        border-bottom: 1px solid #ddd;
    }

    tr:hover {
        background: #f1f1f1;
    }

    .no-data {
        text-align: center;
        margin-top: 40px;
        font-size: 20px;
        color: red;
        font-weight: bold;
    }
</style>

</head>
<body>

<div class="content">

    <!-- Student Name (Top-right) -->
    <div class="top-right">
        Welcome, <%= student.getName() %>
    </div>

    <h2>My Enrolled Courses</h2>

<%
    if (enrollments == null || enrollments.isEmpty()) {
%>

    <div class="no-data">You have not enrolled in any course yet.</div>

<%
    } else {
%>

    <table>
        <tr>
            <th>Course Name</th>
            <th>Duration</th>
            <th>Fees</th>
            <th>Enrollment Date</th>
        </tr>

<%
        for (int i = 0; i < enrollments.size(); i++) {
            Enrollment e = enrollments.get(i);
            Course c = courses.get(i);
%>

        <tr>
            <td><%= c.getName() %></td>
            <td><%= c.getDuration() %></td>
            <td>₹<%= c.getPrice() %></td>
            <td><%= e.getEnrollmentDate() %></td>
        </tr>

<%
        } // end for
    } // end else
%>

    </table>

</div>

</body>
</html>
